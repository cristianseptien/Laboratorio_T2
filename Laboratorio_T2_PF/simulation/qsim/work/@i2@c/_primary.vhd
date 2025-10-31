library verilog;
use verilog.vl_types.all;
entity I2C is
    port(
        SCL             : in     vl_logic;
        SDA             : in     vl_logic;
        reset           : in     vl_logic;
        salida_ack      : out    vl_logic;
        z               : out    vl_logic_vector(2 downto 0);
        DIRECCION       : out    vl_logic_vector(6 downto 0);
        DATO_RD         : out    vl_logic_vector(6 downto 0)
    );
end I2C;
