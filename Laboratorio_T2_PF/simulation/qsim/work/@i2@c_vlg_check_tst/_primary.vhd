library verilog;
use verilog.vl_types.all;
entity I2C_vlg_check_tst is
    port(
        DATO_RD         : in     vl_logic_vector(6 downto 0);
        DIRECCION       : in     vl_logic_vector(6 downto 0);
        salida_ack      : in     vl_logic;
        z               : in     vl_logic_vector(2 downto 0);
        sampler_rx      : in     vl_logic
    );
end I2C_vlg_check_tst;
