-- PARTE A: Implementación de un circuito combinacional en FPGA.
library ieee;
use ieee.std_logic_1164.all;
entity sumador_completo_2 is
port
(A,B,Cin:in std_logic;
COUT,S:out std_logic );
end sumador_completo_2;
architecture SUMA of sumador_completo_2 is
signal SIG1,SIG2,SIG3,SIG4:std_logic;
begin
SIG1<=B xor Cin;
SIG2<=B and Cin;
SIG3<=B and A;
SIG4<=A and Cin;
S<=A xor SIG1;
COUT<=SIG2 or SIG3 or SIG4;
end SUMA;