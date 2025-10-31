--Laboratorio FPGA parte D:
Library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity Lab_Parte_D is
port(
A_CA2,B_CA2: in signed(1 downto 0);
A_MOD,B_MOD: in unsigned(1 downto 0);
Z_CA2: out signed(3 downto 0);
Z_MOD: out unsigned(3 downto 0)
);
end Lab_Parte_D;

Architecture MUL of Lab_Parte_D is

begin
Z_CA2<=A_CA2*B_CA2;
Z_MOD<=A_MOD*B_MOD;
end MUL;
