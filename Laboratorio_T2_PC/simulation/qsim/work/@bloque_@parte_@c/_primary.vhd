library verilog;
use verilog.vl_types.all;
entity Bloque_Parte_C is
    port(
        M0              : out    vl_logic;
        CLK             : in     vl_logic;
        B0              : in     vl_logic;
        A0              : in     vl_logic;
        M1              : out    vl_logic;
        A1              : in     vl_logic;
        B1              : in     vl_logic;
        M2              : out    vl_logic;
        M3              : out    vl_logic
    );
end Bloque_Parte_C;
