----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Lukas Fuchs
-- 
-- Create Date: 03.11.2026 10:54:45
-- Design Name: 
-- Module Name: sn_cnt - Behavioral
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

entity sn_cnt is
    Port ( clk : in STD_LOGIC;
           res : in STD_LOGIC;
           enable : in STD_LOGIC;
           cnt_0 : out STD_LOGIC;
           cnt_1 : out STD_LOGIC;
           cnt_2 : out STD_LOGIC);
end sn_cnt;

architecture Behavioral of sn_cnt is
    
    -- define components
    component my_dff_re 
        port(clk, d, en, res : IN STD_LOGIC;
            q, qb : OUT STD_LOGIC);
    end component;
    
    component my_and2 
        port (a, b : IN STD_LOGIC;
            y : OUT STD_LOGIC);
    end component;
    
    component my_and3
        port (
            a, b, c : in std_logic;
            y : out std_logic
        );
    end component;
    
    component my_nand2
        port(a, b : IN STD_LOGIC;
            y : OUT STD_LOGIC);
    end component;
    
    component my_or2 
        port (
            a , b : in std_logic;
            y : out std_logic
        );
    end component;
    
    -- first ff signals
    signal ff0_qb, ff0_q: std_logic;
    
    -- second ff signals
    signal ff1_qb, ff1_q: std_logic;
    
    -- third ff signals
    signal ff2_qb, ff2_q: std_logic;
    
    -- tempory buffer signals
    signal tmp0, tmp1, tmp2, tmp3, tmp4, tmp5, tmp6 : std_logic;

begin
    -- first ff
    ff0 : my_dff_re port map (d => ff0_qb, clk => clk, en => enable, res => res, q => ff0_q, qb => ff0_qb);
    
    -- between ff0 and ff1 logic
    and2_ff0_ff1_0 : my_and2 port map (a => ff0_q, b => ff1_qb, y => tmp0);
    and2_ff0_ff1_1 : my_and2 port map (a => ff0_qb, b => ff1_q, y => tmp1);
    or2_ff0_ff1 : my_or2 port map (a => tmp0, b => tmp1, y => tmp2);
    
    -- second ff
    ff1 : my_dff_re port map (d => tmp2, clk => clk, en => enable, res => res, q => ff1_q, qb => ff1_qb);
    
    -- between ff1 and ff2 logic
    nand2_ff1_ff2 : my_nand2 port map (a => ff0_q, b => ff1_q, y => tmp3);
    and2_ff1_ff2 : my_and2 port map (a => ff2_q, b => tmp3, y => tmp4);
    and3_ff1_ff2 : my_and3 port map (a => ff0_q, b => ff1_q, c => ff2_qb, y => tmp5);
    or2_ff1_ff2 : my_or2 port map (a => tmp4, b => tmp5, y => tmp6);
    
    -- third ff
    ff2 : my_dff_re port map (d => tmp6, clk => clk, en => enable, res => res, q => ff2_q, qb => ff2_qb);
    
    -- outputs assignment
    cnt_0 <= ff0_q;
    cnt_1 <= ff1_q;
    cnt_2 <= ff2_q;


end Behavioral;
