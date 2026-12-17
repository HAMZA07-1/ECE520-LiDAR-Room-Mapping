library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lidar_guidance is
    port (
        clk           : in  std_logic;
        reset_n       : in  std_logic;
        abort_scan    : in  std_logic;
        scan_complete : in  std_logic;
        threshold_mm  : in  unsigned(15 downto 0);
        front_mm      : in  unsigned(15 downto 0);
        left_mm       : in  unsigned(15 downto 0);
        right_mm      : in  unsigned(15 downto 0);
        guidance      : out std_logic_vector(2 downto 0);
        reason        : out std_logic_vector(1 downto 0)
    );
end entity;

architecture rtl of lidar_guidance is
    constant NO_RETURN : unsigned(15 downto 0) := (others => '1');
    constant TURN_MARGIN_MM : unsigned(16 downto 0) := to_unsigned(150, 17);
    constant STOP       : std_logic_vector(2 downto 0) := "000";
    constant GO_FORWARD : std_logic_vector(2 downto 0) := "001";
    constant TURN_LEFT  : std_logic_vector(2 downto 0) := "010";
    constant TURN_RIGHT : std_logic_vector(2 downto 0) := "100";
    constant CLEARANCE     : std_logic_vector(1 downto 0) := "00";
    constant TURN_HELD     : std_logic_vector(1 downto 0) := "01";
    constant FRONT_UNKNOWN : std_logic_vector(1 downto 0) := "10";
    constant ALL_BLOCKED   : std_logic_vector(1 downto 0) := "11";
    signal decision : std_logic_vector(2 downto 0);
begin
    guidance <= decision;

    process (clk)
        variable left_clear, right_clear : boolean;
    begin
        if rising_edge(clk) then
            if reset_n = '0' or abort_scan = '1' then
                decision <= STOP;
                reason <= CLEARANCE;
            elsif scan_complete = '1' then
                left_clear := left_mm /= NO_RETURN and left_mm > threshold_mm;
                right_clear := right_mm /= NO_RETURN and right_mm > threshold_mm;
                reason <= CLEARANCE;

                if front_mm = NO_RETURN then
                    decision <= STOP;
                    reason <= FRONT_UNKNOWN;
                elsif front_mm > threshold_mm then
                    decision <= GO_FORWARD;
                elsif left_clear and right_clear then
                    -- Retain the previous turn until the other side gains 150 mm.
                    if decision = TURN_LEFT and
                       resize(right_mm, 17) < resize(left_mm, 17) + TURN_MARGIN_MM then
                        decision <= TURN_LEFT;
                        if right_mm > left_mm then
                            reason <= TURN_HELD;
                        end if;
                    elsif decision = TURN_RIGHT and
                          resize(left_mm, 17) < resize(right_mm, 17) + TURN_MARGIN_MM then
                        decision <= TURN_RIGHT;
                        if left_mm > right_mm then
                            reason <= TURN_HELD;
                        end if;
                    elsif left_mm >= right_mm then
                        decision <= TURN_LEFT;
                    else
                        decision <= TURN_RIGHT;
                    end if;
                elsif left_clear then
                    decision <= TURN_LEFT;
                elsif right_clear then
                    decision <= TURN_RIGHT;
                else
                    decision <= STOP;
                    reason <= ALL_BLOCKED;
                end if;
            end if;
        end if;
    end process;
end architecture;
