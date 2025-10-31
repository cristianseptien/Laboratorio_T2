library verilog;
use verilog.vl_types.all;
entity Laboratorio_FPGA is
    port(
        A               : in     vl_logic;
        B               : in     vl_logic;
        Cin             : in     vl_logic;
        COUT            : out    vl_logic;
        S               : out    vl_logic
    );
end Laboratorio_FPGA;
