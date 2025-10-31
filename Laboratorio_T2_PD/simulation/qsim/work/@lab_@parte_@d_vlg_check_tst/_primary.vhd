library verilog;
use verilog.vl_types.all;
entity Lab_Parte_D_vlg_check_tst is
    port(
        Z_CA2           : in     vl_logic_vector(3 downto 0);
        Z_MOD           : in     vl_logic_vector(3 downto 0);
        sampler_rx      : in     vl_logic
    );
end Lab_Parte_D_vlg_check_tst;
