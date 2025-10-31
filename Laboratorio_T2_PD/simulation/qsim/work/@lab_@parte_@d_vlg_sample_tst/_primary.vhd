library verilog;
use verilog.vl_types.all;
entity Lab_Parte_D_vlg_sample_tst is
    port(
        A_CA2           : in     vl_logic_vector(1 downto 0);
        A_MOD           : in     vl_logic_vector(1 downto 0);
        B_CA2           : in     vl_logic_vector(1 downto 0);
        B_MOD           : in     vl_logic_vector(1 downto 0);
        sampler_tx      : out    vl_logic
    );
end Lab_Parte_D_vlg_sample_tst;
