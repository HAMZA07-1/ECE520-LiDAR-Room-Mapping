library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;
use std.env.finish;

entity lidar_accel_tb is
end entity;

architecture test of lidar_accel_tb is
    constant DEPTH : positive := 16;
    constant FULL_CAPACITY : positive := 2 * DEPTH + 3;
    constant CYCLE : time := 10 ns;
    constant STOP       : std_logic_vector(2 downto 0) := "000";
    constant GO_FORWARD : std_logic_vector(2 downto 0) := "001";
    constant TURN_LEFT  : std_logic_vector(2 downto 0) := "010";
    constant TURN_RIGHT : std_logic_vector(2 downto 0) := "100";
    constant CLEARANCE     : std_logic_vector(1 downto 0) := "00";
    constant TURN_HELD     : std_logic_vector(1 downto 0) := "01";
    constant FRONT_UNKNOWN : std_logic_vector(1 downto 0) := "10";
    constant ALL_BLOCKED   : std_logic_vector(1 downto 0) := "11";
    type samples_t is array (0 to 2) of natural;
    constant GUIDANCE_ANGLES : samples_t := (0, 270, 90);
    constant GUIDANCE_THRESHOLD : natural := 700;
    type guidance_fixture_t is record
        ranges_mm : samples_t;
        direction : std_logic_vector(2 downto 0);
        reason    : std_logic_vector(1 downto 0);
    end record;
    type guidance_fixtures_t is array (natural range <>) of guidance_fixture_t;
    constant GUIDANCE_FIXTURES : guidance_fixtures_t := (
        ((650, 1000, 1000), TURN_LEFT, CLEARANCE),
        ((650, 1000, 1149), TURN_LEFT, TURN_HELD),
        ((650, 1000, 1150), TURN_RIGHT, CLEARANCE),
        ((650, 1299, 1150), TURN_RIGHT, TURN_HELD),
        ((650, 1300, 1150), TURN_LEFT, CLEARANCE),
        ((650, 700, 701), TURN_RIGHT, CLEARANCE),
        ((650, 701, 700), TURN_LEFT, CLEARANCE),
        ((650, 0, 1100), TURN_RIGHT, CLEARANCE),
        ((650, 0, 700), STOP, ALL_BLOCKED),
        ((0, 1100, 1300), STOP, FRONT_UNKNOWN),
        ((701, 0, 0), GO_FORWARD, CLEARANCE),
        ((700, 0, 0), STOP, ALL_BLOCKED)
    );
    signal clk : std_logic := '0';
    signal reset_n : std_logic := '0';
    signal command_word : std_logic_vector(31 downto 0) := (others => '0');
    signal xy_word, status_word : std_logic_vector(31 downto 0);
    signal obstacle_led : std_logic;
    signal guidance_leds : std_logic_vector(2 downto 0);
begin
    clk <= not clk after CYCLE / 2;
    dut : entity work.lidar_accel
        generic map (FIFO_DEPTH => DEPTH)
        port map (clk, reset_n, command_word, xy_word, status_word, obstacle_led, guidance_leds);

    process
        variable tag : std_logic := '0';
        variable current_angle : natural;
        variable current_distance : natural;
        variable previous_guidance : std_logic_vector(2 downto 0);
        variable previous_reason : std_logic_vector(1 downto 0);

        procedure command(op, angle, data : natural; expected_error : std_logic := '0') is
        begin
            tag := not tag;
            command_word <= tag & std_logic_vector(to_unsigned(op, 3))
                & "000" & std_logic_vector(to_unsigned(angle, 9))
                & std_logic_vector(to_unsigned(data, 16));
            wait until status_word(31) = tag for CYCLE * 12;
            wait for 1 ns;
            assert status_word(31) = tag report "Command acknowledgement timed out" severity failure;
            assert status_word(27) = expected_error
                report "Unexpected command error for opcode " & integer'image(op) severity failure;
        end procedure;

        procedure push(angle, distance : natural) is
        begin
            if status_word(30) /= '1' then
                wait until status_word(30) = '1' for CYCLE * 20;
            end if;
            assert status_word(30) = '1' report "Input was unexpectedly full" severity failure;
            command(0, angle, distance);
        end procedure;

        procedure pop_check(angle, distance : natural; valid, near : std_logic) is
            variable radians : real;
            variable expected_x, expected_y, actual_x, actual_y : integer;
        begin
            expected_x := 0;
            expected_y := 0;
            if valid = '1' then
                radians := real(angle) * MATH_PI / 180.0;
                expected_x := integer(floor(real(distance) * round(16384.0 * cos(radians)) / 16384.0));
                expected_y := integer(floor(real(distance) * round(16384.0 * sin(radians)) / 16384.0));
            end if;
            if status_word(29) /= '1' then
                wait until status_word(29) = '1' for CYCLE * 20;
            end if;
            assert status_word(29) = '1' report "Expected a result in the FIFO" severity failure;
            command(2, 0, 0);
            actual_x := to_integer(signed(xy_word(15 downto 0)));
            actual_y := to_integer(signed(xy_word(31 downto 16)));
            assert status_word(1 downto 0) = (near & valid)
                report "Flags do not match at angle " & integer'image(angle) severity failure;
            assert actual_x = expected_x and actual_y = expected_y
                report "Coordinate mismatch for angle " & integer'image(angle)
                    & " and range " & integer'image(distance) & " mm. Expected ("
                    & integer'image(expected_x) & ", " & integer'image(expected_y)
                    & "), received (" & integer'image(actual_x) & ", " & integer'image(actual_y) & ")"
                severity failure;
        end procedure;

        procedure expect_pair(index, low, high : natural) is
        begin
            command(4, 0, index);
            assert unsigned(xy_word(15 downto 0)) = low and unsigned(xy_word(31 downto 16)) = high
                report "Wrong stats for selector " & integer'image(index) severity failure;
        end procedure;

        procedure expect_guidance(expected : std_logic_vector(2 downto 0);
                                  expected_reason : std_logic_vector(1 downto 0) := CLEARANCE) is
        begin
            assert guidance_leds = expected and status_word(4 downto 2) = expected
                report "Unexpected steering decision or status readback"
                severity failure;
            assert status_word(5) = '1' and status_word(7 downto 6) = expected_reason
                report "Missing guidance capability bit or wrong guidance reason"
                severity failure;
        end procedure;

    begin
        wait for 3 * CYCLE;
        reset_n <= '1';
        wait for CYCLE;
        assert status_word(23 downto 16) = x"A2" and status_word(28) = '1'
            and obstacle_led = '0' report "Reset state incorrect" severity failure;
        expect_guidance(STOP);

        command(1, 0, 99, '1');        -- Reject out-of-range threshold.
        command(1, 0, 700);
        command(2, 0, 0, '1');         -- Empty FIFO is reported without dropping a future result.
        for batch in 0 to 22 loop
            for index in 0 to DEPTH - 1 loop
                current_angle := batch * DEPTH + index;
                if current_angle < 360 then
                    push(current_angle, 1500);
                end if;
            end loop;
            for index in 0 to DEPTH - 1 loop
                current_angle := batch * DEPTH + index;
                if current_angle < 360 then
                    pop_check(current_angle, 1500, '1', '0');
                end if;
            end loop;
        end loop;
        report "Checked ordered X, Y and flags for all 360 angles";

        push(0, 700);
        push(90, 400);
        push(270, 850);
        push(180, 1000);
        push(360, 600);
        push(0, 99);
        push(180, 12001);
        push(30, 701);
        push(330, 100);
        push(180, 12000);
        command(3, 0, 0, '1');         -- End before draining results is rejected.
        expect_guidance(STOP);
        pop_check(0, 700, '1', '1');
        pop_check(90, 400, '1', '0');
        pop_check(270, 850, '1', '0');
        pop_check(180, 1000, '1', '0');
        pop_check(360, 600, '0', '0');
        pop_check(0, 99, '0', '0');
        pop_check(180, 12001, '0', '0');
        pop_check(30, 701, '1', '0');
        pop_check(330, 100, '1', '1');
        pop_check(180, 12000, '1', '0');
        assert obstacle_led = '0' report "LD0 changed before scan end" severity failure;
        command(3, 0, 0);
        assert obstacle_led = '1' report "Near-front return failed to light LD0" severity failure;
        expect_guidance(TURN_LEFT);
        expect_pair(0, 367, 3);
        expect_pair(1, 100, 400);
        expect_pair(2, 850, 1000);
        command(4, 0, 3);
        assert unsigned(xy_word) >= 370 report "Pipeline work count too small" severity failure;
        report "Checked range limits, sector minima and LD0 assertion";

        command(1, 0, 700);
        -- Drive commands on consecutive cycles so all three stages fill before stalling.
        for index in 1 to FULL_CAPACITY loop
            push(0, 1000 + index);
        end loop;
        assert status_word(29) = '1' and status_word(30) = '0'
            report "Expected input and output FIFOs to fill while the processor waits" severity failure;
        report "FIFO full waveform marker";
        command(0, 0, 500, '1');       -- This extra, closer point must never reach the output.
        for index in 1 to FULL_CAPACITY loop
            pop_check(0, 1000 + index, '1', '0');
        end loop;
        command(3, 0, 0);
        expect_pair(0, FULL_CAPACITY, 0);
        expect_pair(1, 1001, 65535);
        expect_pair(5, DEPTH, DEPTH);
        command(4, 0, 4);
        assert unsigned(xy_word) > 0 report "Expected nonzero pipeline stalls" severity failure;
        report "Checked 35 ordered results with " &
            integer'image(to_integer(unsigned(xy_word))) & " stalled clock cycles";
        assert obstacle_led = '0' report "LD0 did not clear after far-only scan" severity failure;
        expect_guidance(GO_FORWARD);

        command(1, 0, 600);
        push(0, 500);
        push(1, 500);
        command(5, 0, 0);
        assert status_word(28) = '1' and status_word(26) = '0'
            report "Abort must flush queues and pipeline" severity failure;
        expect_guidance(STOP);
        command(1, 0, 600);
        push(0, 900);
        pop_check(0, 900, '1', '0');
        command(3, 0, 0);
        expect_pair(0, 1, 0);
        expect_pair(1, 900, 65535);
        report "Checked flush and a successful scan after abort";

        command(1, 0, 700);
        command(4, 0, 0, '1');         -- Statistics are read after scan completion.
        push(0, 650);
        wait for 8 * CYCLE;           -- Holding the command must leave exactly one result.
        push(0, 650);                 -- A new tag accepts the same angle and range again.
        pop_check(0, 650, '1', '1');
        pop_check(0, 650, '1', '1');
        command(3, 0, 0);
        expect_pair(0, 2, 0);
        report "Checked single acceptance per tag and repeated payload with a new tag";
        expect_guidance(STOP, ALL_BLOCKED);

        report "Steering guidance waveform marker";
        for frame in GUIDANCE_FIXTURES'range loop
            previous_guidance := guidance_leds;
            previous_reason := status_word(7 downto 6);
            command(1, 0, GUIDANCE_THRESHOLD);
            for sample in GUIDANCE_ANGLES'range loop
                current_angle := GUIDANCE_ANGLES(sample);
                current_distance := GUIDANCE_FIXTURES(frame).ranges_mm(sample);
                push(current_angle, current_distance);
            end loop;
            for sample in GUIDANCE_ANGLES'range loop
                current_angle := GUIDANCE_ANGLES(sample);
                current_distance := GUIDANCE_FIXTURES(frame).ranges_mm(sample);
                if current_distance = 0 then
                    pop_check(current_angle, current_distance, '0', '0');
                elsif sample = 0 and current_distance <= GUIDANCE_THRESHOLD then
                    pop_check(current_angle, current_distance, '1', '1');
                else
                    pop_check(current_angle, current_distance, '1', '0');
                end if;
            end loop;
            expect_guidance(previous_guidance, previous_reason);
            command(3, 0, 0);
            expect_guidance(GUIDANCE_FIXTURES(frame).direction, GUIDANCE_FIXTURES(frame).reason);
        end loop;
        command(1, 0, 700);
        command(5, 0, 0);
        expect_guidance(STOP);
        report "Checked guidance decisions, reason bits and both 150 mm turn boundaries";

        report "PASS: coordinate pipeline, FIFO, command handshake and steering guidance";
        finish;
    end process;
end architecture;
