-- Quartus II VHDL Template
-- Four-State Moore State Machine

-- A Moore machine's outputs are dependent only on the current state.
-- The output is written only when the state changes.  (State
-- transitions are synchronous.)

library ieee;
use ieee.std_logic_1164.all;

entity I2C is

	port(
	
		SCL		 : in	std_logic;
		SDA	 : in	std_logic;
		reset	 : in	std_logic;
		salida_ack: out std_logic;
		z	 : out	std_logic_vector(2 downto 0);
		DIRECCION: out std_logic_vector(6 downto 0);
		DATO_RD  : out std_logic_vector(6 downto 0)
	);

end entity;

architecture rtl of I2C is

	-- Build an enumerated type for the state machine
	type state_type is (OSC, G_dir, R_W, ACK,G_dat);

	-- Register to hold the current state
	signal state   : state_type;
	signal hab_dir : std_logic;
	signal soy     : std_logic;
	signal fin_dir : std_logic;
	signal ack_res     : std_logic;
	signal fin_dat : std_logic;
	signal hab_dat : std_logic;
	signal COUNT   : integer range 0 to 6;
	signal DIR     : std_logic_vector(6 downto 0);
	signal DIR_ESL : std_logic_vector(6 downto 0);
	signal DATO    : std_logic_vector(6 downto 0);

begin

	-- Logic to advance to the next state
	DIR_ESL<="1000001";
	process (SCL, reset)
	begin
		if reset = '1' then
			state <= OSC;
		elsif (rising_edge(SCL)) then
			case state is
				when OSC=>
				ack_res<='0';
					if SDA = '0' then
						state <= G_dir;
						Hab_dir<='1';
						COUNT<=0;
						fin_dir<='0';
						
					else
						state <= OSC;
						Hab_dir<='0';
					end if;
					
				when G_dir=>
					if fin_dir='0' then
					COUNT<=COUNT+1;
					DIR(COUNT)<=SDA;
					if COUNT=6 then
					fin_dir<='1';
					end if;		   
					else
					if DIR=DIR_ESL then
					   soy<='1';
						state <= R_W;
						COUNT<=0;
						if SDA = '0' then
						state <= ACK;
					else
						state <= R_W;
					end if;
						else
						state <= OSC;
						end if;
					end if;
					
				when R_W=>
					if SDA = '0' then
						state <= ACK;
					else
						state <= R_W;
					end if;
				when ACK =>
					ack_res<='1';
					state<=G_dat;
					hab_dat<='1';
					fin_dat<='0';
				when G_dat=>
				   ack_res<='0';
					if fin_dat = '0' then
					COUNT<=COUNT+1;
					DATO(COUNT)<=SDA;
					if COUNT=6 then
					fin_dat<='1';
					end if;
					else
					   ack_res<='1';
						state <= OSC;
						hab_dat<='0';
					end if;
				
				end case;
		end if;
	end process;

	-- Output depends solely on the current state
	process (state)
	begin
	DIRECCION<=DIR;
	DATO_RD<=DATO;
	salida_ack<=ack_res;
		case state is
			when OSC =>
				z <= "000";--indica estado OSCIOSO "000"
			when G_dir =>
				z <= "001";--indica estado Guardar dirección "001"
			when R_W =>
				z <= "010";--indica estado Leer/Escribir "010"
			when ACK =>
				z <= "011";--indica estado ACK "011"
			when G_dat =>
				z <= "100";--indica estado Guardar dato "100"
		
		end case;
	end process;

end rtl;
