library verilog;
use verilog.vl_types.all;
entity Lab_Parte_D is
    port(
        A_CA2           : in     vl_logic_vector(1 downto 0);
        B_CA2           : in     vl_logic_vector(1 downto 0);
        A_MOD           : in     vl_logic_vector(1 downto 0);
        B_MOD           : in     vl_logic_vector(1 downto 0);
        Z_CA2           : out    vl_logic_vector(3 downto 0);
        Z_MOD           : out    vl_logic_vector(3 downto 0)
    );
end Lab_Parte_D;
