library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.trig_rom_pkg.all;

entity lidar_accel is
    generic (FIFO_DEPTH : positive := 16);
    port (
        clk          : in  std_logic;
        reset_n      : in  std_logic;
        command_word : in  std_logic_vector(31 downto 0);
        xy_word      : out std_logic_vector(31 downto 0);
        status_word  : out std_logic_vector(31 downto 0);
        obstacle_led : out std_logic;
        guidance_leds : out std_logic_vector(2 downto 0)
    );
end entity;

architecture rtl of lidar_accel is
    constant PUSH_POINT : std_logic_vector(2 downto 0) := "000";
    constant BEGIN_SCAN : std_logic_vector(2 downto 0) := "001";
    constant POP_RESULT : std_logic_vector(2 downto 0) := "010";
    constant END_SCAN   : std_logic_vector(2 downto 0) := "011";
    constant READ_STAT  : std_logic_vector(2 downto 0) := "100";
    constant ABORT_SCAN : std_logic_vector(2 downto 0) := "101";

    constant FRONT : natural := 0;
    constant RIGHT : natural := 1;
    constant LEFT  : natural := 2;
    constant REAR  : natural := 3;
    subtype sector_t is natural range FRONT to REAR;
    subtype distance_t is unsigned(15 downto 0);
    constant NO_RETURN : distance_t := (others => '1');
    type sector_minima_t is array (sector_t) of distance_t;
    type metadata_t is record
        distance_mm : distance_t;
        sector      : sector_t;
        in_range    : std_logic;
    end record;

    signal opcode : std_logic_vector(2 downto 0);
    signal pending, ack, command_error, scan_active, flush : std_logic;
    signal last_flags : std_logic_vector(1 downto 0);
    signal threshold_mm : distance_t;
    signal in_write, in_ready, in_available, in_read : std_logic;
    signal out_write, out_ready, out_available, out_read : std_logic;
    signal input_used, output_used, input_peak, output_peak : natural range 0 to FIFO_DEPTH;
    signal sample_word : std_logic_vector(24 downto 0);
    signal result_word, oldest_result : std_logic_vector(33 downto 0);
    signal advance, queues_empty, scan_complete : std_logic;
    signal guidance : std_logic_vector(2 downto 0);
    signal guidance_reason : std_logic_vector(1 downto 0);
    signal stage0_valid, stage1_valid, stage2_valid : std_logic;
    signal angle0 : natural range 0 to 359;
    signal meta0, meta1, meta2 : metadata_t;
    signal coeff1 : std_logic_vector(31 downto 0);
    signal x_product, y_product : signed(32 downto 0);
    signal min_distance : sector_minima_t;
    signal valid_count, rejected_count : unsigned(15 downto 0);
    signal work_cycles, blocked_cycles : unsigned(31 downto 0);

    function sector_for(degree : natural) return sector_t is
    begin
        if degree <= 30 or degree >= 330 then
            return FRONT;
        elsif degree <= 120 then
            return RIGHT;
        elsif degree >= 240 then
            return LEFT;
        end if;
        return REAR;
    end function;
begin
    opcode <= command_word(30 downto 28);
    pending <= '1' when reset_n = '1' and command_word(31) /= ack else '0';
    flush <= pending when opcode = ABORT_SCAN else '0';
    in_write <= pending and scan_active when opcode = PUSH_POINT else '0';
    out_read <= pending and scan_active when opcode = POP_RESULT else '0';
    out_write <= stage2_valid and scan_active;
    -- A full output queue stalls all three stages together.
    advance <= '1' when stage2_valid = '0' or out_ready = '1' else '0';
    in_read <= scan_active and advance;
    queues_empty <= '1' when in_available = '0' and out_available = '0'
                    and (stage0_valid or stage1_valid or stage2_valid) = '0' else '0';
    scan_complete <= pending and scan_active and queues_empty when opcode = END_SCAN else '0';
    -- Bit 5 advertises the registered guidance diagnostics to the PS.
    status_word <= ack & (in_ready and scan_active) & out_available & queues_empty
                   & command_error & scan_active & "00" & x"A2"
                   & x"00" & guidance_reason & '1' & guidance & last_flags;
    guidance_leds <= guidance;

    steering : entity work.lidar_guidance
        port map (
            clk => clk,
            reset_n => reset_n,
            abort_scan => flush,
            scan_complete => scan_complete,
            threshold_mm => threshold_mm,
            front_mm => min_distance(FRONT),
            left_mm => min_distance(LEFT),
            right_mm => min_distance(RIGHT),
            guidance => guidance,
            reason => guidance_reason
        );

    input_fifo : entity work.lidar_fifo
        generic map (WIDTH => 25, DEPTH => FIFO_DEPTH)
        port map (clk, reset_n, flush, in_write, in_ready, command_word(24 downto 0),
                  in_available, in_read, sample_word, input_used);

    output_fifo : entity work.lidar_fifo
        generic map (WIDTH => 34, DEPTH => FIFO_DEPTH)
        port map (clk, reset_n, flush, out_write, out_ready, result_word,
                  out_available, out_read, oldest_result, output_used);

    process (stage2_valid, meta2, x_product, y_product, threshold_mm)
        variable packed : std_logic_vector(33 downto 0);
    begin
        packed := (others => '0');
        if stage2_valid = '1' and meta2.in_range = '1' then
            packed(15 downto 0) := std_logic_vector(resize(shift_right(x_product, 14), 16));
            packed(31 downto 16) := std_logic_vector(resize(shift_right(y_product, 14), 16));
            packed(32) := '1';
            if meta2.sector = FRONT and meta2.distance_mm <= threshold_mm then
                packed(33) := '1';
            end if;
        end if;
        result_word <= packed;
    end process;

    process (clk)
        variable raw_angle : natural range 0 to 511;
        variable raw_distance : distance_t;
        variable decoded : metadata_t;
    begin
        if rising_edge(clk) then
            if reset_n = '0' or flush = '1' then
                stage0_valid <= '0';
                stage1_valid <= '0';
                stage2_valid <= '0';
            elsif scan_active = '1' and advance = '1' then
                stage0_valid <= in_available;
                stage1_valid <= stage0_valid;
                stage2_valid <= stage1_valid;

                if in_available = '1' then
                    raw_angle := to_integer(unsigned(sample_word(24 downto 16)));
                    raw_distance := unsigned(sample_word(15 downto 0));
                    angle0 <= 0;
                    decoded := (distance_mm => raw_distance, sector => FRONT, in_range => '0');
                    if raw_angle < 360 and raw_distance >= 100 and raw_distance <= 12000 then
                        angle0 <= raw_angle;
                        decoded.sector := sector_for(raw_angle);
                        decoded.in_range := '1';
                    end if;
                    meta0 <= decoded;
                end if;
                if stage0_valid = '1' then
                    coeff1 <= TRIG_ROM(angle0);
                    meta1 <= meta0;
                end if;
                if stage1_valid = '1' then
                    x_product <= signed('0' & meta1.distance_mm) * signed(coeff1(15 downto 0));
                    y_product <= signed('0' & meta1.distance_mm) * signed(coeff1(31 downto 16));
                    meta2 <= meta1;
                end if;
            end if;
        end if;
    end process;

    process (clk)
        variable configured_threshold : distance_t;
    begin
        if rising_edge(clk) then
            if reset_n = '0' then
                ack <= '0';
                command_error <= '0';
                scan_active <= '0';
                obstacle_led <= '0';
                last_flags <= (others => '0');
                xy_word <= (others => '0');
                threshold_mm <= to_unsigned(700, 16);
                min_distance <= (others => NO_RETURN);
                valid_count <= (others => '0');
                rejected_count <= (others => '0');
                work_cycles <= (others => '0');
                blocked_cycles <= (others => '0');
                input_peak <= 0;
                output_peak <= 0;
            else
                if scan_active = '1' then
                    if input_used > input_peak then input_peak <= input_used; end if;
                    if output_used > output_peak then output_peak <= output_used; end if;
                    if advance = '0' then
                        blocked_cycles <= blocked_cycles + 1;
                    elsif (in_available or stage0_valid or stage1_valid or stage2_valid) = '1' then
                        work_cycles <= work_cycles + 1;
                    end if;
                    -- Update the statistics when the result is committed to the output FIFO.
                    if stage2_valid = '1' and out_ready = '1' then
                        if meta2.in_range = '1' then
                            valid_count <= valid_count + 1;
                            if meta2.distance_mm < min_distance(meta2.sector) then
                                min_distance(meta2.sector) <= meta2.distance_mm;
                            end if;
                        else
                            rejected_count <= rejected_count + 1;
                        end if;
                    end if;
                end if;

                if pending = '1' then
                    ack <= command_word(31);
                    command_error <= '0';
                    case opcode is
                        when BEGIN_SCAN =>
                            configured_threshold := unsigned(command_word(15 downto 0));
                            if scan_active = '0' and queues_empty = '1'
                               and configured_threshold >= 100 and configured_threshold <= 12000 then
                                threshold_mm <= configured_threshold;
                                scan_active <= '1';
                                min_distance <= (others => NO_RETURN);
                                valid_count <= (others => '0');
                                rejected_count <= (others => '0');
                                work_cycles <= (others => '0');
                                blocked_cycles <= (others => '0');
                                input_peak <= 0;
                                output_peak <= 0;
                                last_flags <= (others => '0');
                            else
                                command_error <= '1';
                            end if;
                        when PUSH_POINT =>
                            if scan_active = '0' or in_ready = '0' then
                                command_error <= '1';
                            end if;
                        when POP_RESULT =>
                            if scan_active = '1' and out_available = '1' then
                                xy_word <= oldest_result(31 downto 0);
                                last_flags <= oldest_result(33 downto 32);
                            else
                                command_error <= '1';
                            end if;
                        when END_SCAN =>
                            if scan_complete = '1' then
                                scan_active <= '0';
                                obstacle_led <= '0';
                                if min_distance(FRONT) <= threshold_mm then
                                    obstacle_led <= '1';
                                end if;
                            else
                                command_error <= '1';
                            end if;
                        when READ_STAT =>
                            if scan_active = '1' then
                                command_error <= '1';
                            else
                                case command_word(3 downto 0) is
                                    when x"0" =>
                                        xy_word(31 downto 16) <= std_logic_vector(rejected_count);
                                        xy_word(15 downto 0) <= std_logic_vector(valid_count);
                                    when x"1" =>
                                        xy_word(31 downto 16) <= std_logic_vector(min_distance(RIGHT));
                                        xy_word(15 downto 0) <= std_logic_vector(min_distance(FRONT));
                                    when x"2" =>
                                        xy_word(31 downto 16) <= std_logic_vector(min_distance(REAR));
                                        xy_word(15 downto 0) <= std_logic_vector(min_distance(LEFT));
                                    when x"3" => xy_word <= std_logic_vector(work_cycles);
                                    when x"4" => xy_word <= std_logic_vector(blocked_cycles);
                                    when x"5" =>
                                        xy_word(31 downto 16) <= std_logic_vector(to_unsigned(output_peak, 16));
                                        xy_word(15 downto 0) <= std_logic_vector(to_unsigned(input_peak, 16));
                                    when others => command_error <= '1';
                                end case;
                            end if;
                        when ABORT_SCAN =>
                            scan_active <= '0';
                            obstacle_led <= '0';
                            last_flags <= (others => '0');
                        when others =>
                            command_error <= '1';
                    end case;
                end if;
            end if;
        end if;
    end process;
end architecture;
