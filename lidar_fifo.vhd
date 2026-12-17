library ieee;
use ieee.std_logic_1164.all;

-- One clock domain. A push and a pop can occur on the same edge.
entity lidar_fifo is
    generic (
        WIDTH : positive;
        DEPTH : positive := 16
    );
    port (
        clk      : in  std_logic;
        reset_n  : in  std_logic;
        flush    : in  std_logic;
        wr_valid : in  std_logic;
        wr_ready : out std_logic;
        wr_data  : in  std_logic_vector(WIDTH - 1 downto 0);
        rd_valid : out std_logic;
        rd_ready : in  std_logic;
        rd_data  : out std_logic_vector(WIDTH - 1 downto 0);
        used     : out natural range 0 to DEPTH
    );
end entity;

architecture rtl of lidar_fifo is
    type memory_t is array (0 to DEPTH - 1) of std_logic_vector(WIDTH - 1 downto 0);
    signal memory : memory_t;
    signal wr_pointer, rd_pointer : natural range 0 to DEPTH - 1;
    signal count : natural range 0 to DEPTH;
    signal do_write, do_read : std_logic;

    function next_pointer(pointer : natural) return natural is
    begin
        if pointer = DEPTH - 1 then
            return 0;
        end if;
        return pointer + 1;
    end function;
begin
    wr_ready <= '1' when count < DEPTH else '0';
    rd_valid <= '1' when count > 0 else '0';
    used <= count;
    rd_data <= memory(rd_pointer);
    do_write <= '1' when wr_valid = '1' and count < DEPTH else '0';
    do_read <= '1' when rd_ready = '1' and count > 0 else '0';

    process (clk)
    begin
        if rising_edge(clk) then
            if reset_n = '0' or flush = '1' then
                wr_pointer <= 0;
                rd_pointer <= 0;
                count <= 0;
            else
                if do_write = '1' then
                    memory(wr_pointer) <= wr_data;
                    wr_pointer <= next_pointer(wr_pointer);
                end if;
                if do_read = '1' then
                    rd_pointer <= next_pointer(rd_pointer);
                end if;
                if do_write = '1' and do_read = '0' then
                    count <= count + 1;
                elsif do_read = '1' and do_write = '0' then
                    count <= count - 1;
                end if;
            end if;
        end if;
    end process;
end architecture;
