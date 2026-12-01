----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.11.2026 16:00:41
-- Design Name: 
-- Module Name: counter_unsigned - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity counter_unsigned is
    Port ( enab : in STD_LOGIC;
           res : in STD_LOGIC;
           clk : in STD_LOGIC;
           cnt_val : out STD_LOGIC_VECTOR (4 downto 0));
end counter_unsigned;

architecture Behavioral of counter_unsigned is
    signal cnt_val_unsigned : unsigned (4 downto 0) := (others => '0');
begin
    process (clk) is
    begin
        if rising_edge(clk) then
            if res = '1' then
                cnt_val_unsigned <= (others => '0');
            elsif enab = '1' then
                if cnt_val_unsigned = 24 then
                    cnt_val_unsigned <= (others => '0');
                else 
                    cnt_val_unsigned <= cnt_val_unsigned + 1;
                end if;
            end if;
        end if;
    end process;
    cnt_val <= std_logic_vector(cnt_val_unsigned);          
end Behavioral;
