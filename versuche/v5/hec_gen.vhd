----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01.12.2026 11:39:21
-- Design Name: 
-- Module Name: hec_gen - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity hec_gen is
    Port ( clk : in STD_LOGIC := '0';
           res : in STD_LOGIC := '0';
           enab : in STD_LOGIC := '0';
           data : in STD_LOGIC := '0';
           hec : out STD_LOGIC_VECTOR (7 downto 0));
end hec_gen;
    

architecture Behavioral of hec_gen is
    signal crc : std_logic_vector(7 downto 0);
    signal ff0_in : std_logic;
    signal d_in : std_logic_vector(0 to 7);
begin

    ff0_in <= data XOR crc(7);

    shift : for i in 0 to 7 generate

        ff0 : if i = 0 generate
            d_in(i) <= ff0_in;
        end generate;

        ff1_ff2 : if i > 0 AND i < 3 generate
            d_in(i) <= crc(i-1) XOR ff0_in;
        end generate;

        ff3_to_ff7 : if i >= 3 generate
            d_in(i) <= crc(i-1);
        end generate;

        dff : entity work.my_dff_re(behav)
            port map (
                d   => d_in(i),
                clk => clk,
                en  => enab,
                res => res,
                q   => crc(i),
                qb  => open
            );

    end generate;

    hec <= crc XOR X"55";

end Behavioral;

