--Simulacion de maquina de estados: Test bench
LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity Parte_E_test_bench is
end Parte_E_test_bench;

architecture Maq_Est of Parte_E_test_bench is
component Parte_E
port(
        reset : IN STD_LOGIC;
        clock : IN STD_LOGIC;
        X : IN STD_LOGIC;
        Z3 : OUT STD_LOGIC;
        Z2 : OUT STD_LOGIC;
        Z1 : OUT STD_LOGIC;
        Z0 : OUT STD_LOGIC
);
end component;

--inputs
signal reset: std_LOGIC:='0';
signal clock: std_LOGIC:='0';
signal X: STD_LOGIC:='0';
--outputs
signal Z3:STD_LOGIC;
signal Z2:STD_LOGIC;
signal Z1:STD_LOGIC;
signal Z0:STD_LOGIC;

Begin
--Instantiate the unit under test (uut)
uut:Parte_E port map(
reset=>reset,
clock=>clock,
X=>X,
Z3=>Z3,
Z2=>Z2,
Z1=>Z1,
Z0=>Z0
);

stim_proc:process --Stimulus process
begin
clock<='0';reset<='0';x<='0';wait for 10ns;
clock<='1';reset<='0';x<='0';wait for 10ns;
clock<='0';reset<='0';x<='0';wait for 10ns;
clock<='1';reset<='0';x<='0';wait for 10ns;
clock<='0';reset<='0';x<='0';wait for 10ns;
clock<='1';reset<='0';x<='0';wait for 10ns;
clock<='0';reset<='0';x<='0';wait for 10ns;
clock<='1';reset<='0';x<='0';wait for 10ns;
clock<='0';reset<='0';x<='0';wait for 10ns;
clock<='1';reset<='0';x<='0';wait for 10ns;
clock<='0';reset<='0';x<='1';wait for 10ns;
clock<='1';reset<='0';x<='1';wait for 10ns;
clock<='0';reset<='0';x<='1';wait for 10ns;
clock<='1';reset<='0';x<='1';wait for 10ns;
clock<='0';reset<='0';x<='1';wait for 10ns;
clock<='1';reset<='0';x<='1';wait for 10ns;
clock<='0';reset<='0';x<='1';wait for 10ns;
clock<='1';reset<='0';x<='1';wait for 10ns;
clock<='0';reset<='0';x<='1';wait for 10ns;
clock<='1';reset<='0';x<='1';wait for 10ns;
wait;
end process;
end;