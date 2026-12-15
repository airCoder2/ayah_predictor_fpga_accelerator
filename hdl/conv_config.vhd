----------------------------------------------------------------------------------
-- Convolutional Config Unit
--
-- Gregory Ling, 2024
-- Referencing https://github.com/ZipCPU/wb2axip/blob/master/rtl/easyaxil.v
----------------------------------------------------------------------------------

library work;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;
use IEEE.math_real.all;

entity conv_config is
    generic(
        C_AXI_ADDR_WIDTH : integer := 9; -- 2^(C_AXI_ADDR_WIDTH-2) registers
        C_AXI_DATA_WIDTH : integer := 32; -- Fixed by AXI-lite spec
        DIM_WIDTH : integer := 12;
        INPUT_ADDR_WIDTH : integer := 17;
        FILTER_ADDR_WIDTH : integer := 10;
        OUTPUT_ADDR_WIDTH : integer := 17;
        MAC_OUTPUT_DATA_WIDTH : integer := 32;
        MAC_DATA_WIDTH : integer := 8
    );
    port(
        S_AXI_LITE_ACLK : in std_logic;
        S_AXI_LITE_ARESETN : in std_logic;
        S_AXI_LITE_AWVALID : in std_logic;
        S_AXI_LITE_AWREADY : out std_logic;
        S_AXI_LITE_AWADDR : in std_logic_vector(C_AXI_ADDR_WIDTH-1 downto 0);
        S_AXI_LITE_AWPROT : in std_logic_vector(2 downto 0);
        S_AXI_LITE_WVALID : in std_logic;
        S_AXI_LITE_WREADY : out std_logic;
        S_AXI_LITE_WDATA : in std_logic_vector(C_AXI_DATA_WIDTH-1 downto 0);
        S_AXI_LITE_WSTRB : in std_logic_vector((C_AXI_DATA_WIDTH/8)-1 downto 0);
        S_AXI_LITE_BVALID : out std_logic;
        S_AXI_LITE_BREADY : in std_logic;
        S_AXI_LITE_BRESP : out std_logic_vector(1 downto 0);
        S_AXI_LITE_ARVALID : in std_logic;
        S_AXI_LITE_ARREADY : out std_logic;
        S_AXI_LITE_ARADDR : in std_logic_vector(C_AXI_ADDR_WIDTH-1 downto 0);
        S_AXI_LITE_ARPROT : in std_logic_vector(2 downto 0);
        S_AXI_LITE_RVALID : out std_logic;
        S_AXI_LITE_RREADY : in std_logic;
        S_AXI_LITE_RDATA : out std_logic_vector(C_AXI_DATA_WIDTH-1 downto 0);
        S_AXI_LITE_RRESP : out std_logic_vector(1 downto 0);
        
        -- Configuration signals
        swap_activations : out std_logic;
        swap_filters : out std_logic;
        accelerator_controls_activation_bram : out std_logic;

        max_pooling : out std_logic;
        relu : out std_logic;
        filter_w : out std_logic_vector(DIM_WIDTH-1 downto 0);
        filter_h : out std_logic_vector(DIM_WIDTH-1 downto 0);
        filter_c : out std_logic_vector(DIM_WIDTH-1 downto 0);
        output_w : out std_logic_vector(DIM_WIDTH-1 downto 0);
        output_h : out std_logic_vector(DIM_WIDTH-1 downto 0);
        input_end_diff_fw : out std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
        input_end_diff_fh : out std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
        input_end_diff_fc : out std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
        input_end_diff_ow : out std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
        output_elements_per_channel : out std_logic_vector(OUTPUT_ADDR_WIDTH-1 downto 0);
        output_initial_offset : out std_logic_vector(OUTPUT_ADDR_WIDTH-1 downto 0);
        mac00_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac01_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac02_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac03_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac04_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac05_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac06_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac07_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac08_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac09_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac10_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac11_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac12_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac13_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac14_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac15_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac16_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac17_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac18_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac19_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac20_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac21_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac22_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac23_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac24_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac25_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac26_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac27_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac28_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac29_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac30_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac31_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac32_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac33_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac34_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac35_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac36_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac37_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac38_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac39_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac40_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac41_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac42_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac43_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac44_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac45_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac46_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac47_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac48_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac49_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac50_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac51_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac52_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac53_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac54_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac55_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac56_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac57_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac58_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac59_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac60_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac61_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac62_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac63_bias : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        q_scale : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        q_zero : out std_logic_vector(MAC_DATA_WIDTH-1 downto 0);
        
        conv_complete : in std_logic;
        conv_idle : out std_logic
    );
end conv_config;

architecture Behavioral of conv_config is

    -- The least significant bit in the address we care about as we are using 32-bit registers
    -- ME: this should come out as 2
    constant ADDRLSB : integer := integer(ceil(log2(real(C_AXI_DATA_WIDTH/8))));

    signal axil_write_ready : std_logic;
    signal axil_write_response_valid : std_logic;
    signal axil_read_ready : std_logic;
    signal axil_read_valid : std_logic;
    signal axil_read_data : std_logic_vector(C_AXI_DATA_WIDTH-1 downto 0);
    signal axil_read_reg_index : std_logic_vector(C_AXI_ADDR_WIDTH-ADDRLSB-1 downto 0);
    signal axil_write_reg_index : std_logic_vector(C_AXI_ADDR_WIDTH-ADDRLSB-1 downto 0);

    -- Custom Peripheral Signals

    signal s_conv_idle : std_logic;
    signal s_relu : std_logic;
    signal s_max_pooling : std_logic;
    signal s_swap_activations : std_logic;
    signal s_swap_filters : std_logic;
    signal s_filter_w : std_logic_vector(DIM_WIDTH-1 downto 0);
    signal s_filter_h : std_logic_vector(DIM_WIDTH-1 downto 0);
    signal s_filter_c : std_logic_vector(DIM_WIDTH-1 downto 0);
    signal s_output_w : std_logic_vector(DIM_WIDTH-1 downto 0);
    signal s_output_h : std_logic_vector(DIM_WIDTH-1 downto 0);
    signal s_input_end_diff_fw : std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
    signal s_input_end_diff_fh : std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
    signal s_input_end_diff_fc : std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
    signal s_input_end_diff_ow : std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
    signal s_output_elements_per_channel : std_logic_vector(OUTPUT_ADDR_WIDTH-1 downto 0);
    signal s_output_initial_offset : std_logic_vector(OUTPUT_ADDR_WIDTH-1 downto 0);
    signal s_mac00_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac01_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac02_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac03_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac04_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac05_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac06_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac07_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac08_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac09_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac10_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac11_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac12_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac13_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac14_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac15_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac16_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac17_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac18_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac19_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac20_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac21_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac22_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac23_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac24_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac25_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac26_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac27_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac28_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac29_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac30_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac31_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac32_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac33_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac34_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac35_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac36_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac37_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac38_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac39_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac40_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac41_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac42_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac43_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac44_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac45_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac46_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac47_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac48_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac49_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac50_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac51_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac52_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac53_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac54_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac55_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac56_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac57_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac58_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac59_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac60_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac61_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac62_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac63_bias : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_q_scale : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_q_zero : std_logic_vector(MAC_DATA_WIDTH-1 downto 0);

    -- MY SIGNAL
    signal s_start_timer : std_logic;

    signal debug_timer : unsigned(63 downto 0);
    signal debug_layer_done : std_logic;

    attribute mark_debug : string;
    attribute mark_debug of debug_timer : signal is "true";
    attribute mark_debug of debug_layer_done : signal is "true";

begin
    -- TIMER. SO I can read how long has passed since an even in ILA
    process(S_AXI_LITE_ACLK) is
    begin
        if rising_edge(S_AXI_LITE_ACLK) then
            if (S_AXI_LITE_ARESETN = '0') then
                debug_timer <= (others => '0');
            else
                -- advance timer each clock cycle after s_start_timer has been set
                if (s_start_timer = '1') then
                    debug_timer <= debug_timer + 1;
                end if;
            end if;
        end if;
    end process;

    -- Write signaling
    process(S_AXI_LITE_ACLK) is
    begin
        if rising_edge(S_AXI_LITE_ACLK) then
            if (S_AXI_LITE_ARESETN = '0') then
                axil_write_ready <= '0';
                axil_write_response_valid <= '0';
            else
                axil_write_ready <= not axil_write_ready
                    and (S_AXI_LITE_AWVALID and S_AXI_LITE_WVALID)
                    and (not axil_write_response_valid or S_AXI_LITE_BREADY);
                axil_write_response_valid <= axil_write_ready or (not S_AXI_LITE_BREADY and axil_write_response_valid);
            end if;
        end if;
    end process;

    S_AXI_LITE_AWREADY <= axil_write_ready;
    S_AXI_LITE_WREADY <= axil_write_ready;
    S_AXI_LITE_BVALID <= axil_write_response_valid;
    S_AXI_LITE_BRESP <= "00";
    axil_write_reg_index <= S_AXI_LITE_AWADDR(C_AXI_ADDR_WIDTH-1 downto ADDRLSB);

    -- Read signaling

    S_AXI_LITE_ARREADY <= not axil_read_valid;
    axil_read_ready <= S_AXI_LITE_ARVALID and not axil_read_valid;
    process(S_AXI_LITE_ACLK) is
    begin
        if rising_edge(S_AXI_LITE_ACLK) then
            if (S_AXI_LITE_ARESETN = '0') then
                axil_read_valid <= '0';
            else
                axil_read_valid <= axil_read_ready or (not S_AXI_LITE_RREADY and axil_read_valid);
            end if;
        end if;
    end process;
    S_AXI_LITE_RVALID <= axil_read_valid;
    S_AXI_LITE_RDATA <= axil_read_data;
    S_AXI_LITE_RRESP <= "00";
    -- ME: THis should come out as 8 donwnto 2
    axil_read_reg_index <= S_AXI_LITE_ARADDR(C_AXI_ADDR_WIDTH-1 downto ADDRLSB);

    -- Register Write

    process(S_AXI_LITE_ACLK) is
    begin
        if rising_edge(S_AXI_LITE_ACLK) then
            if (S_AXI_LITE_ARESETN = '0') then
                s_conv_idle <= '1';
                s_max_pooling <= '0';
                s_swap_activations <= '0';
                s_swap_filters <= '0';
                s_filter_w <= (others => '0');
                s_filter_h <= (others => '0');
                s_filter_c <= (others => '0');
                s_output_w <= (others => '0');
                s_output_h <= (others => '0');
                s_input_end_diff_fw <= (others => '0');
                s_input_end_diff_fh <= (others => '0');
                s_input_end_diff_fc <= (others => '0');
                s_input_end_diff_ow <= (others => '0');
                s_output_elements_per_channel <= (others => '0');
                s_output_initial_offset <= (others => '0');
                s_mac00_bias <= (others => '0');
                s_mac01_bias <= (others => '0');
                s_mac02_bias <= (others => '0');
                s_mac03_bias <= (others => '0');
                s_mac04_bias <= (others => '0');
                s_mac05_bias <= (others => '0');
                s_mac06_bias <= (others => '0');
                s_mac07_bias <= (others => '0');
                s_mac08_bias <= (others => '0');
                s_mac09_bias <= (others => '0');
                s_mac10_bias <= (others => '0');
                s_mac11_bias <= (others => '0');
                s_mac12_bias <= (others => '0');
                s_mac13_bias <= (others => '0');
                s_mac14_bias <= (others => '0');
                s_mac15_bias <= (others => '0');
                s_mac16_bias <= (others => '0');
                s_mac17_bias <= (others => '0');
                s_mac18_bias <= (others => '0');
                s_mac19_bias <= (others => '0');
                s_mac20_bias <= (others => '0');
                s_mac21_bias <= (others => '0');
                s_mac22_bias <= (others => '0');
                s_mac23_bias <= (others => '0');
                s_mac24_bias <= (others => '0');
                s_mac25_bias <= (others => '0');
                s_mac26_bias <= (others => '0');
                s_mac27_bias <= (others => '0');
                s_mac28_bias <= (others => '0');
                s_mac29_bias <= (others => '0');
                s_mac30_bias <= (others => '0');
                s_mac31_bias <= (others => '0');
                s_mac32_bias <= (others => '0');
                s_mac33_bias <= (others => '0');
                s_mac34_bias <= (others => '0');
                s_mac35_bias <= (others => '0');
                s_mac36_bias <= (others => '0');
                s_mac37_bias <= (others => '0');
                s_mac38_bias <= (others => '0');
                s_mac39_bias <= (others => '0');
                s_mac40_bias <= (others => '0');
                s_mac41_bias <= (others => '0');
                s_mac42_bias <= (others => '0');
                s_mac43_bias <= (others => '0');
                s_mac44_bias <= (others => '0');
                s_mac45_bias <= (others => '0');
                s_mac46_bias <= (others => '0');
                s_mac47_bias <= (others => '0');
                s_mac48_bias <= (others => '0');
                s_mac49_bias <= (others => '0');
                s_mac50_bias <= (others => '0');
                s_mac51_bias <= (others => '0');
                s_mac52_bias <= (others => '0');
                s_mac53_bias <= (others => '0');
                s_mac54_bias <= (others => '0');
                s_mac55_bias <= (others => '0');
                s_mac56_bias <= (others => '0');
                s_mac57_bias <= (others => '0');
                s_mac58_bias <= (others => '0');
                s_mac59_bias <= (others => '0');
                s_mac60_bias <= (others => '0');
                s_mac61_bias <= (others => '0');
                s_mac62_bias <= (others => '0');
                s_mac63_bias <= (others => '0');
                s_q_scale <= (others => '0');
                s_q_zero <= (others => '0');

                s_start_timer <= '0';
                debug_layer_done <= '0';

            elsif (axil_write_ready = '1') then
                case axil_write_reg_index is

                    -- ME: Ahh okay, so the way this works is we have to write to this register before
                    -- writing to a single data line. depending on what we have on our data line, we get
                    -- different values to our accelerator

                    -- EDIT REGISTER WRITE BEHAVIOR HERE
                    -- so when register is 0, which is by default, set to conv idle to  WDATA(0).
                    -- well it seems like I have to keep WDATA(0) not asserted the whole time
                    when "0000000" =>
                        s_conv_idle <= S_AXI_LITE_WDATA(0);
                    when "0000001" =>
                        s_relu <= S_AXI_LITE_WDATA(3);
                        s_max_pooling <= S_AXI_LITE_WDATA(2);
                        s_swap_activations <= S_AXI_LITE_WDATA(1);
                        s_swap_filters <= S_AXI_LITE_WDATA(0);

                        -- When this is set, I start a free running timer. Starts out as 0
                        s_start_timer <= S_AXI_LITE_WDATA(4);
                        debug_layer_done <= S_AXI_LITE_WDATA(5);
                    -- when "0000010" =>
                    when "0000011" =>
                        s_filter_w <= S_AXI_LITE_WDATA(DIM_WIDTH-1 downto 0);
                    when "0000100" =>
                        s_filter_h <= S_AXI_LITE_WDATA(DIM_WIDTH-1 downto 0);
                    when "0000101" =>
                        s_filter_c <= S_AXI_LITE_WDATA(DIM_WIDTH-1 downto 0);
                    when "0000110" =>
                        s_output_w <= S_AXI_LITE_WDATA(DIM_WIDTH-1 downto 0);
                    when "0000111" =>
                        s_output_h <= S_AXI_LITE_WDATA(DIM_WIDTH-1 downto 0);
                    when "0001000" =>
                        s_input_end_diff_fw <= S_AXI_LITE_WDATA(INPUT_ADDR_WIDTH-1 downto 0);
                    when "0001001" =>
                        s_input_end_diff_fh <= S_AXI_LITE_WDATA(INPUT_ADDR_WIDTH-1 downto 0);
                    when "0001010" =>
                        s_input_end_diff_fc <= S_AXI_LITE_WDATA(INPUT_ADDR_WIDTH-1 downto 0);
                    when "0001011" =>
                        s_input_end_diff_ow <= S_AXI_LITE_WDATA(INPUT_ADDR_WIDTH-1 downto 0);
                    when "0001100" =>
                        s_output_elements_per_channel <= S_AXI_LITE_WDATA(OUTPUT_ADDR_WIDTH-1 downto 0);
                    when "0001101" =>
                        s_output_initial_offset <= S_AXI_LITE_WDATA(OUTPUT_ADDR_WIDTH-1 downto 0);
                    when "0001110" =>
                        s_mac00_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0001111" =>
                        s_mac01_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0010000" =>
                        s_mac02_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0010001" =>
                        s_mac03_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0010010" =>
                        s_mac04_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0010011" =>
                        s_mac05_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0010100" =>
                        s_mac06_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0010101" =>
                        s_mac07_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0010110" =>
                        s_mac08_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0010111" =>
                        s_mac09_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0011000" =>
                        s_mac10_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0011001" =>
                        s_mac11_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0011010" =>
                        s_mac12_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0011011" =>
                        s_mac13_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0011100" =>
                        s_mac14_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0011101" =>
                        s_mac15_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0011110" =>
                        s_mac16_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0011111" =>
                        s_mac17_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0100000" =>
                        s_mac18_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0100001" =>
                        s_mac19_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0100010" =>
                        s_mac20_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0100011" =>
                        s_mac21_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0100100" =>
                        s_mac22_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0100101" =>
                        s_mac23_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0100110" =>
                        s_mac24_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0100111" =>
                        s_mac25_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0101000" =>
                        s_mac26_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0101001" =>
                        s_mac27_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0101010" =>
                        s_mac28_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0101011" =>
                        s_mac29_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0101100" =>
                        s_mac30_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0101101" =>
                        s_mac31_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0101110" =>
                        s_mac32_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0101111" =>
                        s_mac33_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0110000" =>
                        s_mac34_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0110001" =>
                        s_mac35_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0110010" =>
                        s_mac36_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0110011" =>
                        s_mac37_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0110100" =>
                        s_mac38_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0110101" =>
                        s_mac39_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0110110" =>
                        s_mac40_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0110111" =>
                        s_mac41_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0111000" =>
                        s_mac42_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0111001" =>
                        s_mac43_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0111010" =>
                        s_mac44_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0111011" =>
                        s_mac45_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0111100" =>
                        s_mac46_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0111101" =>
                        s_mac47_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0111110" =>
                        s_mac48_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "0111111" =>
                        s_mac49_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1000000" =>
                        s_mac50_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1000001" =>
                        s_mac51_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1000010" =>
                        s_mac52_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1000011" =>
                        s_mac53_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1000100" =>
                        s_mac54_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1000101" =>
                        s_mac55_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1000110" =>
                        s_mac56_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1000111" =>
                        s_mac57_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1001000" =>
                        s_mac58_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1001001" =>
                        s_mac59_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1001010" =>
                        s_mac60_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1001011" =>
                        s_mac61_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1001100" =>
                        s_mac62_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1001101" =>
                        s_mac63_bias <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1001110" =>
                        s_q_scale <= S_AXI_LITE_WDATA(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
                    when "1001111" =>
                        s_q_zero <= S_AXI_LITE_WDATA(MAC_DATA_WIDTH-1 downto 0);
                    when others =>
                
                end case;
            elsif (conv_complete = '1' and s_conv_idle = '0') then
                s_conv_idle <= '1';
            end if;
        end if;
    end process;

    -- Register Read

    process(S_AXI_LITE_ACLK) is
    begin
        if rising_edge(S_AXI_LITE_ACLK) then
            axil_read_data <= (others => '0');
            if (axil_read_ready = '1') then
                case axil_read_reg_index is

                    -- EDIT REGISTER READ BEHAVIOR HERE
                    when "0000000" =>
                        axil_read_data(0) <= s_conv_idle;
                    when "0000001" =>
                        axil_read_data(3) <= s_relu;
                        axil_read_data(2) <= s_max_pooling;
                        axil_read_data(1) <= s_swap_activations;
                        axil_read_data(0) <= s_swap_filters;

                        -- MINE
                        axil_read_data(4) <= s_start_timer;
                        axil_read_data(5) <= debug_layer_done;
                    -- when "0000010" =>
                    when "0000011" =>
                        axil_read_data(DIM_WIDTH-1 downto 0) <= s_filter_w;
                    when "0000100" =>
                        axil_read_data(DIM_WIDTH-1 downto 0) <= s_filter_h;
                    when "0000101" =>
                        axil_read_data(DIM_WIDTH-1 downto 0) <= s_filter_c;
                    when "0000110" =>
                        axil_read_data(DIM_WIDTH-1 downto 0) <= s_output_w;
                    when "0000111" =>
                        axil_read_data(DIM_WIDTH-1 downto 0) <= s_output_h;
                    when "0001000" =>
                        axil_read_data(INPUT_ADDR_WIDTH-1 downto 0) <= s_input_end_diff_fw;
                    when "0001001" =>
                        axil_read_data(INPUT_ADDR_WIDTH-1 downto 0) <= s_input_end_diff_fh;
                    when "0001010" =>
                        axil_read_data(INPUT_ADDR_WIDTH-1 downto 0) <= s_input_end_diff_fc;
                    when "0001011" =>
                        axil_read_data(INPUT_ADDR_WIDTH-1 downto 0) <= s_input_end_diff_ow;
                    when "0001100" =>
                        axil_read_data(OUTPUT_ADDR_WIDTH-1 downto 0) <= s_output_elements_per_channel;
                    when "0001101" =>
                        axil_read_data(OUTPUT_ADDR_WIDTH-1 downto 0) <= s_output_initial_offset;
                    when "0001110" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac00_bias;
                    when "0001111" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac01_bias;
                    when "0010000" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac02_bias;
                    when "0010001" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac03_bias;
                    when "0010010" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac04_bias;
                    when "0010011" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac05_bias;
                    when "0010100" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac06_bias;
                    when "0010101" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac07_bias;
                    when "0010110" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac08_bias;
                    when "0010111" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac09_bias;
                    when "0011000" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac10_bias;
                    when "0011001" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac11_bias;
                    when "0011010" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac12_bias;
                    when "0011011" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac13_bias;
                    when "0011100" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac14_bias;
                    when "0011101" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac15_bias;
                    when "0011110" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac16_bias;
                    when "0011111" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac17_bias;
                    when "0100000" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac18_bias;
                    when "0100001" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac19_bias;
                    when "0100010" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac20_bias;
                    when "0100011" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac21_bias;
                    when "0100100" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac22_bias;
                    when "0100101" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac23_bias;
                    when "0100110" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac24_bias;
                    when "0100111" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac25_bias;
                    when "0101000" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac26_bias;
                    when "0101001" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac27_bias;
                    when "0101010" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac28_bias;
                    when "0101011" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac29_bias;
                    when "0101100" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac30_bias;
                    when "0101101" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac31_bias;
                    when "0101110" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac32_bias;
                    when "0101111" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac33_bias;
                    when "0110000" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac34_bias;
                    when "0110001" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac35_bias;
                    when "0110010" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac36_bias;
                    when "0110011" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac37_bias;
                    when "0110100" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac38_bias;
                    when "0110101" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac39_bias;
                    when "0110110" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac40_bias;
                    when "0110111" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac41_bias;
                    when "0111000" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac42_bias;
                    when "0111001" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac43_bias;
                    when "0111010" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac44_bias;
                    when "0111011" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac45_bias;
                    when "0111100" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac46_bias;
                    when "0111101" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac47_bias;
                    when "0111110" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac48_bias;
                    when "0111111" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac49_bias;
                    when "1000000" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac50_bias;
                    when "1000001" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac51_bias;
                    when "1000010" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac52_bias;
                    when "1000011" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac53_bias;
                    when "1000100" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac54_bias;
                    when "1000101" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac55_bias;
                    when "1000110" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac56_bias;
                    when "1000111" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac57_bias;
                    when "1001000" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac58_bias;
                    when "1001001" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac59_bias;
                    when "1001010" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac60_bias;
                    when "1001011" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac61_bias;
                    when "1001100" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac62_bias;
                    when "1001101" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_mac63_bias;
                    when "1001110" =>
                        axil_read_data(MAC_OUTPUT_DATA_WIDTH-1 downto 0) <= s_q_scale;
                    when "1001111" =>
                        axil_read_data(MAC_DATA_WIDTH-1 downto 0) <= s_q_zero;
                    when others =>

                end case;
            else
                axil_read_data <= (others => '0');
            end if;
        end if;
    end process;

    -- Custom Peripheral Logic

    relu <= s_relu;
    max_pooling <= s_max_pooling;
    --  if we are not idle, let accelerator control acivaiton BRAM.
    -- while we are idle, DMA has acces to it.
    accelerator_controls_activation_bram <= not s_conv_idle;
    swap_activations <= s_swap_activations;
    swap_filters <= s_swap_filters;
    filter_w <= s_filter_w;
    filter_h <= s_filter_h;
    filter_c <= s_filter_c;
    output_w <= s_output_w;
    output_h <= s_output_h;
    input_end_diff_fw <= s_input_end_diff_fw;
    input_end_diff_fh <= s_input_end_diff_fh;
    input_end_diff_fc <= s_input_end_diff_fc;
    input_end_diff_ow <= s_input_end_diff_ow;
    output_elements_per_channel <= s_output_elements_per_channel;
    output_initial_offset <= s_output_initial_offset;
    mac00_bias <= s_mac00_bias;
    mac01_bias <= s_mac01_bias;
    mac02_bias <= s_mac02_bias;
    mac03_bias <= s_mac03_bias;
    mac04_bias <= s_mac04_bias;
    mac05_bias <= s_mac05_bias;
    mac06_bias <= s_mac06_bias;
    mac07_bias <= s_mac07_bias;
    mac08_bias <= s_mac08_bias;
    mac09_bias <= s_mac09_bias;
    mac10_bias <= s_mac10_bias;
    mac11_bias <= s_mac11_bias;
    mac12_bias <= s_mac12_bias;
    mac13_bias <= s_mac13_bias;
    mac14_bias <= s_mac14_bias;
    mac15_bias <= s_mac15_bias;
    mac16_bias <= s_mac16_bias;
    mac17_bias <= s_mac17_bias;
    mac18_bias <= s_mac18_bias;
    mac19_bias <= s_mac19_bias;
    mac20_bias <= s_mac20_bias;
    mac21_bias <= s_mac21_bias;
    mac22_bias <= s_mac22_bias;
    mac23_bias <= s_mac23_bias;
    mac24_bias <= s_mac24_bias;
    mac25_bias <= s_mac25_bias;
    mac26_bias <= s_mac26_bias;
    mac27_bias <= s_mac27_bias;
    mac28_bias <= s_mac28_bias;
    mac29_bias <= s_mac29_bias;
    mac30_bias <= s_mac30_bias;
    mac31_bias <= s_mac31_bias;
    mac32_bias <= s_mac32_bias;
    mac33_bias <= s_mac33_bias;
    mac34_bias <= s_mac34_bias;
    mac35_bias <= s_mac35_bias;
    mac36_bias <= s_mac36_bias;
    mac37_bias <= s_mac37_bias;
    mac38_bias <= s_mac38_bias;
    mac39_bias <= s_mac39_bias;
    mac40_bias <= s_mac40_bias;
    mac41_bias <= s_mac41_bias;
    mac42_bias <= s_mac42_bias;
    mac43_bias <= s_mac43_bias;
    mac44_bias <= s_mac44_bias;
    mac45_bias <= s_mac45_bias;
    mac46_bias <= s_mac46_bias;
    mac47_bias <= s_mac47_bias;
    mac48_bias <= s_mac48_bias;
    mac49_bias <= s_mac49_bias;
    mac50_bias <= s_mac50_bias;
    mac51_bias <= s_mac51_bias;
    mac52_bias <= s_mac52_bias;
    mac53_bias <= s_mac53_bias;
    mac54_bias <= s_mac54_bias;
    mac55_bias <= s_mac55_bias;
    mac56_bias <= s_mac56_bias;
    mac57_bias <= s_mac57_bias;
    mac58_bias <= s_mac58_bias;
    mac59_bias <= s_mac59_bias;
    mac60_bias <= s_mac60_bias;
    mac61_bias <= s_mac61_bias;
    mac62_bias <= s_mac62_bias;
    mac63_bias <= s_mac63_bias;
    q_scale <= s_q_scale;
    q_zero <= s_q_zero;

    conv_idle <= s_conv_idle;

end Behavioral;
