----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.12.2026 11:21:43
-- Design Name: 
-- Module Name: ctl_in - Behavioral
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

entity ctl_in is
    Port ( ready : out STD_LOGIC;
           we_fifo : out STD_LOGIC;
           output_head : out STD_LOGIC;
           hg_done : in STD_LOGIC;
           inc_aal1 : out STD_LOGIC;
           clk : in STD_LOGIC;
           res : in STD_LOGIC;
           sel : out STD_LOGIC_VECTOR(1 downto 0));
end ctl_in;

architecture Behavioral of ctl_in is
    
    -- states
    type ctl_in_states is (init, start, head_write, new_aal1, aal1_write, waiting, data_write, last_byte);
    signal cur_ctl_in_state : ctl_in_states := init;
    signal next_ctl_in_state : ctl_in_states := init;
    
    -- tmp signals and other
    signal data_cnt : std_logic_vector (8 downto 0);
    signal ready_cnt : std_logic := '0';
begin

    FSM_reg : process(clk)
        
    begin
        if rising_edge(clk) then
            if res = '1' then
                cur_ctl_in_state <= init;
            else
                cur_ctl_in_state <= next_ctl_in_state;
            end if;
        end if;
    end process;
    
    
    
    FSM_state_and_output_logic : process(hg_done, data_cnt, cur_ctl_in_state)
        
    begin
    
        -- next state logic
        
        -- standard assignment
        next_ctl_in_state <= cur_ctl_in_state;
        
        if cur_ctl_in_state = init and hg_done = '1' then
            next_ctl_in_state <= start;
        elsif cur_ctl_in_state = start then
            next_ctl_in_state <= head_write;
        elsif cur_ctl_in_state = head_write and unsigned(data_cnt) = 4 then
            next_ctl_in_state <= new_aal1;
        elsif cur_ctl_in_state = new_aal1 then
            next_ctl_in_state <= aal1_write;
        elsif cur_ctl_in_state = aal1_write then
            next_ctl_in_state <= waiting;
        elsif cur_ctl_in_state = waiting and data_cnt(2 downto 0) = "111" and unsigned(data_cnt) /= 375 then
            next_ctl_in_state <= data_write;
        elsif cur_ctl_in_state = data_write then
            next_ctl_in_state <= waiting;
        elsif cur_ctl_in_state = waiting and data_cnt(2 downto 0) = "111" and unsigned(data_cnt) = 375 then
            next_ctl_in_state <= last_byte;
        elsif cur_ctl_in_state = last_byte then
            next_ctl_in_state <= head_write;
        end if;
        
        -- output logic
        case cur_ctl_in_state is
            when init => ready <= '0';
                         ready_cnt <= '0';
                         output_head <= '0';
                         inc_aal1 <= '0';
                         sel <= "00";
                         we_fifo <= '0';
            when start => ready <= '1';
                         ready_cnt <= '1';
                         output_head <= '1';
                         inc_aal1 <= '0';
                         sel <= "00";
                         we_fifo <= '0';
            when head_write => ready <= '1';
                         ready_cnt <= '1';
                         output_head <= '1';
                         inc_aal1 <= '0';
                         sel <= "10";
                         we_fifo <= '1';
            when new_aal1 => ready <= '1';
                         ready_cnt <= '1';
                         output_head <= '0';
                         inc_aal1 <= '1';
                         sel <= "10";
                         we_fifo <= '1';
            when aal1_write => ready <= '1';
                         ready_cnt <= '1';
                         output_head <= '0';
                         inc_aal1 <= '0';
                         sel <= "01";
                         we_fifo <= '1';
            when waiting => ready <= '1';
                         ready_cnt <= '1';
                         output_head <= '0';
                         inc_aal1 <= '0';
                         sel <= "00";
                         we_fifo <= '0';
            when data_write => ready <= '1';
                         ready_cnt <= '1';            
                         output_head <= '0';
                         inc_aal1 <= '0';
                         sel <= "00";
                         we_fifo <= '1';
            when last_byte => ready <= '1';
                         ready_cnt <= '1';
                         output_head <= '1';
                         inc_aal1 <= '0';
                         sel <= "00";
                         we_fifo <= '1';
            when others => report "Unvalid state for Output!" severity failure;
         end case;

    end process;
    
    
    
    data_count : process(clk)
    begin
        if rising_edge(clk) then
            if res = '1' or ready_cnt = '0' or unsigned(data_cnt) = 375 then
                data_cnt <= (others => '0');
            elsif ready_cnt = '1' then
                data_cnt <= std_logic_vector(unsigned(data_cnt) + 1);
            end if;
        end if;
    end process;


end Behavioral;
