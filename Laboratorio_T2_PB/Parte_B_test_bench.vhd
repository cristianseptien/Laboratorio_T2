--Test_bench multiplicador de dos nros binarios sin signo (Laboratorio FPGA parte B)
LIBRARY ieee;
USE ieee.std_logic_1164.all; 
LIBRARY work;

ENTITY Parte_B_test_bench IS 

END parte_B_test_bench;

ARCHITECTURE MULTIPLICADOR OF Parte_B_test_bench IS 
COMPONENT Diagrama_Bloque_Parte_B
	PORT
	(
		A1 :  IN  STD_LOGIC;
		A0 :  IN  STD_LOGIC;
		B1 :  IN  STD_LOGIC;
		B0 :  IN  STD_LOGIC;
		R0 :  OUT  STD_LOGIC;
		R1 :  OUT  STD_LOGIC;
		R2 :  OUT  STD_LOGIC;
		R3 :  OUT  STD_LOGIC
	);
END COMPONENT;

--IMPUTS
SIGNAL A1:STD_LOGIC:='0';
SIGNAL A0:STD_LOGIC:='0';
SIGNAL B1:STD_LOGIC:='0';
SIGNAL B0:STD_LOGIC:='0';

--OUTPUTS
SIGNAL R3:STD_LOGIC;
SIGNAL R2:STD_LOGIC;
SIGNAL R1:STD_LOGIC;
SIGNAL R0:STD_LOGIC;

BEGIN
--Instantiate the unit under test (uut)
uut:Diagrama_Bloque_Parte_B PORT MAP(
A1=>A1,
A0=>A0,
B1=>B1,
B0=>B0,
R3=>R3,
R2=>R2,
R1=>R1,
R0=>R0);
stim_proc: process--Stimulus process
begin
A1<='0';A0<='0';B1<='0';B0<='0'; wait for 10ns;
A1<='0';A0<='0';B1<='0';B0<='1'; wait for 10ns;
A1<='0';A0<='0';B1<='1';B0<='0'; wait for 10ns;
A1<='0';A0<='0';B1<='1';B0<='1'; wait for 10ns;
A1<='0';A0<='1';B1<='0';B0<='0'; wait for 10ns;
A1<='0';A0<='1';B1<='0';B0<='1'; wait for 10ns;
A1<='0';A0<='1';B1<='1';B0<='0'; wait for 10ns;
A1<='0';A0<='1';B1<='1';B0<='1'; wait for 10ns;
A1<='1';A0<='0';B1<='0';B0<='0'; wait for 10ns;
A1<='1';A0<='0';B1<='0';B0<='1'; wait for 10ns;
A1<='1';A0<='0';B1<='1';B0<='0'; wait for 10ns;
A1<='1';A0<='0';B1<='1';B0<='1'; wait for 10ns;
A1<='1';A0<='1';B1<='0';B0<='0'; wait for 10ns;
A1<='1';A0<='1';B1<='0';B0<='1'; wait for 10ns;
A1<='1';A0<='1';B1<='1';B0<='0'; wait for 10ns;
A1<='1';A0<='1';B1<='1';B0<='1'; wait for 10ns;
wait;
end process;
END;