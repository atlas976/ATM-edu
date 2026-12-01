
-- D-FlipFlop

ENTITY dff IS
	PORT (d, clk : IN std_logic;
	      q      : OUT std_logic);
END dff;

ARCHITECTURE behav OF dff IS
BEGIN
	PROCESS(clk)
	BEGIN
		IF (clk'EVENT AND clk='1') THEN
			q <= d;
		END IF ;
	END PROCESS ;
END behav ;

