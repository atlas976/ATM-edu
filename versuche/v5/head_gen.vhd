LIBRARY IEEE;
USE IEEE.std_logic_1164.ALL;
USE IEEE.numeric_std.ALL;

ENTITY head_gen IS
	PORT (	clk : IN std_logic := '0';
		res : IN std_logic := '0';
		set_head : IN std_logic := '0';
		head_in : IN std_logic_vector(31 DOWNTO 0) := (others=>'0');
		output_head : IN std_logic := '0';
		head_data : OUT std_logic_vector(7 DOWNTO 0);
		hg_done : OUT std_logic);
END head_gen;

ARCHITECTURE struct OF head_gen IS
    COMPONENT hec_gen
	PORT (data, clk, res, enab : IN std_logic;
	      hec : OUT std_logic_vector(7 DOWNTO 0));
    END COMPONENT;

    -- weitere Deklarationen
    signal head_intern : std_logic_vector (31 downto 0) := (others => '0');
    signal hec_res : std_logic := '0';
    signal hec_enable : std_logic := '0';
    signal hg_cnt_value : std_logic_vector (5 downto 0) := (others => '0');
    signal hec_gen_reset : std_logic := '0';
    signal hec_data_in : std_logic := '0';
    signal hec_value : std_logic_vector (7 downto 0) := (others => '0');
    signal out_cnt_value : std_logic_vector (2 downto 0) := (others => '0');
    
BEGIN 
    -- Prozesse, Instanziierungen, nebenläufige Signalzuweisungen
    
    
    -- h_reg register for input value
    h_reg : for i in 0 to 31 generate
        reg : entity work.my_dff_re(behav)
            port map(d => head_in(i), clk => clk, en => set_head, res => res, q => head_intern(i), qb => open);
    end generate h_reg;
    
    
    -- hg_cnt counter
    hg_cnt : process (clk)
        variable count : std_logic_vector (5 downto 0) := (others => '0');
        variable set_head_done : boolean := false;
    begin
        if rising_edge(clk) then
            if set_head = '1' then
                set_head_done := true;
            end if;
            
            if res = '1' then
                count := (others => '0');
                set_head_done := false;
            end if;
            
            -- main operations of counter
            if set_head_done = true then
            
                -- advance count
                count := std_logic_vector(unsigned(count) + 1);
                         
            end if;
           
            if unsigned(count) = 34 then
                hg_done <= '1';
                count := (others => '0');
                set_head_done := false;
            else
                hg_done <= '0';
            end if;
            
            -- set hec_res
            if unsigned(count) = 1 then
                hec_res <= '1';
            else 
                hec_res <= '0';
            end if;
            
            -- set hec_enable
            if unsigned(count) > 1 AND unsigned(count) < 34 then
                hec_enable <= '1';
            else
                hec_enable <= '0';
            end if;
            
            -- set hg_cnt_val muliplexer
            if unsigned(count) >= 2 AND unsigned(count) < 34 then
                hg_cnt_value <= std_logic_vector(unsigned(count) - 2);
            else 
                hg_cnt_value <= (others => '0');
            end if;
        
        
        end if;
    end process;
    
    
    -- Or gutter
    hec_gen_reset <= hec_res OR res;
    
    
    -- Multiplexer head_intern
    mul_int : process (head_intern, hg_cnt_value)
        variable addr_nat : natural range 0 to 2**6 - 1 := 0;
    begin
        addr_nat := 31 - to_integer(unsigned(hg_cnt_value));
        hec_data_in <= head_intern(addr_nat);
    end process;
    
    
    -- hec_gen
    hec : hec_gen
        port map (clk => clk, res => hec_gen_reset, enab => hec_enable, data => hec_data_in, hec => hec_value); 
    
    
    -- out_cnt
    out_cnt : process (clk)
        variable count : std_logic_vector (2 downto 0) := (others => '0');
        variable output_head_done : boolean := false;
    begin
        if rising_edge(clk) then
    
            if output_head = '1' then
                output_head_done := true;
            end if;
            
            if res = '1' or unsigned(count) = 5 then 
                count := (others => '0');
                output_head_done := false;
            end if;
    
            if output_head_done = true then
            
                -- advance and reset count
                count := std_logic_vector(unsigned(count) + 1);
             
            end if;
            
            -- output cnt value
            out_cnt_value <= count;
        
        end if;
    
    end process;
    
    
    -- out multiplexer
    mul_out : process (head_intern, hec_value, out_cnt_value)
        variable addr_nat : natural range 0 to 2**3 - 1 := 0;
    begin
        addr_nat := to_integer(unsigned(out_cnt_value));
        case addr_nat is
        
            when 1 =>
                head_data <= head_intern(31 downto 24);
            when 2 =>
                head_data <= head_intern(23 downto 16);
            when 3 =>
                head_data <= head_intern(15 downto 8);
            when 4 =>
                head_data <= head_intern(7 downto 0);
            when 5 =>
                head_data <= hec_value;
            when others =>
                head_data <= (others => '0');
                report "Data not valid here";
        end case;
        
    end process;

    
END struct;
