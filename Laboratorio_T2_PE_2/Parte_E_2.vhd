-- Quartus II VHDL Template
-- Four-State Moore State Machine

-- A Moore machine's outputs are dependent only on the current state.
-- The output is written only when the state changes.  (State
-- transitions are synchronous.)

library ieee;
use ieee.std_logic_1164.all;

entity Parte_E_2 is

	port(
		clk		 : in	std_logic;
		x	 : in	std_logic;
		reset	 : in	std_logic;
		z	 : out	std_logic_vector(3 downto 0)
	);

end entity;

architecture rtl of Parte_E_2 is

	-- Build an enumerated type for the state machine
	type state_type is (d1, d2, d3, d4,d5,d6,d7);

	-- Register to hold the current state
	signal state   : state_type;

begin

	-- Logic to advance to the next state
	process (clk, reset)
	begin
		if reset = '1' then
			state <= d1;
		elsif (rising_edge(clk)) then
			case state is
				when d1=>
					if x = '1' then
						state <= d5;
					else
						state <= d2;
					end if;
				when d2=>
					if x = '1' then
						state <= d3;
					else
						state <= d3;
					end if;
				when d3=>
					if x = '1' then
						state <= d7;
					else
						state <= d4;
					end if;
				when d4 =>
					if x = '1' then
						state <= d1;
					else
						state <= d1;
					end if;
				when d5=>
					if x = '1' then
						state <= d6;
					else
						state <= d6;
					end if;
				when d6=>
					if x = '1' then
						state <= d3;
					else
						state <= d3;
					end if;
				when d7=>
					if x = '1' then
						state <= d1;
					else
						state <= d1;
					end if;	
			end case;
		end if;
	end process;

	-- Output depends solely on the current state
	process (state)
	begin
		case state is
			when d1 =>
				z <= "0000";
			when d2 =>
				z <= "0110";
			when d3 =>
				z <= "1111";
			when d4 =>
				z <= "1001";
			when d5 =>
				z <= "1000";	
			when d6 =>
				z <= "1100";
			when d7 =>
				z <= "1110";
		end case;
	end process;

end rtl;
