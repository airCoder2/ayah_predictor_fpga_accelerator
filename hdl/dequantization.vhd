----------------------------------------------------------------------------------
-- Dequantization Unit
--
-- Gregory Ling, 2024
----------------------------------------------------------------------------------

library work;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity dequantization is
    generic(
        C_DATA_WIDTH : integer := 32;
        C_TID_WIDTH : integer := 1;
        C_OUT_WIDTH : integer := 8
    );
    port(
        S_AXIS_TREADY : out std_logic;
        S_AXIS_TDATA  : in  std_logic_vector(C_DATA_WIDTH-1 downto 0);
        S_AXIS_TLAST  : in  std_logic;
        S_AXIS_TID    : in  std_logic_vector(C_TID_WIDTH-1 downto 0);
        S_AXIS_TVALID : in  std_logic;

        relu : in std_logic;
        skip_requantization : in std_logic;
        q_scale : in std_logic_vector(C_DATA_WIDTH-1 downto 0);
        q_zero : in std_logic_vector(C_OUT_WIDTH-1 downto 0);

        M_AXIS_TREADY : in  std_logic;
        M_AXIS_TDATA  : out std_logic_vector(C_DATA_WIDTH-1 downto 0);
        M_AXIS_TLAST  : out std_logic;
        M_AXIS_TID    : out std_logic_vector(C_TID_WIDTH-1 downto 0);
        M_AXIS_TVALID : out std_logic;

        clk : in std_logic;
        rst : in std_logic
    );
end dequantization;

architecture Behavioral of dequantization is

    signal s_reg_s_axis_tdata  : std_logic_vector(C_DATA_WIDTH-1 downto 0);
    signal s_product : signed(2*C_DATA_WIDTH-1 downto 0);
    signal s_scaled  : signed(C_DATA_WIDTH-1 downto 0);
    signal s_relued  : signed(C_DATA_WIDTH-1 downto 0);
    signal s_zeroed  : signed(C_DATA_WIDTH-1 downto 0);
    
    signal s_quantized_value : signed(C_OUT_WIDTH-1 downto 0);
    signal s_output_value    : std_logic_vector(C_DATA_WIDTH-1 downto 0);

    signal dequant_debug_S_AXIS_TREADY : std_logic;
    signal dequant_debug_S_AXIS_TDATA  : std_logic_vector(C_DATA_WIDTH-1 downto 0);
    signal dequant_debug_S_AXIS_TLAST  : std_logic;
    signal dequant_debug_S_AXIS_TID    : std_logic_vector(C_TID_WIDTH-1 downto 0);
    signal dequant_debug_S_AXIS_TVALID : std_logic;


    -- attribute mark_debug : string;
    -- attribute mark_debug of dequant_debug_S_AXIS_TREADY : signal is "true"; 
    -- attribute mark_debug of dequant_debug_S_AXIS_TDATA  : signal is "true"; 
    -- attribute mark_debug of dequant_debug_S_AXIS_TLAST  : signal is "true"; 
    -- attribute mark_debug of dequant_debug_S_AXIS_TID    : signal is "true"; 
    -- attribute mark_debug of dequant_debug_S_AXIS_TVALID : signal is "true"; 


begin
    -- debug signals
    dequant_debug_S_AXIS_TREADY <= S_AXIS_TREADY;
    dequant_debug_S_AXIS_TDATA  <= S_AXIS_TDATA;
    dequant_debug_S_AXIS_TLAST  <= S_AXIS_TLAST;
    dequant_debug_S_AXIS_TID    <= S_AXIS_TID;   
    dequant_debug_S_AXIS_TVALID <= S_AXIS_TVALID;

    -- EXP: so basically we need to export the correct M from python that allows us to do
    --      fixed point math rather than a floating point one. Testbench generator also implements it this way


    -- relu is applied first, on the raw 32 bit MAC result
    s_relued <= (others => '0') when (signed(S_AXIS_TDATA) < 0 and relu = '1') else signed(S_AXIS_TDATA);

    -- q_scale is really the M that has to be calcuated offline
    s_product <= s_relued * signed(q_scale);

    -- scale, rounding to nearest: the highest discarded bit is worth one half
    s_scaled <= s_product(2*C_DATA_WIDTH-1 downto C_DATA_WIDTH) + 1 when s_product(C_DATA_WIDTH-1) = '1' else
                s_product(2*C_DATA_WIDTH-1 downto C_DATA_WIDTH);

    -- add the zero point of the next layer
    s_zeroed <= s_scaled + signed(q_zero);

    -- saturate
    s_quantized_value <= to_signed(127, C_OUT_WIDTH)  when s_zeroed > 127 else
                     to_signed(-128, C_OUT_WIDTH) when s_zeroed < -128 else
                     s_zeroed(C_OUT_WIDTH-1 downto 0);

    -- skip_requantization passes the full relu'd value, otherwise the requantized value zero padded to 32 bits
    s_output_value <= std_logic_vector(s_relued) when skip_requantization = '1' else
                      std_logic_vector(resize(unsigned(s_quantized_value), C_DATA_WIDTH));

    dequantize_reg_stage1: entity work.axis_register_slice
        generic map(
            C_DATA_WIDTH => C_DATA_WIDTH,
            C_TID_WIDTH => C_TID_WIDTH
        )
        port map(
            S_AXIS_TREADY => S_AXIS_TREADY, 
            S_AXIS_TDATA => s_output_value,
            S_AXIS_TLAST => S_AXIS_TLAST,
            S_AXIS_TID => S_AXIS_TID,
            S_AXIS_TVALID => S_AXIS_TVALID, 

            M_AXIS_TREADY => M_AXIS_TREADY,
            M_AXIS_TDATA => M_AXIS_TDATA,
            M_AXIS_TLAST => M_AXIS_TLAST,
            M_AXIS_TID => M_AXIS_TID,
            M_AXIS_TVALID => M_AXIS_TVALID,
            
            rst => rst,
            clk => clk
        );

end Behavioral;
