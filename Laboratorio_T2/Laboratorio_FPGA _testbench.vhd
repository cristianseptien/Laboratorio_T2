-- PARTE A: Implementación de un circuito combinacional en FPGA Test bench.
LIBRARY ieee;
USE ieee.std_logic_1164.all;
ENTITY Laboratorio_FPGA_testbench is
END Laboratorio_FPGA_testbench;

ARCHITECTURE Laboratorio_FPGA OF laboratorio_FPGA_testbench IS 
COMPONENT Laboratorio_FPGA
PORT(A,B,Cin:IN std_logic; S,COUT: OUT std_logic);
END COMPONENT;
--IMPUTS
SIGNAL A:std_logic:='0';
SIGNAL B:std_logic:='0';
SIGNAL Cin:std_logic:='0';
--OUTPUTS
SIGNAL S:std_logic;
SIGNAL COUT:std_logic;
BEGIN
--Instantiate the Unit Under Test (UUT)
uut: Laboratorio_FPGA PORT MAP(
A=>A,
B=>B,
Cin=>Cin, 
S=>S, 
COUT=>COUT
);
stim_proc: process--Stimulus process
BEGIN
--Stimulus
A<='0';B<='0';Cin<='0'; wait for 10ns; 
A<='0';B<='0';Cin<='1'; wait for 10ns; 
A<='0';B<='1';Cin<='0'; wait for 10ns; 
A<='0';B<='1';Cin<='1'; wait for 10ns; 
A<='1';B<='0';Cin<='0'; wait for 10ns; 
A<='1';B<='0';Cin<='1'; wait for 10ns; 
A<='1';B<='1';Cin<='0'; wait for 10ns; 
A<='1';B<='1';Cin<='1'; wait for 10ns;
WAIT;
END PROCESS;
END; 