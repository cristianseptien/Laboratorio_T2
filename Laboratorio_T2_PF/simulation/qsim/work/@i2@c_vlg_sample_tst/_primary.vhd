library verilog;
use verilog.vl_types.all;
entity I2C_vlg_sample_tst is
    port(
        reset           : in     vl_logic;
        SCL             : in     vl_logic;
        SDA             : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end I2C_vlg_sample_tst;
