library IEEE;
  use IEEE.std_logic_1164.ALL;



entity pack is 
  port (d_clk, net_clk : in std_logic := '0';
        res : in std_logic := '0';
        ready : out std_logic := '0';
        set_header : in std_logic := '0';
        head_in : in std_logic_vector (31 downto 0) := (others => '0');
        data : in std_logic := '0';
        cell_start : in std_logic := '0';
        cell_clk : out std_logic := '0';
        atm_data : out std_logic_vector (7 downto 0) := (others => '0')
       );
end entity pack;



architecture struct of pack is
  signal we_fifo : std_logic := '0';
  signal fifo_in : std_logic_vector (7 downto 0);
  signal level_reached : std_logic := '0';
  signal re_fifo : std_logic := '0';
  signal fifo_out : std_logic_vector (7 downto 0);
  signal full : std_logic := '0';
  signal empty : std_logic := '0';

begin
-- component initialisations
  ingress : entity work.ingress
    port map(	d_clk => d_clk,
	            res => res,
	            set_header => set_header,
	            header => head_in,
	            data => data,
	            ready => ready,
	            we_fifo => we_fifo,
	            fifo_data => fifo_in
            );

  fifo : entity work.fifo
    port map (
              data_in => fifo_in,
              data_out => fifo_out,
              we => we_fifo,
              re => re_fifo,
              res => res,
              clk_in => d_clk,
              clk_out => net_clk,
              full => full,
              empty => empty,
              level_reached => level_reached
             );

  out_path : entity work.out_path
    port map (
              net_clk => net_clk,
              res => res,
              cell_start => cell_start,
              level_reached => level_reached,
              cell_clk => cell_clk,
              fifo_read_enab => re_fifo,
              fifo_data => fifo_out,
              atm_data => atm_data
             );

-- only without synthesis
  --assert NOT(rising_edge(d_clk) AND full = '1' AND we_fifo = '1')
   -- report "Data loss: Fifo is full and d_clk active will result in overwritten data."
    --severity warning;
------------------------------



end architecture struct;
