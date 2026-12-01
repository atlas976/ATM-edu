----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.11.2026 12:33:24
-- Design Name: 
-- Module Name: sn_cnt_tb - Behavioral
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

entity sn_cnt_tb is
-- no ports for this testbench
end sn_cnt_tb;

architecture Behavioral of sn_cnt_tb is
    component stim_gen 
        port (
            clk, res, enab : out std_logic
        );
    end component;
    
    component sn_cnt 
        port (
            clk, res, enable : in std_logic;
            cnt_0, cnt_1, cnt_2 : out std_logic
        );
    end component;
    -- simulation assignment values
    signal clk, res, enable : std_logic;
    
    -- simulation output values
    signal cnt_0, cnt_1, cnt_2 : std_logic;
    

begin
    
    tb : stim_gen port map ( clk => clk, res => res, enab => enable);
    mut : sn_cnt port map ( clk => clk, res => res, enable => enable, cnt_0 => cnt_0, cnt_1 => cnt_1, cnt_2 => cnt_2);

end Behavioral;
