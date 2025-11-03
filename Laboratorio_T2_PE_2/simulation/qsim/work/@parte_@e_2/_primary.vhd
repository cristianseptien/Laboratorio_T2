library verilog;
use verilog.vl_types.all;
entity Parte_E_2 is
    port(
        clk             : in     vl_logic;
        x               : in     vl_logic;
        reset           : in     vl_logic;
        z               : out    vl_logic_vector(3 downto 0)
    );
end Parte_E_2;
