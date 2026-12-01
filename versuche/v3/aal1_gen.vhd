----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.11.2026 12:36:13
-- Design Name: 
-- Module Name: aal1_gen - Behavioral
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

entity aal1_gen is
    Port ( aal1 : out STD_LOGIC_VECTOR (7 downto 0);
           clk : in STD_LOGIC;
           cnt_enab : in STD_LOGIC;
           res : in STD_LOGIC);
end aal1_gen;

architecture structural of aal1_gen is
    signal sn : std_logic_vector (2 downto 0);
    signal csi : std_logic := '0';
begin
    counter : entity work.sn_cnt(Behavioral)
        port map(clk => clk, enable => cnt_enab, res => res, cnt_0 => sn(0), cnt_1 => sn(1), cnt_2 => sn(2));
        
    crc_gen : entity work.aal1_crc_gen(Behavioral)
        port map(csi => csi, sn => sn, snp => aal1(3 downto 0));
        
    aal1(7) <= csi;
    aal1(6 downto 4) <= sn;


end structural;
