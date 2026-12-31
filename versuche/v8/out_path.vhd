LIBRARY IEEE;
USE IEEE.std_logic_1164.ALL ;

ENTITY out_path IS
	PORT(net_clk : IN std_logic := '0';
		res : IN std_logic := '0';
		cell_start : IN std_logic := '0';
		level_reached : IN std_logic := '0';
		cell_clk : OUT std_logic := '0';
		fifo_read_enab : OUT std_logic := '0';
		fifo_data : IN std_logic_vector(7 DOWNTO 0) := (others => '0');
		atm_data : OUT std_logic_vector(7 DOWNTO 0) := (others => '0'));
END out_path;

ARCHITECTURE behav OF out_path IS
	SIGNAL lzg_start : std_logic := '0';
	SIGNAL cell_start_delayed : std_logic := '0';

	-- more declarations
    signal mux_sel : std_logic := '0';
	signal lzg_data : std_logic_vector (7 downto 0) := (others => '0');
	type state is (lzg_output, fifo_output);
	signal cur_state : state := lzg_output;

BEGIN
	p1:PROCESS (net_clk)
	BEGIN
		IF net_clk'EVENT AND net_clk = '1' THEN
			IF res='1' THEN
				cell_clk <= '0';
				cell_start_delayed <= '0';
			ELSE
				cell_start_delayed <= cell_start;
				cell_clk <= cell_start_delayed;
			END IF;
		END IF;
	END PROCESS p1;

	lzg_start <= cell_start_delayed;
	
	-- output_control
	output_control : process (net_clk)
    begin
        if rising_edge(net_clk) then
            if res = '1' then
                cur_state <= lzg_output;
                mux_sel <= '0';
            else
                if cell_start = '1' then
                    if level_reached = '1' then
                        cur_state <= fifo_output;
                    else
                        cur_state <= lzg_output;
                    end if;
                end if;

                case cur_state is
                    when lzg_output  => mux_sel <= '0';
                    when fifo_output => mux_sel <= '1';
                end case;
            end if;
        end if;
    end process output_control;

    fifo_read_enab <= '1' when cur_state = fifo_output else '0';
	
	-- lzg
	lzg : process (net_clk)
        variable count : natural range 0 to 53 := 0;
    begin
        if rising_edge(net_clk) then
            if res = '1' then
                count := 0;
            elsif lzg_start = '1' then
                count := 1;
            elsif count = 53 then
                count := 0;
            elsif count > 0 then
                count := count + 1;
            end if;

            case count is
                when 0 to 4 => lzg_data <= X"00";
                when 5      => lzg_data <= X"55";
                when others => lzg_data <= X"6A";
            end case;
        end if;
    end process lzg;
	
	-- mux
	atm_data <= fifo_data when mux_sel = '1' else lzg_data;
	

END behav;
