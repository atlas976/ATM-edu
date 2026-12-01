----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.11.2026 12:39:10
-- Design Name: 
-- Module Name: aal1_crc_gen - Behavioral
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

entity aal1_crc_gen is
    Port ( csi : in STD_LOGIC;
           sn : in STD_LOGIC_VECTOR (2 downto 0);
           snp : out STD_LOGIC_VECTOR (3 downto 0));
end aal1_crc_gen;

architecture Behavioral of aal1_crc_gen is  
    signal snp_buffer : STD_LOGIC_VECTOR (3 downto 0);
begin
    snp_buffer(3) <= sn(2) XOR sn(1);
    snp_buffer(2) <= (sn(2) AND sn(1) AND sn(0)) OR (sn(2) AND NOT(sn(1)) AND NOT(sn(0))) OR (NOT(sn(2)) AND sn(1) AND NOT(sn(0))) OR (NOT(sn(2)) AND NOT(sn(1)) AND sn(0));
    snp_buffer(1) <= sn(2) XOR sn(0);
    snp_buffer(0) <= csi XOR sn(2) XOR sn(1) XOR sn(0) XOR snp_buffer(3) XOR snp_buffer(2) XOR snp_buffer(1);
    snp <= snp_buffer;

end Behavioral;
