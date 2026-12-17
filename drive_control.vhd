-- ECE 520 rover drive stage for the Cytron MDD10A (sign-magnitude PWM + DIR).
--
-- drive_word (written by the ARM through AXI GPIO drive_io channel 1)
--   [7:0]   left duty 0..255  (auto mode: cruise duty)
--   [15:8]  right duty 0..255 (auto mode: pivot-turn duty)
--   [16]    left reverse      (manual mode)
--   [17]    right reverse     (manual mode)
--   [18]    enable / armed
--   [19]    auto: follow the FPGA steering guidance
--   [20]    invert left DIR output  (fixes motor wiring polarity)
--   [21]    invert right DIR output
--   [31]    heartbeat; every toggle restarts the watchdog
--
-- counts_word (drive_io channel 2): [15:0] left encoder, [31:16] right encoder,
--   both 16-bit two's-complement 4x quadrature counts that wrap.
--
-- status_word (drive_status):
--   [7:0] applied left duty, [15:8] applied right duty,
--   [16] left reverse applied, [17] right reverse applied,
--   [18] motors active, [19] watchdog tripped (latched until a disarm),
--   [22:20] guidance used, [23] auto mode, [27:24] encoder glitch count,
--   [31:28] block ID "1101".
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity drive_control is
    generic (
        PWM_PERIOD     : positive := 6250;        -- 100 MHz / 6250 = 16 kHz (MDD10A max 20 kHz)
        PWM_SCALE      : positive := 25;          -- 255 * 25 >= PWM_PERIOD gives 100 % duty
        RAMP_TICKS     : positive := 100000;      -- 1 ms per duty step, 0..255 in 255 ms
        WATCHDOG_TICKS : positive := 60000000     -- 600 ms without a heartbeat stops the motors
    );
    port (
        clk         : in  std_logic;
        reset_n     : in  std_logic;
        drive_word  : in  std_logic_vector(31 downto 0);
        guidance    : in  std_logic_vector(2 downto 0);
        enc_a       : in  std_logic_vector(1 downto 0);   -- 0 = left, 1 = right
        enc_b       : in  std_logic_vector(1 downto 0);
        counts_word : out std_logic_vector(31 downto 0);
        status_word : out std_logic_vector(31 downto 0);
        motor_pwm   : out std_logic_vector(1 downto 0);
        motor_dir   : out std_logic_vector(1 downto 0)
    );
end entity;

architecture rtl of drive_control is
    constant GO_FORWARD : std_logic_vector(2 downto 0) := "001";
    constant TURN_LEFT  : std_logic_vector(2 downto 0) := "010";
    constant TURN_RIGHT : std_logic_vector(2 downto 0) := "100";

    type duty_pair_t is array (0 to 1) of unsigned(7 downto 0);
    type count_pair_t is array (0 to 1) of unsigned(15 downto 0);
    type state_pair_t is array (0 to 1) of std_logic_vector(1 downto 0);

    signal heartbeat_seen : std_logic;
    signal watchdog_count : natural range 0 to WATCHDOG_TICKS;
    signal alive, tripped, active : std_logic;

    signal target_duty, applied_duty : duty_pair_t;
    signal target_rev, applied_rev : std_logic_vector(1 downto 0);
    signal ramp_count : natural range 0 to RAMP_TICKS - 1;
    signal ramp_tick : std_logic;
    signal pwm_count : natural range 0 to PWM_PERIOD - 1;

    signal sync_a1, sync_a2, sync_b1, sync_b2 : std_logic_vector(1 downto 0);
    signal enc_prev : state_pair_t;
    signal enc_count : count_pair_t;
    signal glitches : unsigned(3 downto 0);
begin
    active <= drive_word(18) and alive and not tripped;

    -- Target speed for each wheel, from the ARM (manual) or the FPGA guidance (auto).
    process (drive_word, guidance, active)
        variable cruise, turn : unsigned(7 downto 0);
    begin
        cruise := unsigned(drive_word(7 downto 0));
        turn := unsigned(drive_word(15 downto 8));
        target_duty(0) <= (others => '0');
        target_duty(1) <= (others => '0');
        target_rev <= "00";
        if active = '1' then
            if drive_word(19) = '0' then
                target_duty(0) <= cruise;
                target_duty(1) <= turn;
                target_rev <= drive_word(17 downto 16);
            elsif guidance = GO_FORWARD then
                target_duty(0) <= cruise;
                target_duty(1) <= cruise;
            elsif guidance = TURN_LEFT then
                -- Pivot in place: left wheel back, right wheel forward.
                target_duty(0) <= turn;
                target_duty(1) <= turn;
                target_rev <= "01";
            elsif guidance = TURN_RIGHT then
                target_duty(0) <= turn;
                target_duty(1) <= turn;
                target_rev <= "10";
            end if;
        end if;
    end process;

    -- Watchdog: the host must keep toggling bit 31 while the rover is armed.
    process (clk)
    begin
        if rising_edge(clk) then
            if reset_n = '0' then
                heartbeat_seen <= '0';
                watchdog_count <= 0;
                alive <= '0';
                tripped <= '0';
            elsif drive_word(31) /= heartbeat_seen then
                heartbeat_seen <= drive_word(31);
                watchdog_count <= 0;
                alive <= '1';
                if drive_word(18) = '0' then
                    tripped <= '0';      -- only an explicit disarm clears a trip
                end if;
            elsif watchdog_count = WATCHDOG_TICKS then
                alive <= '0';
                if drive_word(18) = '1' and alive = '1' then
                    tripped <= '1';
                end if;
            else
                watchdog_count <= watchdog_count + 1;
            end if;
        end if;
    end process;

    -- Duty slew limiter: ramps by one step per tick and passes through zero
    -- before reversing, which protects the gearboxes and the battery.
    process (clk)
    begin
        if rising_edge(clk) then
            ramp_tick <= '0';
            if reset_n = '0' then
                ramp_count <= 0;
                applied_duty(0) <= (others => '0');
                applied_duty(1) <= (others => '0');
                applied_rev <= "00";
            else
                if ramp_count = RAMP_TICKS - 1 then
                    ramp_count <= 0;
                    ramp_tick <= '1';
                else
                    ramp_count <= ramp_count + 1;
                end if;

                for wheel in 0 to 1 loop
                    if active = '0' then
                        applied_duty(wheel) <= (others => '0');   -- immediate stop
                    elsif ramp_tick = '1' then
                        if target_rev(wheel) /= applied_rev(wheel) then
                            if applied_duty(wheel) = 0 then
                                applied_rev(wheel) <= target_rev(wheel);
                            else
                                applied_duty(wheel) <= applied_duty(wheel) - 1;
                            end if;
                        elsif applied_duty(wheel) < target_duty(wheel) then
                            applied_duty(wheel) <= applied_duty(wheel) + 1;
                        elsif applied_duty(wheel) > target_duty(wheel) then
                            applied_duty(wheel) <= applied_duty(wheel) - 1;
                        end if;
                    end if;
                end loop;
            end if;
        end if;
    end process;

    -- 16 kHz PWM with registered outputs.
    process (clk)
    begin
        if rising_edge(clk) then
            if reset_n = '0' then
                pwm_count <= 0;
                motor_pwm <= "00";
                motor_dir <= "00";
            else
                if pwm_count = PWM_PERIOD - 1 then
                    pwm_count <= 0;
                else
                    pwm_count <= pwm_count + 1;
                end if;
                for wheel in 0 to 1 loop
                    if pwm_count < to_integer(applied_duty(wheel)) * PWM_SCALE then
                        motor_pwm(wheel) <= '1';
                    else
                        motor_pwm(wheel) <= '0';
                    end if;
                    motor_dir(wheel) <= applied_rev(wheel) xor drive_word(20 + wheel);
                end loop;
            end if;
        end if;
    end process;

    -- Two-flop synchronizers and 4x quadrature decoding. A leads B counts up.
    process (clk)
        variable current : std_logic_vector(1 downto 0);
        variable step : std_logic_vector(3 downto 0);
    begin
        if rising_edge(clk) then
            if reset_n = '0' then
                sync_a1 <= "00"; sync_a2 <= "00";
                sync_b1 <= "00"; sync_b2 <= "00";
                enc_prev(0) <= "00"; enc_prev(1) <= "00";
                enc_count(0) <= (others => '0');
                enc_count(1) <= (others => '0');
                glitches <= (others => '0');
            else
                sync_a1 <= enc_a; sync_a2 <= sync_a1;
                sync_b1 <= enc_b; sync_b2 <= sync_b1;
                for wheel in 0 to 1 loop
                    current := sync_a2(wheel) & sync_b2(wheel);
                    step := enc_prev(wheel) & current;
                    enc_prev(wheel) <= current;
                    case step is
                        when "0010" | "1011" | "1101" | "0100" =>
                            enc_count(wheel) <= enc_count(wheel) + 1;
                        when "0001" | "0111" | "1110" | "1000" =>
                            enc_count(wheel) <= enc_count(wheel) - 1;
                        when "0011" | "1100" | "0110" | "1001" =>
                            -- Both channels changed in one clock: a missed state.
                            if glitches /= "1111" then
                                glitches <= glitches + 1;
                            end if;
                        when others =>
                            null;
                    end case;
                end loop;
            end if;
        end if;
    end process;

    counts_word <= std_logic_vector(enc_count(1)) & std_logic_vector(enc_count(0));
    status_word <= "1101" & std_logic_vector(glitches) & drive_word(19) & guidance
                   & tripped & active & applied_rev
                   & std_logic_vector(applied_duty(1)) & std_logic_vector(applied_duty(0));
end architecture;
