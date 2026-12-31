----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 22.12.2026 14:28:55
-- Design Name: 
-- Module Name: fifo - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity fifo is
    Generic ( ld_depth : natural := 7;
              level : natural := 53);
    Port ( data_in : in STD_LOGIC_VECTOR (7 downto 0);
           data_out : out STD_LOGIC_VECTOR (7 downto 0);
           we : in STD_LOGIC;
           re : in STD_LOGIC;
           full : out STD_LOGIC;
           empty : out STD_LOGIC;
           level_reached : out STD_LOGIC;
           clk_in : in STD_LOGIC;
           clk_out : in STD_LOGIC;
           res : in STD_LOGIC);
end fifo;

architecture Behavioral of fifo is
    type mem_type is array (0 to 2**ld_depth - 1) of std_logic_vector(7 downto 0);
    signal mem : mem_type;

    signal write_ptr, read_ptr : unsigned(ld_depth downto 0) := (others => '0');
    signal read_add1, read_add2 : unsigned(ld_depth downto 0) := (others => '0');
    signal write_add1, write_add2 : unsigned(ld_depth downto 0) := (others => '0');
    signal full_int, empty_int : std_logic;
begin

    write_mem : process(clk_in, res)
    begin
        if res = '1' then
            mem <= (others => (others => '0'));
        elsif rising_edge(clk_in) then
            if we = '1' and full_int = '0' then
                mem(to_integer(write_ptr(ld_depth - 1 downto 0))) <= data_in;
            end if;
        end if;
    end process;

    read_mem : process(clk_out, res)
    begin
        if res = '1' then
            data_out <= (others => '0');
        elsif rising_edge(clk_out) then
            if re = '1' and empty_int = '0' then
                data_out <= mem(to_integer(read_ptr(ld_depth - 1 downto 0)));
            end if;
        end if;
    end process;

    write_cnt : process(clk_in, res)
    begin
        if res = '1' then
            write_ptr <= (others => '0');
        elsif rising_edge(clk_in) then
            if we = '1' and full_int = '0' then
                write_ptr <= write_ptr + 1;
            end if;
        end if;
    end process;

    read_cnt : process(clk_out, res)
    begin
        if res = '1' then
            read_ptr <= (others => '0');
        elsif rising_edge(clk_out) then
            if re = '1' and empty_int = '0' then
                read_ptr <= read_ptr + 1;
            end if;
        end if;
    end process;

    sync_read : process(clk_in)
    begin
        if rising_edge(clk_in) then
            read_add1 <= read_ptr;
            read_add2 <= read_add1;
        end if;
    end process;

    sync_write : process(clk_out)
    begin
        if rising_edge(clk_out) then
            write_add1 <= write_ptr;
            write_add2 <= write_add1;
        end if;
    end process;
    
    -- comparison logic
    full_int <= '1' when write_ptr(ld_depth) /= read_add2(ld_depth) and
                        write_ptr(ld_depth - 1 downto 0) = read_add2(ld_depth - 1 downto 0) else '0';
    empty_int <= '1' when read_ptr = write_add2 else '0';
    level_reached <= '1' when (write_add2 - read_ptr) >= level else '0';

    full <= full_int;
    empty <= empty_int;

end Behavioral;
