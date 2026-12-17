-- Self-checking testbench for drive_control (VHDL-2008).
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.env.all;

entity drive_control_tb is
end entity;

architecture test of drive_control_tb is
    constant PERIOD   : time := 10 ns;
    constant PWM_LEN  : positive := 250;
    constant WATCHDOG : positive := 2000;

    signal clk : std_logic := '0';
    signal reset_n : std_logic := '0';
    signal fields : std_logic_vector(30 downto 0) := (others => '0');
    signal heartbeat : std_logic := '0';
    signal beating : boolean := false;
    signal drive_word : std_logic_vector(31 downto 0);
    signal guidance : std_logic_vector(2 downto 0) := "000";
    signal enc_a, enc_b : std_logic_vector(1 downto 0) := "00";
    signal counts_word, status_word : std_logic_vector(31 downto 0);
    signal motor_pwm, motor_dir : std_logic_vector(1 downto 0);
    signal done : boolean := false;

    function word(left, right : natural; left_rev, right_rev, enable, auto : std_logic;
                  invert : std_logic_vector(1 downto 0) := "00") return std_logic_vector is
        variable result : std_logic_vector(30 downto 0) := (others => '0');
    begin
        result(7 downto 0) := std_logic_vector(to_unsigned(left, 8));
        result(15 downto 8) := std_logic_vector(to_unsigned(right, 8));
        result(16) := left_rev;
        result(17) := right_rev;
        result(18) := enable;
        result(19) := auto;
        result(21 downto 20) := invert;
        return result;
    end function;

    function duty(status : std_logic_vector; wheel : natural) return natural is
    begin
        return to_integer(unsigned(status(8 * wheel + 7 downto 8 * wheel)));
    end function;
begin
    clk <= not clk after PERIOD / 2 when not done;
    drive_word <= heartbeat & fields;

    dut : entity work.drive_control
        generic map (PWM_PERIOD => PWM_LEN, PWM_SCALE => 1, RAMP_TICKS => 2,
                     WATCHDOG_TICKS => WATCHDOG)
        port map (clk, reset_n, drive_word, guidance, enc_a, enc_b,
                  counts_word, status_word, motor_pwm, motor_dir);

    -- The simulated host toggles the heartbeat while beating is true.
    host_heartbeat : process
    begin
        wait for 500 * PERIOD;
        if beating then
            heartbeat <= not heartbeat;
        end if;
    end process;

    -- Safety property: a wheel's direction may only change while its duty is zero.
    reversal_check : process (clk)
        variable previous_rev : std_logic_vector(1 downto 0) := "00";
    begin
        if rising_edge(clk) and reset_n = '1' then
            for wheel in 0 to 1 loop
                if status_word(16 + wheel) /= previous_rev(wheel) then
                    assert duty(status_word, wheel) = 0
                        report "Wheel " & integer'image(wheel) & " reversed at nonzero duty"
                        severity failure;
                end if;
            end loop;
            previous_rev := status_word(17 downto 16);
        end if;
    end process;

    stimulus : process
        procedure wait_cycles(n : natural) is
        begin
            for i in 1 to n loop
                wait until rising_edge(clk);
            end loop;
        end procedure;

        -- Count PWM high cycles over exactly one PWM period.
        procedure check_pwm(wheel : natural; expected : natural; label_text : string) is
            variable highs : natural := 0;
        begin
            for i in 1 to PWM_LEN loop
                wait until rising_edge(clk);
                if motor_pwm(wheel) = '1' then
                    highs := highs + 1;
                end if;
            end loop;
            assert highs = expected
                report label_text & ": PWM high for " & integer'image(highs)
                       & " of " & integer'image(PWM_LEN) & ", expected " & integer'image(expected)
                severity failure;
        end procedure;

        procedure expect_duty(left, right : natural; label_text : string) is
        begin
            assert duty(status_word, 0) = left and duty(status_word, 1) = right
                report label_text & ": applied duty " & integer'image(duty(status_word, 0))
                       & "/" & integer'image(duty(status_word, 1)) & ", expected "
                       & integer'image(left) & "/" & integer'image(right)
                severity failure;
        end procedure;

        procedure quad(wheel : natural; a, b : std_logic) is
        begin
            enc_a(wheel) <= a;
            enc_b(wheel) <= b;
            wait_cycles(6);
        end procedure;
    begin
        wait_cycles(5);
        reset_n <= '1';
        wait_cycles(5);
        assert status_word(31 downto 28) = "1101" report "Missing drive block ID" severity failure;
        assert status_word(18) = '0' and motor_pwm = "00" report "Motors active after reset" severity failure;

        -- Armed but no heartbeat yet: nothing moves.
        fields <= word(100, 60, '0', '1', '1', '0');
        wait_cycles(300);
        assert status_word(18) = '0' and motor_pwm = "00"
            report "Motors moved without a heartbeat" severity failure;

        -- Manual drive with heartbeat: ramp to targets, check PWM and direction.
        beating <= true;
        wait_cycles(1200);
        assert status_word(18) = '1' report "Motors not active with heartbeat" severity failure;
        expect_duty(100, 60, "Manual ramp");
        assert status_word(17 downto 16) = "10" and motor_dir = "10"
            report "Manual directions wrong" severity failure;
        check_pwm(0, 100, "Left 100/255");
        check_pwm(1, 60, "Right 60/255");
        report "Checked manual ramp, PWM duty and direction";

        -- Duty saturates at full period.
        fields <= word(255, 0, '0', '0', '1', '0');
        wait_cycles(800);
        check_pwm(0, PWM_LEN, "Left full duty");
        check_pwm(1, 0, "Right zero duty");

        -- Reverse the left wheel: the reversal_check process watches the transition.
        fields <= word(50, 0, '1', '0', '1', '0');
        wait_cycles(900);
        expect_duty(50, 0, "Left reversal");
        assert status_word(16) = '1' report "Left wheel did not reverse" severity failure;
        report "Checked reversal through zero duty";

        -- Output inversion only changes the DIR pins.
        fields <= word(50, 0, '1', '0', '1', '0', "01");
        wait_cycles(4);
        assert motor_dir(0) = '0' and status_word(16) = '1'
            report "Left DIR inversion wrong" severity failure;

        -- Watchdog: stop the heartbeat, motors must stop and the trip must latch.
        fields <= word(80, 80, '0', '0', '1', '0');
        wait_cycles(600);
        beating <= false;
        wait_cycles(WATCHDOG + 600);
        assert status_word(19) = '1' and status_word(18) = '0'
            report "Watchdog did not trip" severity failure;
        expect_duty(0, 0, "Watchdog stop");
        check_pwm(0, 0, "Left after watchdog");
        report "Checked watchdog stop";

        -- Heartbeats while still armed do not clear the trip.
        beating <= true;
        wait_cycles(1500);
        assert status_word(19) = '1' and status_word(18) = '0'
            report "Trip cleared without a disarm" severity failure;
        -- A disarm clears it, re-arming drives again.
        fields <= word(80, 80, '0', '0', '0', '0');
        wait_cycles(1100);
        assert status_word(19) = '0' report "Disarm did not clear the trip" severity failure;
        fields <= word(80, 80, '0', '0', '1', '0');
        wait_cycles(600);
        expect_duty(80, 80, "Re-armed");
        report "Checked trip latch, disarm and re-arm";

        -- Auto mode follows the FPGA guidance: cruise 90, turn 70.
        fields <= word(90, 70, '0', '0', '1', '1');
        guidance <= "001";
        wait_cycles(400);
        expect_duty(90, 90, "Auto forward");
        assert status_word(17 downto 16) = "00" report "Auto forward direction" severity failure;
        guidance <= "010";
        wait_cycles(700);
        expect_duty(70, 70, "Auto left");
        assert status_word(17 downto 16) = "01" report "Auto left must pivot left wheel back"
            severity failure;
        guidance <= "100";
        wait_cycles(700);
        assert status_word(17 downto 16) = "10" report "Auto right must pivot right wheel back"
            severity failure;
        guidance <= "000";
        wait_cycles(400);
        expect_duty(0, 0, "Auto stop");
        report "Checked auto mode for forward, left, right and stop";

        -- Encoders: 3 forward cycles on the left, 2 reverse cycles on the right.
        for i in 1 to 3 loop
            quad(0, '1', '0'); quad(0, '1', '1'); quad(0, '0', '1'); quad(0, '0', '0');
        end loop;
        for i in 1 to 2 loop
            quad(1, '0', '1'); quad(1, '1', '1'); quad(1, '1', '0'); quad(1, '0', '0');
        end loop;
        assert signed(counts_word(15 downto 0)) = 12
            report "Left count " & integer'image(to_integer(signed(counts_word(15 downto 0))))
            severity failure;
        assert signed(counts_word(31 downto 16)) = -8
            report "Right count " & integer'image(to_integer(signed(counts_word(31 downto 16))))
            severity failure;
        -- Both channels changing together is a glitch and must not count.
        quad(0, '1', '1');
        assert signed(counts_word(15 downto 0)) = 12 and status_word(27 downto 24) = "0001"
            report "Glitch handling wrong" severity failure;
        report "Checked quadrature counting and glitch rejection";

        report "PASS: drive PWM, ramp, reversal, watchdog, auto guidance and encoders";
        wait_cycles(2);
        done <= true;
        finish;
    end process;
end architecture;
