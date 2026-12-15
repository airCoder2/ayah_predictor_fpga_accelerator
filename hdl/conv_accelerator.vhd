----------------------------------------------------------------------------------
-- Full Accelerator without config unit (for use with testbench)
--
-- Gregory Ling, 2024
----------------------------------------------------------------------------------

library work;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.MATH_REAL.ALL;

entity conv_accelerator is
    generic(


        DIM_WIDTH : integer := 12; -- Max dim size is 2048 in a dense layer. Sure that's a 1D array
        INPUT_ADDR_WIDTH : integer := 17; -- Max input size is 60*60*32 < 2^17. Makes sense. 64x64x3 is way smaller than this. This is flat index
        FILTER_ADDR_WIDTH : integer := 11; -- Max filter size is 2048 = 2^11
        OUTPUT_ADDR_WIDTH : integer := 17; -- Max output size is 60*60*32 < 2^17
        INPUT_BRAM_ADDR_WIDTH : integer := 15; -- Word address width to the BRAM interfaces, must be kept in sync with ADDR_WIDTH, BRAM_DATA_WIDTH, and MAC_DATA_WIDTH!!!
        FILTER_BRAM_ADDR_WIDTH : integer := 9; -- Word address width to the BRAM interfaces, must be kept in sync with ADDR_WIDTH, BRAM_DATA_WIDTH, and MAC_DATA_WIDTH!!!
        OUTPUT_BRAM_ADDR_WIDTH : integer := 12; -- Word address width to the BRAM interfaces, must be kept in sync with ADDR_WIDTH, BRAM_DATA_WIDTH, and MAC_DATA_WIDTH!!!
        BRAM_DATA_WIDTH : integer := 32; -- Data width of raw BRAM interface
        MAC_DATA_WIDTH : integer := 8; -- Data width of each MAC input operand, defaults to int8. Supports sub-byte indexing, must be power of 2 and less than BRAM_DATA_WIDTH
        MAC_OUTPUT_DATA_WIDTH : integer := 32 -- Data width of the raw output of the MAC unit
    );
    port(
        -- Configuration values from conv_config unit, or the testbench
        max_pooling : in std_logic;
        relu : in std_logic;
        filter_w : in std_logic_vector(DIM_WIDTH-1 downto 0);
        filter_h : in std_logic_vector(DIM_WIDTH-1 downto 0);
        filter_c : in std_logic_vector(DIM_WIDTH-1 downto 0);
        output_w : in std_logic_vector(DIM_WIDTH-1 downto 0);
        output_h : in std_logic_vector(DIM_WIDTH-1 downto 0);
        input_end_diff_fw : in std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
        input_end_diff_fh : in std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
        input_end_diff_fc : in std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
        input_end_diff_ow : in std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
        output_elements_per_channel : in std_logic_vector(OUTPUT_ADDR_WIDTH-1 downto 0);
        output_initial_offset : in std_logic_vector(OUTPUT_ADDR_WIDTH-1 downto 0);
        mac00_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac02_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac01_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac03_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac04_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac05_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac06_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac07_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac08_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac09_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac10_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac11_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac12_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac13_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac14_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac15_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac16_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac17_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac18_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac19_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac20_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac21_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac22_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac23_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac24_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac25_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac26_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac27_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac28_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac29_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac30_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac31_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac32_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac33_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac34_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac35_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac36_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac37_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac38_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac39_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac40_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac41_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac42_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac43_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac44_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac45_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac46_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac47_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac48_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac49_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac50_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac51_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac52_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac53_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac54_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac55_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac56_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac57_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac58_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac59_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac60_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac61_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac62_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        mac63_bias : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        q_scale : in std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        q_zero : in std_logic_vector(MAC_DATA_WIDTH-1 downto 0);
        
        -- BRAM blocks for high speed memory access
        BRAM_INPUT_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_INPUT_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_INPUT_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_INPUT_en : out std_logic;
        BRAM_INPUT_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_INPUT_rst : out std_logic;
        BRAM_INPUT_clk : out std_logic;

        BRAM_FILTER00_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER00_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER00_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER00_en : out std_logic;
        BRAM_FILTER00_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER00_rst : out std_logic;
        BRAM_FILTER00_clk : out std_logic;

        BRAM_FILTER01_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER01_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER01_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER01_en : out std_logic;
        BRAM_FILTER01_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER01_rst : out std_logic;
        BRAM_FILTER01_clk : out std_logic;

        BRAM_FILTER02_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER02_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER02_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER02_en : out std_logic;
        BRAM_FILTER02_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER02_rst : out std_logic;
        BRAM_FILTER02_clk : out std_logic;

        BRAM_FILTER03_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER03_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER03_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER03_en : out std_logic;
        BRAM_FILTER03_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER03_rst : out std_logic;
        BRAM_FILTER03_clk : out std_logic;

        BRAM_FILTER04_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER04_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER04_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER04_en : out std_logic;
        BRAM_FILTER04_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER04_rst : out std_logic;
        BRAM_FILTER04_clk : out std_logic;

        BRAM_FILTER05_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER05_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER05_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER05_en : out std_logic;
        BRAM_FILTER05_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER05_rst : out std_logic;
        BRAM_FILTER05_clk : out std_logic;

        BRAM_FILTER06_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER06_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER06_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER06_en : out std_logic;
        BRAM_FILTER06_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER06_rst : out std_logic;
        BRAM_FILTER06_clk : out std_logic;

        BRAM_FILTER07_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER07_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER07_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER07_en : out std_logic;
        BRAM_FILTER07_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER07_rst : out std_logic;
        BRAM_FILTER07_clk : out std_logic;

        BRAM_FILTER08_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER08_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER08_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER08_en : out std_logic;
        BRAM_FILTER08_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER08_rst : out std_logic;
        BRAM_FILTER08_clk : out std_logic;

        BRAM_FILTER09_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER09_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER09_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER09_en : out std_logic;
        BRAM_FILTER09_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER09_rst : out std_logic;
        BRAM_FILTER09_clk : out std_logic;

        BRAM_FILTER10_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER10_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER10_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER10_en : out std_logic;
        BRAM_FILTER10_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER10_rst : out std_logic;
        BRAM_FILTER10_clk : out std_logic;

        BRAM_FILTER11_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER11_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER11_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER11_en : out std_logic;
        BRAM_FILTER11_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER11_rst : out std_logic;
        BRAM_FILTER11_clk : out std_logic;

        BRAM_FILTER12_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER12_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER12_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER12_en : out std_logic;
        BRAM_FILTER12_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER12_rst : out std_logic;
        BRAM_FILTER12_clk : out std_logic;

        BRAM_FILTER13_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER13_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER13_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER13_en : out std_logic;
        BRAM_FILTER13_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER13_rst : out std_logic;
        BRAM_FILTER13_clk : out std_logic;

        BRAM_FILTER14_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER14_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER14_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER14_en : out std_logic;
        BRAM_FILTER14_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER14_rst : out std_logic;
        BRAM_FILTER14_clk : out std_logic;

        BRAM_FILTER15_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER15_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER15_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER15_en : out std_logic;
        BRAM_FILTER15_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER15_rst : out std_logic;
        BRAM_FILTER15_clk : out std_logic;

        BRAM_FILTER16_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER16_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER16_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER16_en : out std_logic;
        BRAM_FILTER16_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER16_rst : out std_logic;
        BRAM_FILTER16_clk : out std_logic;

        BRAM_FILTER17_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER17_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER17_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER17_en : out std_logic;
        BRAM_FILTER17_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER17_rst : out std_logic;
        BRAM_FILTER17_clk : out std_logic;

        BRAM_FILTER18_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER18_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER18_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER18_en : out std_logic;
        BRAM_FILTER18_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER18_rst : out std_logic;
        BRAM_FILTER18_clk : out std_logic;

        BRAM_FILTER19_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER19_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER19_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER19_en : out std_logic;
        BRAM_FILTER19_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER19_rst : out std_logic;
        BRAM_FILTER19_clk : out std_logic;

        BRAM_FILTER20_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER20_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER20_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER20_en : out std_logic;
        BRAM_FILTER20_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER20_rst : out std_logic;
        BRAM_FILTER20_clk : out std_logic;

        BRAM_FILTER21_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER21_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER21_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER21_en : out std_logic;
        BRAM_FILTER21_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER21_rst : out std_logic;
        BRAM_FILTER21_clk : out std_logic;

        BRAM_FILTER22_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER22_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER22_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER22_en : out std_logic;
        BRAM_FILTER22_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER22_rst : out std_logic;
        BRAM_FILTER22_clk : out std_logic;

        BRAM_FILTER23_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER23_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER23_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER23_en : out std_logic;
        BRAM_FILTER23_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER23_rst : out std_logic;
        BRAM_FILTER23_clk : out std_logic;

        BRAM_FILTER24_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER24_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER24_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER24_en : out std_logic;
        BRAM_FILTER24_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER24_rst : out std_logic;
        BRAM_FILTER24_clk : out std_logic;

        BRAM_FILTER25_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER25_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER25_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER25_en : out std_logic;
        BRAM_FILTER25_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER25_rst : out std_logic;
        BRAM_FILTER25_clk : out std_logic;

        BRAM_FILTER26_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER26_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER26_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER26_en : out std_logic;
        BRAM_FILTER26_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER26_rst : out std_logic;
        BRAM_FILTER26_clk : out std_logic;

        BRAM_FILTER27_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER27_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER27_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER27_en : out std_logic;
        BRAM_FILTER27_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER27_rst : out std_logic;
        BRAM_FILTER27_clk : out std_logic;

        BRAM_FILTER28_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER28_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER28_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER28_en : out std_logic;
        BRAM_FILTER28_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER28_rst : out std_logic;
        BRAM_FILTER28_clk : out std_logic;

        BRAM_FILTER29_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER29_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER29_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER29_en : out std_logic;
        BRAM_FILTER29_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER29_rst : out std_logic;
        BRAM_FILTER29_clk : out std_logic;

        BRAM_FILTER30_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER30_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER30_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER30_en : out std_logic;
        BRAM_FILTER30_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER30_rst : out std_logic;
        BRAM_FILTER30_clk : out std_logic;

        BRAM_FILTER31_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER31_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER31_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER31_en : out std_logic;
        BRAM_FILTER31_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER31_rst : out std_logic;
        BRAM_FILTER31_clk : out std_logic;

        BRAM_FILTER32_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER32_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER32_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER32_en : out std_logic;
        BRAM_FILTER32_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER32_rst : out std_logic;
        BRAM_FILTER32_clk : out std_logic;

        BRAM_FILTER33_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER33_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER33_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER33_en : out std_logic;
        BRAM_FILTER33_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER33_rst : out std_logic;
        BRAM_FILTER33_clk : out std_logic;

        BRAM_FILTER34_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER34_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER34_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER34_en : out std_logic;
        BRAM_FILTER34_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER34_rst : out std_logic;
        BRAM_FILTER34_clk : out std_logic;

        BRAM_FILTER35_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER35_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER35_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER35_en : out std_logic;
        BRAM_FILTER35_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER35_rst : out std_logic;
        BRAM_FILTER35_clk : out std_logic;

        BRAM_FILTER36_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER36_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER36_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER36_en : out std_logic;
        BRAM_FILTER36_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER36_rst : out std_logic;
        BRAM_FILTER36_clk : out std_logic;

        BRAM_FILTER37_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER37_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER37_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER37_en : out std_logic;
        BRAM_FILTER37_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER37_rst : out std_logic;
        BRAM_FILTER37_clk : out std_logic;

        BRAM_FILTER38_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER38_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER38_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER38_en : out std_logic;
        BRAM_FILTER38_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER38_rst : out std_logic;
        BRAM_FILTER38_clk : out std_logic;

        BRAM_FILTER39_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER39_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER39_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER39_en : out std_logic;
        BRAM_FILTER39_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER39_rst : out std_logic;
        BRAM_FILTER39_clk : out std_logic;

        BRAM_FILTER40_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER40_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER40_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER40_en : out std_logic;
        BRAM_FILTER40_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER40_rst : out std_logic;
        BRAM_FILTER40_clk : out std_logic;

        BRAM_FILTER41_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER41_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER41_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER41_en : out std_logic;
        BRAM_FILTER41_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER41_rst : out std_logic;
        BRAM_FILTER41_clk : out std_logic;

        BRAM_FILTER42_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER42_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER42_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER42_en : out std_logic;
        BRAM_FILTER42_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER42_rst : out std_logic;
        BRAM_FILTER42_clk : out std_logic;

        BRAM_FILTER43_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER43_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER43_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER43_en : out std_logic;
        BRAM_FILTER43_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER43_rst : out std_logic;
        BRAM_FILTER43_clk : out std_logic;

        BRAM_FILTER44_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER44_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER44_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER44_en : out std_logic;
        BRAM_FILTER44_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER44_rst : out std_logic;
        BRAM_FILTER44_clk : out std_logic;

        BRAM_FILTER45_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER45_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER45_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER45_en : out std_logic;
        BRAM_FILTER45_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER45_rst : out std_logic;
        BRAM_FILTER45_clk : out std_logic;

        BRAM_FILTER46_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER46_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER46_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER46_en : out std_logic;
        BRAM_FILTER46_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER46_rst : out std_logic;
        BRAM_FILTER46_clk : out std_logic;

        BRAM_FILTER47_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER47_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER47_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER47_en : out std_logic;
        BRAM_FILTER47_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER47_rst : out std_logic;
        BRAM_FILTER47_clk : out std_logic;

        BRAM_FILTER48_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER48_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER48_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER48_en : out std_logic;
        BRAM_FILTER48_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER48_rst : out std_logic;
        BRAM_FILTER48_clk : out std_logic;

        BRAM_FILTER49_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER49_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER49_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER49_en : out std_logic;
        BRAM_FILTER49_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER49_rst : out std_logic;
        BRAM_FILTER49_clk : out std_logic;

        BRAM_FILTER50_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER50_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER50_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER50_en : out std_logic;
        BRAM_FILTER50_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER50_rst : out std_logic;
        BRAM_FILTER50_clk : out std_logic;

        BRAM_FILTER51_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER51_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER51_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER51_en : out std_logic;
        BRAM_FILTER51_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER51_rst : out std_logic;
        BRAM_FILTER51_clk : out std_logic;

        BRAM_FILTER52_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER52_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER52_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER52_en : out std_logic;
        BRAM_FILTER52_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER52_rst : out std_logic;
        BRAM_FILTER52_clk : out std_logic;

        BRAM_FILTER53_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER53_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER53_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER53_en : out std_logic;
        BRAM_FILTER53_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER53_rst : out std_logic;
        BRAM_FILTER53_clk : out std_logic;

        BRAM_FILTER54_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER54_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER54_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER54_en : out std_logic;
        BRAM_FILTER54_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER54_rst : out std_logic;
        BRAM_FILTER54_clk : out std_logic;

        BRAM_FILTER55_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER55_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER55_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER55_en : out std_logic;
        BRAM_FILTER55_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER55_rst : out std_logic;
        BRAM_FILTER55_clk : out std_logic;

        BRAM_FILTER56_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER56_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER56_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER56_en : out std_logic;
        BRAM_FILTER56_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER56_rst : out std_logic;
        BRAM_FILTER56_clk : out std_logic;

        BRAM_FILTER57_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER57_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER57_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER57_en : out std_logic;
        BRAM_FILTER57_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER57_rst : out std_logic;
        BRAM_FILTER57_clk : out std_logic;

        BRAM_FILTER58_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER58_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER58_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER58_en : out std_logic;
        BRAM_FILTER58_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER58_rst : out std_logic;
        BRAM_FILTER58_clk : out std_logic;

        BRAM_FILTER59_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER59_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER59_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER59_en : out std_logic;
        BRAM_FILTER59_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER59_rst : out std_logic;
        BRAM_FILTER59_clk : out std_logic;

        BRAM_FILTER60_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER60_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER60_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER60_en : out std_logic;
        BRAM_FILTER60_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER60_rst : out std_logic;
        BRAM_FILTER60_clk : out std_logic;

        BRAM_FILTER61_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER61_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER61_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER61_en : out std_logic;
        BRAM_FILTER61_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER61_rst : out std_logic;
        BRAM_FILTER61_clk : out std_logic;

        BRAM_FILTER62_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER62_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER62_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER62_en : out std_logic;
        BRAM_FILTER62_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER62_rst : out std_logic;
        BRAM_FILTER62_clk : out std_logic;

        BRAM_FILTER63_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_FILTER63_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER63_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_FILTER63_en : out std_logic;
        BRAM_FILTER63_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_FILTER63_rst : out std_logic;
        BRAM_FILTER63_clk : out std_logic;

        BRAM_OUTPUT_addr : out std_logic_vector(32-1 downto 0); -- BRAM is word-addressed
        BRAM_OUTPUT_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_OUTPUT_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_OUTPUT_en : out std_logic;
        BRAM_OUTPUT_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_OUTPUT_rst : out std_logic;
        BRAM_OUTPUT_clk : out std_logic;

        TEST_s_index_gen_m_axis_tready : out std_logic;
        TEST_s_index_gen_m_axis_tdata_input_addr : out std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
        TEST_s_index_gen_m_axis_tdata_filter_addr : out std_logic_vector(FILTER_ADDR_WIDTH-1 downto 0);
        TEST_s_index_gen_m_axis_tlast : out std_logic;
        TEST_s_index_gen_m_axis_tvalid : out std_logic;    

        TEST_s_mac00_s_axis_tready : out std_logic;
        TEST_s_mac00_s_axis_tdata : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        TEST_s_mac00_s_axis_tlast : out std_logic;
        TEST_s_mac00_s_axis_tvalid : out std_logic;
        TEST_s_mac01_s_axis_tready : out std_logic;
        TEST_s_mac01_s_axis_tdata : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        TEST_s_mac01_s_axis_tlast : out std_logic;
        TEST_s_mac01_s_axis_tvalid : out std_logic;
        TEST_s_mac02_s_axis_tready : out std_logic;
        TEST_s_mac02_s_axis_tdata : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        TEST_s_mac02_s_axis_tlast : out std_logic;
        TEST_s_mac02_s_axis_tvalid : out std_logic;
        TEST_s_mac03_s_axis_tready : out std_logic;
        TEST_s_mac03_s_axis_tdata : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        TEST_s_mac03_s_axis_tlast : out std_logic;
        TEST_s_mac03_s_axis_tvalid : out std_logic;

        TEST_s_mac00_m_axis_tready : out std_logic;
        TEST_s_mac00_m_axis_tdata : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        TEST_s_mac00_m_axis_tlast : out std_logic;
        TEST_s_mac00_m_axis_tvalid : out std_logic;
        TEST_s_mac01_m_axis_tready : out std_logic;
        TEST_s_mac01_m_axis_tdata : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        TEST_s_mac01_m_axis_tlast : out std_logic;
        TEST_s_mac01_m_axis_tvalid : out std_logic;
        TEST_s_mac02_m_axis_tready : out std_logic;
        TEST_s_mac02_m_axis_tdata : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        TEST_s_mac02_m_axis_tlast : out std_logic;
        TEST_s_mac02_m_axis_tvalid : out std_logic;
        TEST_s_mac03_m_axis_tready : out std_logic;
        TEST_s_mac03_m_axis_tdata : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        TEST_s_mac03_m_axis_tlast : out std_logic;
        TEST_s_mac03_m_axis_tvalid : out std_logic;

        TEST_s_out_combiner_m_axis_tready : out std_logic;
        TEST_s_out_combiner_m_axis_tdata : out std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
        TEST_s_out_combiner_m_axis_tlast : out std_logic;
        TEST_s_out_combiner_m_axis_tid : out std_logic_vector(5 downto 0);
        TEST_s_out_combiner_m_axis_tvalid : out std_logic;

        TEST_s_dequantization_m_axis_tready : out std_logic;
        TEST_s_dequantization_m_axis_tdata : out std_logic_vector(MAC_DATA_WIDTH-1 downto 0);
        TEST_s_dequantization_m_axis_tlast : out std_logic;
        TEST_s_dequantization_m_axis_tid : out std_logic_vector(5 downto 0);
        TEST_s_dequantization_m_axis_tvalid : out std_logic;

        conv_complete : out std_logic;
        conv_idle : in std_logic;
        rst : in std_logic; -- Reset everything, including BRAM contents
        clk : in std_logic
    );
end conv_accelerator;

architecture Behavioral of conv_accelerator is

    -- MY AXIS MAC IP --
------------- Begin Cut here for COMPONENT Declaration ------ COMP_TAG
COMPONENT axis_dsp_mac_0
  PORT (
    ACLK : IN STD_LOGIC;
    ARESETN : IN STD_LOGIC;
    M_AXIS_tdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    M_AXIS_tlast : OUT STD_LOGIC;
    M_AXIS_tready : IN STD_LOGIC;
    M_AXIS_tvalid : OUT STD_LOGIC;
    S_AXIS_tdata : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    S_AXIS_tlast : IN STD_LOGIC;
    S_AXIS_tready : OUT STD_LOGIC;
    S_AXIS_tvalid : IN STD_LOGIC;
    bias : IN STD_LOGIC_VECTOR(31 DOWNTO 0)
  );
END COMPONENT;
-- COMP_TAG_END ------ End COMPONENT Declaration ------------

    signal s_bram_en : std_logic;
    signal s_conv_complete : std_logic;
    
    signal s_index_gen_m_axis_tready : std_logic;
    signal s_index_gen_m_axis_tdata_input_addr : std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
    signal s_index_gen_m_axis_tdata_filter_addr : std_logic_vector(FILTER_ADDR_WIDTH-1 downto 0);
    signal s_index_gen_m_axis_tlast : std_logic;
    signal s_index_gen_m_axis_tvalid : std_logic;    

    signal s_mac00_s_axis_tready : std_logic;
    signal s_mac00_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac00_s_axis_tlast : std_logic;
    signal s_mac00_s_axis_tvalid : std_logic;
    signal s_mac01_s_axis_tready : std_logic;
    signal s_mac01_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac01_s_axis_tlast : std_logic;
    signal s_mac01_s_axis_tvalid : std_logic;
    signal s_mac02_s_axis_tready : std_logic;
    signal s_mac02_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac02_s_axis_tlast : std_logic;
    signal s_mac02_s_axis_tvalid : std_logic;
    signal s_mac03_s_axis_tready : std_logic;
    signal s_mac03_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac03_s_axis_tlast : std_logic;
    signal s_mac03_s_axis_tvalid : std_logic;

    -- MACs 4-63
    signal s_mac04_s_axis_tready : std_logic;
    signal s_mac04_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac04_s_axis_tlast : std_logic;
    signal s_mac04_s_axis_tvalid : std_logic;
    signal s_mac05_s_axis_tready : std_logic;
    signal s_mac05_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac05_s_axis_tlast : std_logic;
    signal s_mac05_s_axis_tvalid : std_logic;
    signal s_mac06_s_axis_tready : std_logic;
    signal s_mac06_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac06_s_axis_tlast : std_logic;
    signal s_mac06_s_axis_tvalid : std_logic;
    signal s_mac07_s_axis_tready : std_logic;
    signal s_mac07_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac07_s_axis_tlast : std_logic;
    signal s_mac07_s_axis_tvalid : std_logic;
    signal s_mac08_s_axis_tready : std_logic;
    signal s_mac08_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac08_s_axis_tlast : std_logic;
    signal s_mac08_s_axis_tvalid : std_logic;
    signal s_mac09_s_axis_tready : std_logic;
    signal s_mac09_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac09_s_axis_tlast : std_logic;
    signal s_mac09_s_axis_tvalid : std_logic;
    signal s_mac10_s_axis_tready : std_logic;
    signal s_mac10_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac10_s_axis_tlast : std_logic;
    signal s_mac10_s_axis_tvalid : std_logic;
    signal s_mac11_s_axis_tready : std_logic;
    signal s_mac11_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac11_s_axis_tlast : std_logic;
    signal s_mac11_s_axis_tvalid : std_logic;
    signal s_mac12_s_axis_tready : std_logic;
    signal s_mac12_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac12_s_axis_tlast : std_logic;
    signal s_mac12_s_axis_tvalid : std_logic;
    signal s_mac13_s_axis_tready : std_logic;
    signal s_mac13_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac13_s_axis_tlast : std_logic;
    signal s_mac13_s_axis_tvalid : std_logic;
    signal s_mac14_s_axis_tready : std_logic;
    signal s_mac14_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac14_s_axis_tlast : std_logic;
    signal s_mac14_s_axis_tvalid : std_logic;
    signal s_mac15_s_axis_tready : std_logic;
    signal s_mac15_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac15_s_axis_tlast : std_logic;
    signal s_mac15_s_axis_tvalid : std_logic;
    signal s_mac16_s_axis_tready : std_logic;
    signal s_mac16_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac16_s_axis_tlast : std_logic;
    signal s_mac16_s_axis_tvalid : std_logic;
    signal s_mac17_s_axis_tready : std_logic;
    signal s_mac17_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac17_s_axis_tlast : std_logic;
    signal s_mac17_s_axis_tvalid : std_logic;
    signal s_mac18_s_axis_tready : std_logic;
    signal s_mac18_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac18_s_axis_tlast : std_logic;
    signal s_mac18_s_axis_tvalid : std_logic;
    signal s_mac19_s_axis_tready : std_logic;
    signal s_mac19_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac19_s_axis_tlast : std_logic;
    signal s_mac19_s_axis_tvalid : std_logic;
    signal s_mac20_s_axis_tready : std_logic;
    signal s_mac20_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac20_s_axis_tlast : std_logic;
    signal s_mac20_s_axis_tvalid : std_logic;
    signal s_mac21_s_axis_tready : std_logic;
    signal s_mac21_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac21_s_axis_tlast : std_logic;
    signal s_mac21_s_axis_tvalid : std_logic;
    signal s_mac22_s_axis_tready : std_logic;
    signal s_mac22_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac22_s_axis_tlast : std_logic;
    signal s_mac22_s_axis_tvalid : std_logic;
    signal s_mac23_s_axis_tready : std_logic;
    signal s_mac23_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac23_s_axis_tlast : std_logic;
    signal s_mac23_s_axis_tvalid : std_logic;
    signal s_mac24_s_axis_tready : std_logic;
    signal s_mac24_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac24_s_axis_tlast : std_logic;
    signal s_mac24_s_axis_tvalid : std_logic;
    signal s_mac25_s_axis_tready : std_logic;
    signal s_mac25_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac25_s_axis_tlast : std_logic;
    signal s_mac25_s_axis_tvalid : std_logic;
    signal s_mac26_s_axis_tready : std_logic;
    signal s_mac26_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac26_s_axis_tlast : std_logic;
    signal s_mac26_s_axis_tvalid : std_logic;
    signal s_mac27_s_axis_tready : std_logic;
    signal s_mac27_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac27_s_axis_tlast : std_logic;
    signal s_mac27_s_axis_tvalid : std_logic;
    signal s_mac28_s_axis_tready : std_logic;
    signal s_mac28_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac28_s_axis_tlast : std_logic;
    signal s_mac28_s_axis_tvalid : std_logic;
    signal s_mac29_s_axis_tready : std_logic;
    signal s_mac29_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac29_s_axis_tlast : std_logic;
    signal s_mac29_s_axis_tvalid : std_logic;
    signal s_mac30_s_axis_tready : std_logic;
    signal s_mac30_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac30_s_axis_tlast : std_logic;
    signal s_mac30_s_axis_tvalid : std_logic;
    signal s_mac31_s_axis_tready : std_logic;
    signal s_mac31_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac31_s_axis_tlast : std_logic;
    signal s_mac31_s_axis_tvalid : std_logic;
    signal s_mac32_s_axis_tready : std_logic;
    signal s_mac32_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac32_s_axis_tlast : std_logic;
    signal s_mac32_s_axis_tvalid : std_logic;
    signal s_mac33_s_axis_tready : std_logic;
    signal s_mac33_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac33_s_axis_tlast : std_logic;
    signal s_mac33_s_axis_tvalid : std_logic;
    signal s_mac34_s_axis_tready : std_logic;
    signal s_mac34_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac34_s_axis_tlast : std_logic;
    signal s_mac34_s_axis_tvalid : std_logic;
    signal s_mac35_s_axis_tready : std_logic;
    signal s_mac35_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac35_s_axis_tlast : std_logic;
    signal s_mac35_s_axis_tvalid : std_logic;
    signal s_mac36_s_axis_tready : std_logic;
    signal s_mac36_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac36_s_axis_tlast : std_logic;
    signal s_mac36_s_axis_tvalid : std_logic;
    signal s_mac37_s_axis_tready : std_logic;
    signal s_mac37_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac37_s_axis_tlast : std_logic;
    signal s_mac37_s_axis_tvalid : std_logic;
    signal s_mac38_s_axis_tready : std_logic;
    signal s_mac38_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac38_s_axis_tlast : std_logic;
    signal s_mac38_s_axis_tvalid : std_logic;
    signal s_mac39_s_axis_tready : std_logic;
    signal s_mac39_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac39_s_axis_tlast : std_logic;
    signal s_mac39_s_axis_tvalid : std_logic;
    signal s_mac40_s_axis_tready : std_logic;
    signal s_mac40_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac40_s_axis_tlast : std_logic;
    signal s_mac40_s_axis_tvalid : std_logic;
    signal s_mac41_s_axis_tready : std_logic;
    signal s_mac41_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac41_s_axis_tlast : std_logic;
    signal s_mac41_s_axis_tvalid : std_logic;
    signal s_mac42_s_axis_tready : std_logic;
    signal s_mac42_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac42_s_axis_tlast : std_logic;
    signal s_mac42_s_axis_tvalid : std_logic;
    signal s_mac43_s_axis_tready : std_logic;
    signal s_mac43_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac43_s_axis_tlast : std_logic;
    signal s_mac43_s_axis_tvalid : std_logic;
    signal s_mac44_s_axis_tready : std_logic;
    signal s_mac44_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac44_s_axis_tlast : std_logic;
    signal s_mac44_s_axis_tvalid : std_logic;
    signal s_mac45_s_axis_tready : std_logic;
    signal s_mac45_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac45_s_axis_tlast : std_logic;
    signal s_mac45_s_axis_tvalid : std_logic;
    signal s_mac46_s_axis_tready : std_logic;
    signal s_mac46_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac46_s_axis_tlast : std_logic;
    signal s_mac46_s_axis_tvalid : std_logic;
    signal s_mac47_s_axis_tready : std_logic;
    signal s_mac47_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac47_s_axis_tlast : std_logic;
    signal s_mac47_s_axis_tvalid : std_logic;
    signal s_mac48_s_axis_tready : std_logic;
    signal s_mac48_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac48_s_axis_tlast : std_logic;
    signal s_mac48_s_axis_tvalid : std_logic;
    signal s_mac49_s_axis_tready : std_logic;
    signal s_mac49_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac49_s_axis_tlast : std_logic;
    signal s_mac49_s_axis_tvalid : std_logic;
    signal s_mac50_s_axis_tready : std_logic;
    signal s_mac50_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac50_s_axis_tlast : std_logic;
    signal s_mac50_s_axis_tvalid : std_logic;
    signal s_mac51_s_axis_tready : std_logic;
    signal s_mac51_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac51_s_axis_tlast : std_logic;
    signal s_mac51_s_axis_tvalid : std_logic;
    signal s_mac52_s_axis_tready : std_logic;
    signal s_mac52_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac52_s_axis_tlast : std_logic;
    signal s_mac52_s_axis_tvalid : std_logic;
    signal s_mac53_s_axis_tready : std_logic;
    signal s_mac53_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac53_s_axis_tlast : std_logic;
    signal s_mac53_s_axis_tvalid : std_logic;
    signal s_mac54_s_axis_tready : std_logic;
    signal s_mac54_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac54_s_axis_tlast : std_logic;
    signal s_mac54_s_axis_tvalid : std_logic;
    signal s_mac55_s_axis_tready : std_logic;
    signal s_mac55_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac55_s_axis_tlast : std_logic;
    signal s_mac55_s_axis_tvalid : std_logic;
    signal s_mac56_s_axis_tready : std_logic;
    signal s_mac56_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac56_s_axis_tlast : std_logic;
    signal s_mac56_s_axis_tvalid : std_logic;
    signal s_mac57_s_axis_tready : std_logic;
    signal s_mac57_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac57_s_axis_tlast : std_logic;
    signal s_mac57_s_axis_tvalid : std_logic;
    signal s_mac58_s_axis_tready : std_logic;
    signal s_mac58_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac58_s_axis_tlast : std_logic;
    signal s_mac58_s_axis_tvalid : std_logic;
    signal s_mac59_s_axis_tready : std_logic;
    signal s_mac59_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac59_s_axis_tlast : std_logic;
    signal s_mac59_s_axis_tvalid : std_logic;
    signal s_mac60_s_axis_tready : std_logic;
    signal s_mac60_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac60_s_axis_tlast : std_logic;
    signal s_mac60_s_axis_tvalid : std_logic;
    signal s_mac61_s_axis_tready : std_logic;
    signal s_mac61_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac61_s_axis_tlast : std_logic;
    signal s_mac61_s_axis_tvalid : std_logic;
    signal s_mac62_s_axis_tready : std_logic;
    signal s_mac62_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac62_s_axis_tlast : std_logic;
    signal s_mac62_s_axis_tvalid : std_logic;
    signal s_mac63_s_axis_tready : std_logic;
    signal s_mac63_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal s_mac63_s_axis_tlast : std_logic;
    signal s_mac63_s_axis_tvalid : std_logic;

    signal s_mac00_m_axis_tready : std_logic;
    signal s_mac00_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac00_m_axis_tlast : std_logic;
    signal s_mac00_m_axis_tvalid : std_logic;
    signal s_mac01_m_axis_tready : std_logic;
    signal s_mac01_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac01_m_axis_tlast : std_logic;
    signal s_mac01_m_axis_tvalid : std_logic;
    signal s_mac02_m_axis_tready : std_logic;
    signal s_mac02_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac02_m_axis_tlast : std_logic;
    signal s_mac02_m_axis_tvalid : std_logic;
    signal s_mac03_m_axis_tready : std_logic;
    signal s_mac03_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac03_m_axis_tlast : std_logic;
    signal s_mac03_m_axis_tvalid : std_logic;

    signal s_mac04_m_axis_tready : std_logic;
    signal s_mac04_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac04_m_axis_tlast : std_logic;
    signal s_mac04_m_axis_tvalid : std_logic;
    signal s_mac05_m_axis_tready : std_logic;
    signal s_mac05_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac05_m_axis_tlast : std_logic;
    signal s_mac05_m_axis_tvalid : std_logic;
    signal s_mac06_m_axis_tready : std_logic;
    signal s_mac06_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac06_m_axis_tlast : std_logic;
    signal s_mac06_m_axis_tvalid : std_logic;
    signal s_mac07_m_axis_tready : std_logic;
    signal s_mac07_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac07_m_axis_tlast : std_logic;
    signal s_mac07_m_axis_tvalid : std_logic;
    signal s_mac08_m_axis_tready : std_logic;
    signal s_mac08_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac08_m_axis_tlast : std_logic;
    signal s_mac08_m_axis_tvalid : std_logic;
    signal s_mac09_m_axis_tready : std_logic;
    signal s_mac09_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac09_m_axis_tlast : std_logic;
    signal s_mac09_m_axis_tvalid : std_logic;
    signal s_mac10_m_axis_tready : std_logic;
    signal s_mac10_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac10_m_axis_tlast : std_logic;
    signal s_mac10_m_axis_tvalid : std_logic;
    signal s_mac11_m_axis_tready : std_logic;
    signal s_mac11_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac11_m_axis_tlast : std_logic;
    signal s_mac11_m_axis_tvalid : std_logic;
    signal s_mac12_m_axis_tready : std_logic;
    signal s_mac12_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac12_m_axis_tlast : std_logic;
    signal s_mac12_m_axis_tvalid : std_logic;
    signal s_mac13_m_axis_tready : std_logic;
    signal s_mac13_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac13_m_axis_tlast : std_logic;
    signal s_mac13_m_axis_tvalid : std_logic;
    signal s_mac14_m_axis_tready : std_logic;
    signal s_mac14_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac14_m_axis_tlast : std_logic;
    signal s_mac14_m_axis_tvalid : std_logic;
    signal s_mac15_m_axis_tready : std_logic;
    signal s_mac15_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac15_m_axis_tlast : std_logic;
    signal s_mac15_m_axis_tvalid : std_logic;
    signal s_mac16_m_axis_tready : std_logic;
    signal s_mac16_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac16_m_axis_tlast : std_logic;
    signal s_mac16_m_axis_tvalid : std_logic;
    signal s_mac17_m_axis_tready : std_logic;
    signal s_mac17_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac17_m_axis_tlast : std_logic;
    signal s_mac17_m_axis_tvalid : std_logic;
    signal s_mac18_m_axis_tready : std_logic;
    signal s_mac18_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac18_m_axis_tlast : std_logic;
    signal s_mac18_m_axis_tvalid : std_logic;
    signal s_mac19_m_axis_tready : std_logic;
    signal s_mac19_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac19_m_axis_tlast : std_logic;
    signal s_mac19_m_axis_tvalid : std_logic;
    signal s_mac20_m_axis_tready : std_logic;
    signal s_mac20_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac20_m_axis_tlast : std_logic;
    signal s_mac20_m_axis_tvalid : std_logic;
    signal s_mac21_m_axis_tready : std_logic;
    signal s_mac21_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac21_m_axis_tlast : std_logic;
    signal s_mac21_m_axis_tvalid : std_logic;
    signal s_mac22_m_axis_tready : std_logic;
    signal s_mac22_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac22_m_axis_tlast : std_logic;
    signal s_mac22_m_axis_tvalid : std_logic;
    signal s_mac23_m_axis_tready : std_logic;
    signal s_mac23_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac23_m_axis_tlast : std_logic;
    signal s_mac23_m_axis_tvalid : std_logic;
    signal s_mac24_m_axis_tready : std_logic;
    signal s_mac24_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac24_m_axis_tlast : std_logic;
    signal s_mac24_m_axis_tvalid : std_logic;
    signal s_mac25_m_axis_tready : std_logic;
    signal s_mac25_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac25_m_axis_tlast : std_logic;
    signal s_mac25_m_axis_tvalid : std_logic;
    signal s_mac26_m_axis_tready : std_logic;
    signal s_mac26_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac26_m_axis_tlast : std_logic;
    signal s_mac26_m_axis_tvalid : std_logic;
    signal s_mac27_m_axis_tready : std_logic;
    signal s_mac27_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac27_m_axis_tlast : std_logic;
    signal s_mac27_m_axis_tvalid : std_logic;
    signal s_mac28_m_axis_tready : std_logic;
    signal s_mac28_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac28_m_axis_tlast : std_logic;
    signal s_mac28_m_axis_tvalid : std_logic;
    signal s_mac29_m_axis_tready : std_logic;
    signal s_mac29_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac29_m_axis_tlast : std_logic;
    signal s_mac29_m_axis_tvalid : std_logic;
    signal s_mac30_m_axis_tready : std_logic;
    signal s_mac30_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac30_m_axis_tlast : std_logic;
    signal s_mac30_m_axis_tvalid : std_logic;
    signal s_mac31_m_axis_tready : std_logic;
    signal s_mac31_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac31_m_axis_tlast : std_logic;
    signal s_mac31_m_axis_tvalid : std_logic;
    signal s_mac32_m_axis_tready : std_logic;
    signal s_mac32_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac32_m_axis_tlast : std_logic;
    signal s_mac32_m_axis_tvalid : std_logic;
    signal s_mac33_m_axis_tready : std_logic;
    signal s_mac33_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac33_m_axis_tlast : std_logic;
    signal s_mac33_m_axis_tvalid : std_logic;
    signal s_mac34_m_axis_tready : std_logic;
    signal s_mac34_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac34_m_axis_tlast : std_logic;
    signal s_mac34_m_axis_tvalid : std_logic;
    signal s_mac35_m_axis_tready : std_logic;
    signal s_mac35_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac35_m_axis_tlast : std_logic;
    signal s_mac35_m_axis_tvalid : std_logic;
    signal s_mac36_m_axis_tready : std_logic;
    signal s_mac36_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac36_m_axis_tlast : std_logic;
    signal s_mac36_m_axis_tvalid : std_logic;
    signal s_mac37_m_axis_tready : std_logic;
    signal s_mac37_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac37_m_axis_tlast : std_logic;
    signal s_mac37_m_axis_tvalid : std_logic;
    signal s_mac38_m_axis_tready : std_logic;
    signal s_mac38_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac38_m_axis_tlast : std_logic;
    signal s_mac38_m_axis_tvalid : std_logic;
    signal s_mac39_m_axis_tready : std_logic;
    signal s_mac39_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac39_m_axis_tlast : std_logic;
    signal s_mac39_m_axis_tvalid : std_logic;
    signal s_mac40_m_axis_tready : std_logic;
    signal s_mac40_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac40_m_axis_tlast : std_logic;
    signal s_mac40_m_axis_tvalid : std_logic;
    signal s_mac41_m_axis_tready : std_logic;
    signal s_mac41_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac41_m_axis_tlast : std_logic;
    signal s_mac41_m_axis_tvalid : std_logic;
    signal s_mac42_m_axis_tready : std_logic;
    signal s_mac42_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac42_m_axis_tlast : std_logic;
    signal s_mac42_m_axis_tvalid : std_logic;
    signal s_mac43_m_axis_tready : std_logic;
    signal s_mac43_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac43_m_axis_tlast : std_logic;
    signal s_mac43_m_axis_tvalid : std_logic;
    signal s_mac44_m_axis_tready : std_logic;
    signal s_mac44_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac44_m_axis_tlast : std_logic;
    signal s_mac44_m_axis_tvalid : std_logic;
    signal s_mac45_m_axis_tready : std_logic;
    signal s_mac45_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac45_m_axis_tlast : std_logic;
    signal s_mac45_m_axis_tvalid : std_logic;
    signal s_mac46_m_axis_tready : std_logic;
    signal s_mac46_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac46_m_axis_tlast : std_logic;
    signal s_mac46_m_axis_tvalid : std_logic;
    signal s_mac47_m_axis_tready : std_logic;
    signal s_mac47_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac47_m_axis_tlast : std_logic;
    signal s_mac47_m_axis_tvalid : std_logic;
    signal s_mac48_m_axis_tready : std_logic;
    signal s_mac48_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac48_m_axis_tlast : std_logic;
    signal s_mac48_m_axis_tvalid : std_logic;
    signal s_mac49_m_axis_tready : std_logic;
    signal s_mac49_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac49_m_axis_tlast : std_logic;
    signal s_mac49_m_axis_tvalid : std_logic;
    signal s_mac50_m_axis_tready : std_logic;
    signal s_mac50_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac50_m_axis_tlast : std_logic;
    signal s_mac50_m_axis_tvalid : std_logic;
    signal s_mac51_m_axis_tready : std_logic;
    signal s_mac51_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac51_m_axis_tlast : std_logic;
    signal s_mac51_m_axis_tvalid : std_logic;
    signal s_mac52_m_axis_tready : std_logic;
    signal s_mac52_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac52_m_axis_tlast : std_logic;
    signal s_mac52_m_axis_tvalid : std_logic;
    signal s_mac53_m_axis_tready : std_logic;
    signal s_mac53_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac53_m_axis_tlast : std_logic;
    signal s_mac53_m_axis_tvalid : std_logic;
    signal s_mac54_m_axis_tready : std_logic;
    signal s_mac54_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac54_m_axis_tlast : std_logic;
    signal s_mac54_m_axis_tvalid : std_logic;
    signal s_mac55_m_axis_tready : std_logic;
    signal s_mac55_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac55_m_axis_tlast : std_logic;
    signal s_mac55_m_axis_tvalid : std_logic;
    signal s_mac56_m_axis_tready : std_logic;
    signal s_mac56_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac56_m_axis_tlast : std_logic;
    signal s_mac56_m_axis_tvalid : std_logic;
    signal s_mac57_m_axis_tready : std_logic;
    signal s_mac57_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac57_m_axis_tlast : std_logic;
    signal s_mac57_m_axis_tvalid : std_logic;
    signal s_mac58_m_axis_tready : std_logic;
    signal s_mac58_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac58_m_axis_tlast : std_logic;
    signal s_mac58_m_axis_tvalid : std_logic;
    signal s_mac59_m_axis_tready : std_logic;
    signal s_mac59_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac59_m_axis_tlast : std_logic;
    signal s_mac59_m_axis_tvalid : std_logic;
    signal s_mac60_m_axis_tready : std_logic;
    signal s_mac60_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac60_m_axis_tlast : std_logic;
    signal s_mac60_m_axis_tvalid : std_logic;
    signal s_mac61_m_axis_tready : std_logic;
    signal s_mac61_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac61_m_axis_tlast : std_logic;
    signal s_mac61_m_axis_tvalid : std_logic;
    signal s_mac62_m_axis_tready : std_logic;
    signal s_mac62_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac62_m_axis_tlast : std_logic;
    signal s_mac62_m_axis_tvalid : std_logic;
    signal s_mac63_m_axis_tready : std_logic;
    signal s_mac63_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_mac63_m_axis_tlast : std_logic;
    signal s_mac63_m_axis_tvalid : std_logic;

    signal s_out_combiner_m_axis_tready : std_logic;
    signal s_out_combiner_m_axis_tdata : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_out_combiner_m_axis_tlast : std_logic;
    signal s_out_combiner_m_axis_tid : std_logic_vector(5 downto 0);
    signal s_out_combiner_m_axis_tvalid : std_logic;

    signal s_dequantization_m_axis_tready : std_logic;
    signal s_dequantization_m_axis_tdata : std_logic_vector(MAC_DATA_WIDTH-1 downto 0);
    signal s_dequantization_m_axis_tlast : std_logic;
    signal s_dequantization_m_axis_tid : std_logic_vector(5 downto 0);
    signal s_dequantization_m_axis_tvalid : std_logic;

    -- debug signals on the input data going into each MAC (A/B packed in tdata, C = bias)
    signal mac00_debug_S_AXIS_TDATA_AB : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal mac00_debug_bias_C          : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal mac00_debug_S_AXIS_TVALID   : std_logic;
    signal mac00_debug_S_AXIS_TREADY   : std_logic; -- I wanna see if we are ready every cycle.
    signal mac00_debug_S_AXIS_TLAST    : std_logic; -- I would like to see what happens after TLAST. Do we start a new transaction immediately?

    signal mac01_debug_S_AXIS_TDATA_AB : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal mac01_debug_bias_C          : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal mac01_debug_S_AXIS_TVALID   : std_logic;
    signal mac02_debug_S_AXIS_TDATA_AB : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal mac02_debug_bias_C          : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal mac02_debug_S_AXIS_TVALID   : std_logic;
    signal mac03_debug_S_AXIS_TDATA_AB : std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
    signal mac03_debug_bias_C          : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal mac03_debug_S_AXIS_TVALID   : std_logic;

    signal debug_conv_complete : std_logic;


    attribute mark_debug : string;
    attribute mark_debug of mac00_debug_S_AXIS_TDATA_AB : signal is "true";
    attribute mark_debug of mac00_debug_bias_C          : signal is "true";
    attribute mark_debug of mac00_debug_S_AXIS_TVALID   : signal is "true";
    attribute mark_debug of mac00_debug_S_AXIS_TREADY   : signal is "true"; -- I wanna see if we are ready every cycle.
    attribute mark_debug of mac00_debug_S_AXIS_TLAST    : signal is "true"; -- I would like to see what happens after TLAST. Do we start a new transaction immediately?

    attribute mark_debug of mac01_debug_S_AXIS_TDATA_AB : signal is "true";
    attribute mark_debug of mac01_debug_bias_C : signal is "true";
    attribute mark_debug of mac01_debug_S_AXIS_TVALID : signal is "true";

    attribute mark_debug of mac02_debug_S_AXIS_TDATA_AB : signal is "true";
    attribute mark_debug of mac02_debug_bias_C : signal is "true";
    attribute mark_debug of mac02_debug_S_AXIS_TVALID : signal is "true";

    attribute mark_debug of mac03_debug_S_AXIS_TDATA_AB : signal is "true";
    attribute mark_debug of mac03_debug_bias_C : signal is "true";
    attribute mark_debug of mac03_debug_S_AXIS_TVALID : signal is "true";

    attribute mark_debug of debug_conv_complete : signal is "true";

begin

    conv_complete <= s_conv_complete; -- connect conv_complete of downstream to upstream
    debug_conv_complete <= s_conv_complete;

    mac00_debug_bias_C          <= mac00_bias;
    mac00_debug_S_AXIS_TDATA_AB <= s_mac00_s_axis_tdata;
    mac00_debug_S_AXIS_TVALID   <= s_mac00_s_axis_tvalid;
    mac00_debug_S_AXIS_TREADY   <= s_mac00_s_axis_tready;
    mac00_debug_S_AXIS_TLAST    <= s_mac00_s_axis_tlast;


    mac01_debug_S_AXIS_TDATA_AB <= s_mac01_s_axis_tdata;
    mac01_debug_bias_C          <= mac01_bias;
    mac01_debug_S_AXIS_TVALID   <= s_mac01_s_axis_tvalid;
    mac02_debug_S_AXIS_TDATA_AB <= s_mac02_s_axis_tdata;
    mac02_debug_bias_C          <= mac02_bias;
    mac02_debug_S_AXIS_TVALID   <= s_mac02_s_axis_tvalid;
    mac03_debug_S_AXIS_TDATA_AB <= s_mac03_s_axis_tdata;
    mac03_debug_bias_C          <= mac03_bias;
    mac03_debug_S_AXIS_TVALID   <= s_mac03_s_axis_tvalid;

    TEST_s_index_gen_m_axis_tready <= s_index_gen_m_axis_tready;
    TEST_s_index_gen_m_axis_tdata_input_addr <= s_index_gen_m_axis_tdata_input_addr;
    TEST_s_index_gen_m_axis_tdata_filter_addr <= s_index_gen_m_axis_tdata_filter_addr;
    TEST_s_index_gen_m_axis_tlast <= s_index_gen_m_axis_tlast;
    TEST_s_index_gen_m_axis_tvalid <= s_index_gen_m_axis_tvalid;

    TEST_s_mac00_s_axis_tready <= s_mac00_s_axis_tready;
    TEST_s_mac00_s_axis_tdata <= s_mac00_s_axis_tdata;
    TEST_s_mac00_s_axis_tlast <= s_mac00_s_axis_tlast;
    TEST_s_mac00_s_axis_tvalid <= s_mac00_s_axis_tvalid;
    TEST_s_mac01_s_axis_tready <= s_mac01_s_axis_tready;
    TEST_s_mac01_s_axis_tdata <= s_mac01_s_axis_tdata;
    TEST_s_mac01_s_axis_tlast <= s_mac01_s_axis_tlast;
    TEST_s_mac01_s_axis_tvalid <= s_mac01_s_axis_tvalid;
    TEST_s_mac02_s_axis_tready <= s_mac02_s_axis_tready;
    TEST_s_mac02_s_axis_tdata <= s_mac02_s_axis_tdata;
    TEST_s_mac02_s_axis_tlast <= s_mac02_s_axis_tlast;
    TEST_s_mac02_s_axis_tvalid <= s_mac02_s_axis_tvalid;
    TEST_s_mac03_s_axis_tready <= s_mac03_s_axis_tready;
    TEST_s_mac03_s_axis_tdata <= s_mac03_s_axis_tdata;
    TEST_s_mac03_s_axis_tlast <= s_mac03_s_axis_tlast;
    TEST_s_mac03_s_axis_tvalid <= s_mac03_s_axis_tvalid;
    TEST_s_mac00_m_axis_tready <= s_mac00_m_axis_tready;
    TEST_s_mac00_m_axis_tdata <= s_mac00_m_axis_tdata;
    TEST_s_mac00_m_axis_tlast <= s_mac00_m_axis_tlast;
    TEST_s_mac00_m_axis_tvalid <= s_mac00_m_axis_tvalid;
    TEST_s_mac01_m_axis_tready <= s_mac01_m_axis_tready;
    TEST_s_mac01_m_axis_tdata <= s_mac01_m_axis_tdata;
    TEST_s_mac01_m_axis_tlast <= s_mac01_m_axis_tlast;
    TEST_s_mac01_m_axis_tvalid <= s_mac01_m_axis_tvalid;
    TEST_s_mac02_m_axis_tready <= s_mac02_m_axis_tready;
    TEST_s_mac02_m_axis_tdata <= s_mac02_m_axis_tdata;
    TEST_s_mac02_m_axis_tlast <= s_mac02_m_axis_tlast;
    TEST_s_mac02_m_axis_tvalid <= s_mac02_m_axis_tvalid;
    TEST_s_mac03_m_axis_tready <= s_mac03_m_axis_tready;
    TEST_s_mac03_m_axis_tdata <= s_mac03_m_axis_tdata;
    TEST_s_mac03_m_axis_tlast <= s_mac03_m_axis_tlast;
    TEST_s_mac03_m_axis_tvalid <= s_mac03_m_axis_tvalid;

    TEST_s_out_combiner_m_axis_tready <= s_out_combiner_m_axis_tready;
    TEST_s_out_combiner_m_axis_tdata <= s_out_combiner_m_axis_tdata;
    TEST_s_out_combiner_m_axis_tlast <= s_out_combiner_m_axis_tlast;
    TEST_s_out_combiner_m_axis_tid <= s_out_combiner_m_axis_tid;
    TEST_s_out_combiner_m_axis_tvalid <= s_out_combiner_m_axis_tvalid;

    TEST_s_dequantization_m_axis_tready <= s_dequantization_m_axis_tready;
    TEST_s_dequantization_m_axis_tdata <= s_dequantization_m_axis_tdata;
    TEST_s_dequantization_m_axis_tlast <= s_dequantization_m_axis_tlast;
    TEST_s_dequantization_m_axis_tid <= s_dequantization_m_axis_tid;
    TEST_s_dequantization_m_axis_tvalid <= s_dequantization_m_axis_tvalid;

    -- BRAM Index Generation
    -- ME: we are using one index generator, because all filters acess the same input_activation in parallel. (Also we use the same index
    --     for acessing the same index weight from 4 different BRAM banks in parallel)
    g_index_gen: entity work.index_gen
        generic map(
            DIM_WIDTH => DIM_WIDTH,
            INPUT_ADDR_WIDTH => INPUT_ADDR_WIDTH,
            FILTER_ADDR_WIDTH => FILTER_ADDR_WIDTH,
            OUTPUT_ADDR_WIDTH => OUTPUT_ADDR_WIDTH
        )
        port map(
            filter_w => filter_w,
            filter_h => filter_h,
            filter_c => filter_c,
            output_w => output_w,
            output_h => output_h,
            input_end_diff_fw => input_end_diff_fw,
            input_end_diff_fh => input_end_diff_fh,
            input_end_diff_fc => input_end_diff_fc,
            input_end_diff_ow => input_end_diff_ow,
            
            M_AXIS_TREADY => s_index_gen_m_axis_tready,
            M_AXIS_TDATA_input_addr => s_index_gen_m_axis_tdata_input_addr,
            M_AXIS_TDATA_filter_addr => s_index_gen_m_axis_tdata_filter_addr,
            M_AXIS_TLAST => s_index_gen_m_axis_tlast,
            M_AXIS_TVALID => s_index_gen_m_axis_tvalid,
            
            conv_idle => conv_idle,
            rst => rst,
            clk => clk
        );



    -- Master AXI Streams to MAC Units
    g_mac_stream_provider: entity work.mac_stream_provider
        generic map(
            INPUT_ADDR_WIDTH => INPUT_ADDR_WIDTH,
            FILTER_ADDR_WIDTH => FILTER_ADDR_WIDTH,
            INPUT_BRAM_ADDR_WIDTH => INPUT_BRAM_ADDR_WIDTH,
            FILTER_BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            MAC_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            -- slave interface with Index generator
            S_AXIS_TREADY => s_index_gen_m_axis_tready, -- ME: s_index_gen_m_axis_tready is driven by mac stream provider
            S_AXIS_TDATA_input_addr => s_index_gen_m_axis_tdata_input_addr,
            S_AXIS_TDATA_filter_addr => s_index_gen_m_axis_tdata_filter_addr,
            S_AXIS_TLAST => s_index_gen_m_axis_tlast,
            S_AXIS_TVALID => s_index_gen_m_axis_tvalid,

            BRAM_INPUT_addr => BRAM_INPUT_addr,
            BRAM_INPUT_din => BRAM_INPUT_din,
            BRAM_INPUT_dout => BRAM_INPUT_dout,
            BRAM_INPUT_en => BRAM_INPUT_en,
            BRAM_INPUT_we => BRAM_INPUT_we,
            BRAM_INPUT_rst => BRAM_INPUT_rst,
            BRAM_INPUT_clk => BRAM_INPUT_clk,

            BRAM_FILTER00_addr => BRAM_FILTER00_addr,
            BRAM_FILTER00_din => BRAM_FILTER00_din,
            BRAM_FILTER00_dout => BRAM_FILTER00_dout,
            BRAM_FILTER00_en => BRAM_FILTER00_en,
            BRAM_FILTER00_we => BRAM_FILTER00_we,
            BRAM_FILTER00_rst => BRAM_FILTER00_rst,
            BRAM_FILTER00_clk => BRAM_FILTER00_clk,

            BRAM_FILTER01_addr => BRAM_FILTER01_addr,
            BRAM_FILTER01_din => BRAM_FILTER01_din,
            BRAM_FILTER01_dout => BRAM_FILTER01_dout,
            BRAM_FILTER01_en => BRAM_FILTER01_en,
            BRAM_FILTER01_we => BRAM_FILTER01_we,
            BRAM_FILTER01_rst => BRAM_FILTER01_rst,
            BRAM_FILTER01_clk => BRAM_FILTER01_clk,

            BRAM_FILTER02_addr => BRAM_FILTER02_addr,
            BRAM_FILTER02_din => BRAM_FILTER02_din,
            BRAM_FILTER02_dout => BRAM_FILTER02_dout,
            BRAM_FILTER02_en => BRAM_FILTER02_en,
            BRAM_FILTER02_we => BRAM_FILTER02_we,
            BRAM_FILTER02_rst => BRAM_FILTER02_rst,
            BRAM_FILTER02_clk => BRAM_FILTER02_clk,

            BRAM_FILTER03_addr => BRAM_FILTER03_addr,
            BRAM_FILTER03_din => BRAM_FILTER03_din,
            BRAM_FILTER03_dout => BRAM_FILTER03_dout,
            BRAM_FILTER03_en => BRAM_FILTER03_en,
            BRAM_FILTER03_we => BRAM_FILTER03_we,
            BRAM_FILTER03_rst => BRAM_FILTER03_rst,
            BRAM_FILTER03_clk => BRAM_FILTER03_clk,

            BRAM_FILTER04_addr => BRAM_FILTER04_addr,
            BRAM_FILTER04_din => BRAM_FILTER04_din,
            BRAM_FILTER04_dout => BRAM_FILTER04_dout,
            BRAM_FILTER04_en => BRAM_FILTER04_en,
            BRAM_FILTER04_we => BRAM_FILTER04_we,
            BRAM_FILTER04_rst => BRAM_FILTER04_rst,
            BRAM_FILTER04_clk => BRAM_FILTER04_clk,

            BRAM_FILTER05_addr => BRAM_FILTER05_addr,
            BRAM_FILTER05_din => BRAM_FILTER05_din,
            BRAM_FILTER05_dout => BRAM_FILTER05_dout,
            BRAM_FILTER05_en => BRAM_FILTER05_en,
            BRAM_FILTER05_we => BRAM_FILTER05_we,
            BRAM_FILTER05_rst => BRAM_FILTER05_rst,
            BRAM_FILTER05_clk => BRAM_FILTER05_clk,

            BRAM_FILTER06_addr => BRAM_FILTER06_addr,
            BRAM_FILTER06_din => BRAM_FILTER06_din,
            BRAM_FILTER06_dout => BRAM_FILTER06_dout,
            BRAM_FILTER06_en => BRAM_FILTER06_en,
            BRAM_FILTER06_we => BRAM_FILTER06_we,
            BRAM_FILTER06_rst => BRAM_FILTER06_rst,
            BRAM_FILTER06_clk => BRAM_FILTER06_clk,

            BRAM_FILTER07_addr => BRAM_FILTER07_addr,
            BRAM_FILTER07_din => BRAM_FILTER07_din,
            BRAM_FILTER07_dout => BRAM_FILTER07_dout,
            BRAM_FILTER07_en => BRAM_FILTER07_en,
            BRAM_FILTER07_we => BRAM_FILTER07_we,
            BRAM_FILTER07_rst => BRAM_FILTER07_rst,
            BRAM_FILTER07_clk => BRAM_FILTER07_clk,

            BRAM_FILTER08_addr => BRAM_FILTER08_addr,
            BRAM_FILTER08_din => BRAM_FILTER08_din,
            BRAM_FILTER08_dout => BRAM_FILTER08_dout,
            BRAM_FILTER08_en => BRAM_FILTER08_en,
            BRAM_FILTER08_we => BRAM_FILTER08_we,
            BRAM_FILTER08_rst => BRAM_FILTER08_rst,
            BRAM_FILTER08_clk => BRAM_FILTER08_clk,

            BRAM_FILTER09_addr => BRAM_FILTER09_addr,
            BRAM_FILTER09_din => BRAM_FILTER09_din,
            BRAM_FILTER09_dout => BRAM_FILTER09_dout,
            BRAM_FILTER09_en => BRAM_FILTER09_en,
            BRAM_FILTER09_we => BRAM_FILTER09_we,
            BRAM_FILTER09_rst => BRAM_FILTER09_rst,
            BRAM_FILTER09_clk => BRAM_FILTER09_clk,

            BRAM_FILTER10_addr => BRAM_FILTER10_addr,
            BRAM_FILTER10_din => BRAM_FILTER10_din,
            BRAM_FILTER10_dout => BRAM_FILTER10_dout,
            BRAM_FILTER10_en => BRAM_FILTER10_en,
            BRAM_FILTER10_we => BRAM_FILTER10_we,
            BRAM_FILTER10_rst => BRAM_FILTER10_rst,
            BRAM_FILTER10_clk => BRAM_FILTER10_clk,

            BRAM_FILTER11_addr => BRAM_FILTER11_addr,
            BRAM_FILTER11_din => BRAM_FILTER11_din,
            BRAM_FILTER11_dout => BRAM_FILTER11_dout,
            BRAM_FILTER11_en => BRAM_FILTER11_en,
            BRAM_FILTER11_we => BRAM_FILTER11_we,
            BRAM_FILTER11_rst => BRAM_FILTER11_rst,
            BRAM_FILTER11_clk => BRAM_FILTER11_clk,

            BRAM_FILTER12_addr => BRAM_FILTER12_addr,
            BRAM_FILTER12_din => BRAM_FILTER12_din,
            BRAM_FILTER12_dout => BRAM_FILTER12_dout,
            BRAM_FILTER12_en => BRAM_FILTER12_en,
            BRAM_FILTER12_we => BRAM_FILTER12_we,
            BRAM_FILTER12_rst => BRAM_FILTER12_rst,
            BRAM_FILTER12_clk => BRAM_FILTER12_clk,

            BRAM_FILTER13_addr => BRAM_FILTER13_addr,
            BRAM_FILTER13_din => BRAM_FILTER13_din,
            BRAM_FILTER13_dout => BRAM_FILTER13_dout,
            BRAM_FILTER13_en => BRAM_FILTER13_en,
            BRAM_FILTER13_we => BRAM_FILTER13_we,
            BRAM_FILTER13_rst => BRAM_FILTER13_rst,
            BRAM_FILTER13_clk => BRAM_FILTER13_clk,

            BRAM_FILTER14_addr => BRAM_FILTER14_addr,
            BRAM_FILTER14_din => BRAM_FILTER14_din,
            BRAM_FILTER14_dout => BRAM_FILTER14_dout,
            BRAM_FILTER14_en => BRAM_FILTER14_en,
            BRAM_FILTER14_we => BRAM_FILTER14_we,
            BRAM_FILTER14_rst => BRAM_FILTER14_rst,
            BRAM_FILTER14_clk => BRAM_FILTER14_clk,

            BRAM_FILTER15_addr => BRAM_FILTER15_addr,
            BRAM_FILTER15_din => BRAM_FILTER15_din,
            BRAM_FILTER15_dout => BRAM_FILTER15_dout,
            BRAM_FILTER15_en => BRAM_FILTER15_en,
            BRAM_FILTER15_we => BRAM_FILTER15_we,
            BRAM_FILTER15_rst => BRAM_FILTER15_rst,
            BRAM_FILTER15_clk => BRAM_FILTER15_clk,

            BRAM_FILTER16_addr => BRAM_FILTER16_addr,
            BRAM_FILTER16_din => BRAM_FILTER16_din,
            BRAM_FILTER16_dout => BRAM_FILTER16_dout,
            BRAM_FILTER16_en => BRAM_FILTER16_en,
            BRAM_FILTER16_we => BRAM_FILTER16_we,
            BRAM_FILTER16_rst => BRAM_FILTER16_rst,
            BRAM_FILTER16_clk => BRAM_FILTER16_clk,

            BRAM_FILTER17_addr => BRAM_FILTER17_addr,
            BRAM_FILTER17_din => BRAM_FILTER17_din,
            BRAM_FILTER17_dout => BRAM_FILTER17_dout,
            BRAM_FILTER17_en => BRAM_FILTER17_en,
            BRAM_FILTER17_we => BRAM_FILTER17_we,
            BRAM_FILTER17_rst => BRAM_FILTER17_rst,
            BRAM_FILTER17_clk => BRAM_FILTER17_clk,

            BRAM_FILTER18_addr => BRAM_FILTER18_addr,
            BRAM_FILTER18_din => BRAM_FILTER18_din,
            BRAM_FILTER18_dout => BRAM_FILTER18_dout,
            BRAM_FILTER18_en => BRAM_FILTER18_en,
            BRAM_FILTER18_we => BRAM_FILTER18_we,
            BRAM_FILTER18_rst => BRAM_FILTER18_rst,
            BRAM_FILTER18_clk => BRAM_FILTER18_clk,

            BRAM_FILTER19_addr => BRAM_FILTER19_addr,
            BRAM_FILTER19_din => BRAM_FILTER19_din,
            BRAM_FILTER19_dout => BRAM_FILTER19_dout,
            BRAM_FILTER19_en => BRAM_FILTER19_en,
            BRAM_FILTER19_we => BRAM_FILTER19_we,
            BRAM_FILTER19_rst => BRAM_FILTER19_rst,
            BRAM_FILTER19_clk => BRAM_FILTER19_clk,

            BRAM_FILTER20_addr => BRAM_FILTER20_addr,
            BRAM_FILTER20_din => BRAM_FILTER20_din,
            BRAM_FILTER20_dout => BRAM_FILTER20_dout,
            BRAM_FILTER20_en => BRAM_FILTER20_en,
            BRAM_FILTER20_we => BRAM_FILTER20_we,
            BRAM_FILTER20_rst => BRAM_FILTER20_rst,
            BRAM_FILTER20_clk => BRAM_FILTER20_clk,

            BRAM_FILTER21_addr => BRAM_FILTER21_addr,
            BRAM_FILTER21_din => BRAM_FILTER21_din,
            BRAM_FILTER21_dout => BRAM_FILTER21_dout,
            BRAM_FILTER21_en => BRAM_FILTER21_en,
            BRAM_FILTER21_we => BRAM_FILTER21_we,
            BRAM_FILTER21_rst => BRAM_FILTER21_rst,
            BRAM_FILTER21_clk => BRAM_FILTER21_clk,

            BRAM_FILTER22_addr => BRAM_FILTER22_addr,
            BRAM_FILTER22_din => BRAM_FILTER22_din,
            BRAM_FILTER22_dout => BRAM_FILTER22_dout,
            BRAM_FILTER22_en => BRAM_FILTER22_en,
            BRAM_FILTER22_we => BRAM_FILTER22_we,
            BRAM_FILTER22_rst => BRAM_FILTER22_rst,
            BRAM_FILTER22_clk => BRAM_FILTER22_clk,

            BRAM_FILTER23_addr => BRAM_FILTER23_addr,
            BRAM_FILTER23_din => BRAM_FILTER23_din,
            BRAM_FILTER23_dout => BRAM_FILTER23_dout,
            BRAM_FILTER23_en => BRAM_FILTER23_en,
            BRAM_FILTER23_we => BRAM_FILTER23_we,
            BRAM_FILTER23_rst => BRAM_FILTER23_rst,
            BRAM_FILTER23_clk => BRAM_FILTER23_clk,

            BRAM_FILTER24_addr => BRAM_FILTER24_addr,
            BRAM_FILTER24_din => BRAM_FILTER24_din,
            BRAM_FILTER24_dout => BRAM_FILTER24_dout,
            BRAM_FILTER24_en => BRAM_FILTER24_en,
            BRAM_FILTER24_we => BRAM_FILTER24_we,
            BRAM_FILTER24_rst => BRAM_FILTER24_rst,
            BRAM_FILTER24_clk => BRAM_FILTER24_clk,

            BRAM_FILTER25_addr => BRAM_FILTER25_addr,
            BRAM_FILTER25_din => BRAM_FILTER25_din,
            BRAM_FILTER25_dout => BRAM_FILTER25_dout,
            BRAM_FILTER25_en => BRAM_FILTER25_en,
            BRAM_FILTER25_we => BRAM_FILTER25_we,
            BRAM_FILTER25_rst => BRAM_FILTER25_rst,
            BRAM_FILTER25_clk => BRAM_FILTER25_clk,

            BRAM_FILTER26_addr => BRAM_FILTER26_addr,
            BRAM_FILTER26_din => BRAM_FILTER26_din,
            BRAM_FILTER26_dout => BRAM_FILTER26_dout,
            BRAM_FILTER26_en => BRAM_FILTER26_en,
            BRAM_FILTER26_we => BRAM_FILTER26_we,
            BRAM_FILTER26_rst => BRAM_FILTER26_rst,
            BRAM_FILTER26_clk => BRAM_FILTER26_clk,

            BRAM_FILTER27_addr => BRAM_FILTER27_addr,
            BRAM_FILTER27_din => BRAM_FILTER27_din,
            BRAM_FILTER27_dout => BRAM_FILTER27_dout,
            BRAM_FILTER27_en => BRAM_FILTER27_en,
            BRAM_FILTER27_we => BRAM_FILTER27_we,
            BRAM_FILTER27_rst => BRAM_FILTER27_rst,
            BRAM_FILTER27_clk => BRAM_FILTER27_clk,

            BRAM_FILTER28_addr => BRAM_FILTER28_addr,
            BRAM_FILTER28_din => BRAM_FILTER28_din,
            BRAM_FILTER28_dout => BRAM_FILTER28_dout,
            BRAM_FILTER28_en => BRAM_FILTER28_en,
            BRAM_FILTER28_we => BRAM_FILTER28_we,
            BRAM_FILTER28_rst => BRAM_FILTER28_rst,
            BRAM_FILTER28_clk => BRAM_FILTER28_clk,

            BRAM_FILTER29_addr => BRAM_FILTER29_addr,
            BRAM_FILTER29_din => BRAM_FILTER29_din,
            BRAM_FILTER29_dout => BRAM_FILTER29_dout,
            BRAM_FILTER29_en => BRAM_FILTER29_en,
            BRAM_FILTER29_we => BRAM_FILTER29_we,
            BRAM_FILTER29_rst => BRAM_FILTER29_rst,
            BRAM_FILTER29_clk => BRAM_FILTER29_clk,

            BRAM_FILTER30_addr => BRAM_FILTER30_addr,
            BRAM_FILTER30_din => BRAM_FILTER30_din,
            BRAM_FILTER30_dout => BRAM_FILTER30_dout,
            BRAM_FILTER30_en => BRAM_FILTER30_en,
            BRAM_FILTER30_we => BRAM_FILTER30_we,
            BRAM_FILTER30_rst => BRAM_FILTER30_rst,
            BRAM_FILTER30_clk => BRAM_FILTER30_clk,

            BRAM_FILTER31_addr => BRAM_FILTER31_addr,
            BRAM_FILTER31_din => BRAM_FILTER31_din,
            BRAM_FILTER31_dout => BRAM_FILTER31_dout,
            BRAM_FILTER31_en => BRAM_FILTER31_en,
            BRAM_FILTER31_we => BRAM_FILTER31_we,
            BRAM_FILTER31_rst => BRAM_FILTER31_rst,
            BRAM_FILTER31_clk => BRAM_FILTER31_clk,

            BRAM_FILTER32_addr => BRAM_FILTER32_addr,
            BRAM_FILTER32_din => BRAM_FILTER32_din,
            BRAM_FILTER32_dout => BRAM_FILTER32_dout,
            BRAM_FILTER32_en => BRAM_FILTER32_en,
            BRAM_FILTER32_we => BRAM_FILTER32_we,
            BRAM_FILTER32_rst => BRAM_FILTER32_rst,
            BRAM_FILTER32_clk => BRAM_FILTER32_clk,

            BRAM_FILTER33_addr => BRAM_FILTER33_addr,
            BRAM_FILTER33_din => BRAM_FILTER33_din,
            BRAM_FILTER33_dout => BRAM_FILTER33_dout,
            BRAM_FILTER33_en => BRAM_FILTER33_en,
            BRAM_FILTER33_we => BRAM_FILTER33_we,
            BRAM_FILTER33_rst => BRAM_FILTER33_rst,
            BRAM_FILTER33_clk => BRAM_FILTER33_clk,

            BRAM_FILTER34_addr => BRAM_FILTER34_addr,
            BRAM_FILTER34_din => BRAM_FILTER34_din,
            BRAM_FILTER34_dout => BRAM_FILTER34_dout,
            BRAM_FILTER34_en => BRAM_FILTER34_en,
            BRAM_FILTER34_we => BRAM_FILTER34_we,
            BRAM_FILTER34_rst => BRAM_FILTER34_rst,
            BRAM_FILTER34_clk => BRAM_FILTER34_clk,

            BRAM_FILTER35_addr => BRAM_FILTER35_addr,
            BRAM_FILTER35_din => BRAM_FILTER35_din,
            BRAM_FILTER35_dout => BRAM_FILTER35_dout,
            BRAM_FILTER35_en => BRAM_FILTER35_en,
            BRAM_FILTER35_we => BRAM_FILTER35_we,
            BRAM_FILTER35_rst => BRAM_FILTER35_rst,
            BRAM_FILTER35_clk => BRAM_FILTER35_clk,

            BRAM_FILTER36_addr => BRAM_FILTER36_addr,
            BRAM_FILTER36_din => BRAM_FILTER36_din,
            BRAM_FILTER36_dout => BRAM_FILTER36_dout,
            BRAM_FILTER36_en => BRAM_FILTER36_en,
            BRAM_FILTER36_we => BRAM_FILTER36_we,
            BRAM_FILTER36_rst => BRAM_FILTER36_rst,
            BRAM_FILTER36_clk => BRAM_FILTER36_clk,

            BRAM_FILTER37_addr => BRAM_FILTER37_addr,
            BRAM_FILTER37_din => BRAM_FILTER37_din,
            BRAM_FILTER37_dout => BRAM_FILTER37_dout,
            BRAM_FILTER37_en => BRAM_FILTER37_en,
            BRAM_FILTER37_we => BRAM_FILTER37_we,
            BRAM_FILTER37_rst => BRAM_FILTER37_rst,
            BRAM_FILTER37_clk => BRAM_FILTER37_clk,

            BRAM_FILTER38_addr => BRAM_FILTER38_addr,
            BRAM_FILTER38_din => BRAM_FILTER38_din,
            BRAM_FILTER38_dout => BRAM_FILTER38_dout,
            BRAM_FILTER38_en => BRAM_FILTER38_en,
            BRAM_FILTER38_we => BRAM_FILTER38_we,
            BRAM_FILTER38_rst => BRAM_FILTER38_rst,
            BRAM_FILTER38_clk => BRAM_FILTER38_clk,

            BRAM_FILTER39_addr => BRAM_FILTER39_addr,
            BRAM_FILTER39_din => BRAM_FILTER39_din,
            BRAM_FILTER39_dout => BRAM_FILTER39_dout,
            BRAM_FILTER39_en => BRAM_FILTER39_en,
            BRAM_FILTER39_we => BRAM_FILTER39_we,
            BRAM_FILTER39_rst => BRAM_FILTER39_rst,
            BRAM_FILTER39_clk => BRAM_FILTER39_clk,

            BRAM_FILTER40_addr => BRAM_FILTER40_addr,
            BRAM_FILTER40_din => BRAM_FILTER40_din,
            BRAM_FILTER40_dout => BRAM_FILTER40_dout,
            BRAM_FILTER40_en => BRAM_FILTER40_en,
            BRAM_FILTER40_we => BRAM_FILTER40_we,
            BRAM_FILTER40_rst => BRAM_FILTER40_rst,
            BRAM_FILTER40_clk => BRAM_FILTER40_clk,

            BRAM_FILTER41_addr => BRAM_FILTER41_addr,
            BRAM_FILTER41_din => BRAM_FILTER41_din,
            BRAM_FILTER41_dout => BRAM_FILTER41_dout,
            BRAM_FILTER41_en => BRAM_FILTER41_en,
            BRAM_FILTER41_we => BRAM_FILTER41_we,
            BRAM_FILTER41_rst => BRAM_FILTER41_rst,
            BRAM_FILTER41_clk => BRAM_FILTER41_clk,

            BRAM_FILTER42_addr => BRAM_FILTER42_addr,
            BRAM_FILTER42_din => BRAM_FILTER42_din,
            BRAM_FILTER42_dout => BRAM_FILTER42_dout,
            BRAM_FILTER42_en => BRAM_FILTER42_en,
            BRAM_FILTER42_we => BRAM_FILTER42_we,
            BRAM_FILTER42_rst => BRAM_FILTER42_rst,
            BRAM_FILTER42_clk => BRAM_FILTER42_clk,

            BRAM_FILTER43_addr => BRAM_FILTER43_addr,
            BRAM_FILTER43_din => BRAM_FILTER43_din,
            BRAM_FILTER43_dout => BRAM_FILTER43_dout,
            BRAM_FILTER43_en => BRAM_FILTER43_en,
            BRAM_FILTER43_we => BRAM_FILTER43_we,
            BRAM_FILTER43_rst => BRAM_FILTER43_rst,
            BRAM_FILTER43_clk => BRAM_FILTER43_clk,

            BRAM_FILTER44_addr => BRAM_FILTER44_addr,
            BRAM_FILTER44_din => BRAM_FILTER44_din,
            BRAM_FILTER44_dout => BRAM_FILTER44_dout,
            BRAM_FILTER44_en => BRAM_FILTER44_en,
            BRAM_FILTER44_we => BRAM_FILTER44_we,
            BRAM_FILTER44_rst => BRAM_FILTER44_rst,
            BRAM_FILTER44_clk => BRAM_FILTER44_clk,

            BRAM_FILTER45_addr => BRAM_FILTER45_addr,
            BRAM_FILTER45_din => BRAM_FILTER45_din,
            BRAM_FILTER45_dout => BRAM_FILTER45_dout,
            BRAM_FILTER45_en => BRAM_FILTER45_en,
            BRAM_FILTER45_we => BRAM_FILTER45_we,
            BRAM_FILTER45_rst => BRAM_FILTER45_rst,
            BRAM_FILTER45_clk => BRAM_FILTER45_clk,

            BRAM_FILTER46_addr => BRAM_FILTER46_addr,
            BRAM_FILTER46_din => BRAM_FILTER46_din,
            BRAM_FILTER46_dout => BRAM_FILTER46_dout,
            BRAM_FILTER46_en => BRAM_FILTER46_en,
            BRAM_FILTER46_we => BRAM_FILTER46_we,
            BRAM_FILTER46_rst => BRAM_FILTER46_rst,
            BRAM_FILTER46_clk => BRAM_FILTER46_clk,

            BRAM_FILTER47_addr => BRAM_FILTER47_addr,
            BRAM_FILTER47_din => BRAM_FILTER47_din,
            BRAM_FILTER47_dout => BRAM_FILTER47_dout,
            BRAM_FILTER47_en => BRAM_FILTER47_en,
            BRAM_FILTER47_we => BRAM_FILTER47_we,
            BRAM_FILTER47_rst => BRAM_FILTER47_rst,
            BRAM_FILTER47_clk => BRAM_FILTER47_clk,

            BRAM_FILTER48_addr => BRAM_FILTER48_addr,
            BRAM_FILTER48_din => BRAM_FILTER48_din,
            BRAM_FILTER48_dout => BRAM_FILTER48_dout,
            BRAM_FILTER48_en => BRAM_FILTER48_en,
            BRAM_FILTER48_we => BRAM_FILTER48_we,
            BRAM_FILTER48_rst => BRAM_FILTER48_rst,
            BRAM_FILTER48_clk => BRAM_FILTER48_clk,

            BRAM_FILTER49_addr => BRAM_FILTER49_addr,
            BRAM_FILTER49_din => BRAM_FILTER49_din,
            BRAM_FILTER49_dout => BRAM_FILTER49_dout,
            BRAM_FILTER49_en => BRAM_FILTER49_en,
            BRAM_FILTER49_we => BRAM_FILTER49_we,
            BRAM_FILTER49_rst => BRAM_FILTER49_rst,
            BRAM_FILTER49_clk => BRAM_FILTER49_clk,

            BRAM_FILTER50_addr => BRAM_FILTER50_addr,
            BRAM_FILTER50_din => BRAM_FILTER50_din,
            BRAM_FILTER50_dout => BRAM_FILTER50_dout,
            BRAM_FILTER50_en => BRAM_FILTER50_en,
            BRAM_FILTER50_we => BRAM_FILTER50_we,
            BRAM_FILTER50_rst => BRAM_FILTER50_rst,
            BRAM_FILTER50_clk => BRAM_FILTER50_clk,

            BRAM_FILTER51_addr => BRAM_FILTER51_addr,
            BRAM_FILTER51_din => BRAM_FILTER51_din,
            BRAM_FILTER51_dout => BRAM_FILTER51_dout,
            BRAM_FILTER51_en => BRAM_FILTER51_en,
            BRAM_FILTER51_we => BRAM_FILTER51_we,
            BRAM_FILTER51_rst => BRAM_FILTER51_rst,
            BRAM_FILTER51_clk => BRAM_FILTER51_clk,

            BRAM_FILTER52_addr => BRAM_FILTER52_addr,
            BRAM_FILTER52_din => BRAM_FILTER52_din,
            BRAM_FILTER52_dout => BRAM_FILTER52_dout,
            BRAM_FILTER52_en => BRAM_FILTER52_en,
            BRAM_FILTER52_we => BRAM_FILTER52_we,
            BRAM_FILTER52_rst => BRAM_FILTER52_rst,
            BRAM_FILTER52_clk => BRAM_FILTER52_clk,

            BRAM_FILTER53_addr => BRAM_FILTER53_addr,
            BRAM_FILTER53_din => BRAM_FILTER53_din,
            BRAM_FILTER53_dout => BRAM_FILTER53_dout,
            BRAM_FILTER53_en => BRAM_FILTER53_en,
            BRAM_FILTER53_we => BRAM_FILTER53_we,
            BRAM_FILTER53_rst => BRAM_FILTER53_rst,
            BRAM_FILTER53_clk => BRAM_FILTER53_clk,

            BRAM_FILTER54_addr => BRAM_FILTER54_addr,
            BRAM_FILTER54_din => BRAM_FILTER54_din,
            BRAM_FILTER54_dout => BRAM_FILTER54_dout,
            BRAM_FILTER54_en => BRAM_FILTER54_en,
            BRAM_FILTER54_we => BRAM_FILTER54_we,
            BRAM_FILTER54_rst => BRAM_FILTER54_rst,
            BRAM_FILTER54_clk => BRAM_FILTER54_clk,

            BRAM_FILTER55_addr => BRAM_FILTER55_addr,
            BRAM_FILTER55_din => BRAM_FILTER55_din,
            BRAM_FILTER55_dout => BRAM_FILTER55_dout,
            BRAM_FILTER55_en => BRAM_FILTER55_en,
            BRAM_FILTER55_we => BRAM_FILTER55_we,
            BRAM_FILTER55_rst => BRAM_FILTER55_rst,
            BRAM_FILTER55_clk => BRAM_FILTER55_clk,

            BRAM_FILTER56_addr => BRAM_FILTER56_addr,
            BRAM_FILTER56_din => BRAM_FILTER56_din,
            BRAM_FILTER56_dout => BRAM_FILTER56_dout,
            BRAM_FILTER56_en => BRAM_FILTER56_en,
            BRAM_FILTER56_we => BRAM_FILTER56_we,
            BRAM_FILTER56_rst => BRAM_FILTER56_rst,
            BRAM_FILTER56_clk => BRAM_FILTER56_clk,

            BRAM_FILTER57_addr => BRAM_FILTER57_addr,
            BRAM_FILTER57_din => BRAM_FILTER57_din,
            BRAM_FILTER57_dout => BRAM_FILTER57_dout,
            BRAM_FILTER57_en => BRAM_FILTER57_en,
            BRAM_FILTER57_we => BRAM_FILTER57_we,
            BRAM_FILTER57_rst => BRAM_FILTER57_rst,
            BRAM_FILTER57_clk => BRAM_FILTER57_clk,

            BRAM_FILTER58_addr => BRAM_FILTER58_addr,
            BRAM_FILTER58_din => BRAM_FILTER58_din,
            BRAM_FILTER58_dout => BRAM_FILTER58_dout,
            BRAM_FILTER58_en => BRAM_FILTER58_en,
            BRAM_FILTER58_we => BRAM_FILTER58_we,
            BRAM_FILTER58_rst => BRAM_FILTER58_rst,
            BRAM_FILTER58_clk => BRAM_FILTER58_clk,

            BRAM_FILTER59_addr => BRAM_FILTER59_addr,
            BRAM_FILTER59_din => BRAM_FILTER59_din,
            BRAM_FILTER59_dout => BRAM_FILTER59_dout,
            BRAM_FILTER59_en => BRAM_FILTER59_en,
            BRAM_FILTER59_we => BRAM_FILTER59_we,
            BRAM_FILTER59_rst => BRAM_FILTER59_rst,
            BRAM_FILTER59_clk => BRAM_FILTER59_clk,

            BRAM_FILTER60_addr => BRAM_FILTER60_addr,
            BRAM_FILTER60_din => BRAM_FILTER60_din,
            BRAM_FILTER60_dout => BRAM_FILTER60_dout,
            BRAM_FILTER60_en => BRAM_FILTER60_en,
            BRAM_FILTER60_we => BRAM_FILTER60_we,
            BRAM_FILTER60_rst => BRAM_FILTER60_rst,
            BRAM_FILTER60_clk => BRAM_FILTER60_clk,

            BRAM_FILTER61_addr => BRAM_FILTER61_addr,
            BRAM_FILTER61_din => BRAM_FILTER61_din,
            BRAM_FILTER61_dout => BRAM_FILTER61_dout,
            BRAM_FILTER61_en => BRAM_FILTER61_en,
            BRAM_FILTER61_we => BRAM_FILTER61_we,
            BRAM_FILTER61_rst => BRAM_FILTER61_rst,
            BRAM_FILTER61_clk => BRAM_FILTER61_clk,

            BRAM_FILTER62_addr => BRAM_FILTER62_addr,
            BRAM_FILTER62_din => BRAM_FILTER62_din,
            BRAM_FILTER62_dout => BRAM_FILTER62_dout,
            BRAM_FILTER62_en => BRAM_FILTER62_en,
            BRAM_FILTER62_we => BRAM_FILTER62_we,
            BRAM_FILTER62_rst => BRAM_FILTER62_rst,
            BRAM_FILTER62_clk => BRAM_FILTER62_clk,

            BRAM_FILTER63_addr => BRAM_FILTER63_addr,
            BRAM_FILTER63_din => BRAM_FILTER63_din,
            BRAM_FILTER63_dout => BRAM_FILTER63_dout,
            BRAM_FILTER63_en => BRAM_FILTER63_en,
            BRAM_FILTER63_we => BRAM_FILTER63_we,
            BRAM_FILTER63_rst => BRAM_FILTER63_rst,
            BRAM_FILTER63_clk => BRAM_FILTER63_clk,

            M_AXIS_MAC00_TREADY => s_mac00_s_axis_tready,
            M_AXIS_MAC00_TDATA => s_mac00_s_axis_tdata,
            M_AXIS_MAC00_TLAST => s_mac00_s_axis_tlast,
            M_AXIS_MAC00_TVALID => s_mac00_s_axis_tvalid,

            M_AXIS_MAC01_TREADY => s_mac01_s_axis_tready,
            M_AXIS_MAC01_TDATA => s_mac01_s_axis_tdata,
            M_AXIS_MAC01_TLAST => s_mac01_s_axis_tlast,
            M_AXIS_MAC01_TVALID => s_mac01_s_axis_tvalid,

            M_AXIS_MAC02_TREADY => s_mac02_s_axis_tready,
            M_AXIS_MAC02_TDATA => s_mac02_s_axis_tdata,
            M_AXIS_MAC02_TLAST => s_mac02_s_axis_tlast,
            M_AXIS_MAC02_TVALID => s_mac02_s_axis_tvalid,

            M_AXIS_MAC03_TREADY => s_mac03_s_axis_tready,
            M_AXIS_MAC03_TDATA => s_mac03_s_axis_tdata,
            M_AXIS_MAC03_TLAST => s_mac03_s_axis_tlast,
            M_AXIS_MAC03_TVALID => s_mac03_s_axis_tvalid,

            M_AXIS_MAC04_TREADY => s_mac04_s_axis_tready,
            M_AXIS_MAC04_TDATA => s_mac04_s_axis_tdata,
            M_AXIS_MAC04_TLAST => s_mac04_s_axis_tlast,
            M_AXIS_MAC04_TVALID => s_mac04_s_axis_tvalid,

            M_AXIS_MAC05_TREADY => s_mac05_s_axis_tready,
            M_AXIS_MAC05_TDATA => s_mac05_s_axis_tdata,
            M_AXIS_MAC05_TLAST => s_mac05_s_axis_tlast,
            M_AXIS_MAC05_TVALID => s_mac05_s_axis_tvalid,

            M_AXIS_MAC06_TREADY => s_mac06_s_axis_tready,
            M_AXIS_MAC06_TDATA => s_mac06_s_axis_tdata,
            M_AXIS_MAC06_TLAST => s_mac06_s_axis_tlast,
            M_AXIS_MAC06_TVALID => s_mac06_s_axis_tvalid,

            M_AXIS_MAC07_TREADY => s_mac07_s_axis_tready,
            M_AXIS_MAC07_TDATA => s_mac07_s_axis_tdata,
            M_AXIS_MAC07_TLAST => s_mac07_s_axis_tlast,
            M_AXIS_MAC07_TVALID => s_mac07_s_axis_tvalid,

            M_AXIS_MAC08_TREADY => s_mac08_s_axis_tready,
            M_AXIS_MAC08_TDATA => s_mac08_s_axis_tdata,
            M_AXIS_MAC08_TLAST => s_mac08_s_axis_tlast,
            M_AXIS_MAC08_TVALID => s_mac08_s_axis_tvalid,

            M_AXIS_MAC09_TREADY => s_mac09_s_axis_tready,
            M_AXIS_MAC09_TDATA => s_mac09_s_axis_tdata,
            M_AXIS_MAC09_TLAST => s_mac09_s_axis_tlast,
            M_AXIS_MAC09_TVALID => s_mac09_s_axis_tvalid,

            M_AXIS_MAC10_TREADY => s_mac10_s_axis_tready,
            M_AXIS_MAC10_TDATA => s_mac10_s_axis_tdata,
            M_AXIS_MAC10_TLAST => s_mac10_s_axis_tlast,
            M_AXIS_MAC10_TVALID => s_mac10_s_axis_tvalid,

            M_AXIS_MAC11_TREADY => s_mac11_s_axis_tready,
            M_AXIS_MAC11_TDATA => s_mac11_s_axis_tdata,
            M_AXIS_MAC11_TLAST => s_mac11_s_axis_tlast,
            M_AXIS_MAC11_TVALID => s_mac11_s_axis_tvalid,

            M_AXIS_MAC12_TREADY => s_mac12_s_axis_tready,
            M_AXIS_MAC12_TDATA => s_mac12_s_axis_tdata,
            M_AXIS_MAC12_TLAST => s_mac12_s_axis_tlast,
            M_AXIS_MAC12_TVALID => s_mac12_s_axis_tvalid,

            M_AXIS_MAC13_TREADY => s_mac13_s_axis_tready,
            M_AXIS_MAC13_TDATA => s_mac13_s_axis_tdata,
            M_AXIS_MAC13_TLAST => s_mac13_s_axis_tlast,
            M_AXIS_MAC13_TVALID => s_mac13_s_axis_tvalid,

            M_AXIS_MAC14_TREADY => s_mac14_s_axis_tready,
            M_AXIS_MAC14_TDATA => s_mac14_s_axis_tdata,
            M_AXIS_MAC14_TLAST => s_mac14_s_axis_tlast,
            M_AXIS_MAC14_TVALID => s_mac14_s_axis_tvalid,

            M_AXIS_MAC15_TREADY => s_mac15_s_axis_tready,
            M_AXIS_MAC15_TDATA => s_mac15_s_axis_tdata,
            M_AXIS_MAC15_TLAST => s_mac15_s_axis_tlast,
            M_AXIS_MAC15_TVALID => s_mac15_s_axis_tvalid,

            M_AXIS_MAC16_TREADY => s_mac16_s_axis_tready,
            M_AXIS_MAC16_TDATA => s_mac16_s_axis_tdata,
            M_AXIS_MAC16_TLAST => s_mac16_s_axis_tlast,
            M_AXIS_MAC16_TVALID => s_mac16_s_axis_tvalid,

            M_AXIS_MAC17_TREADY => s_mac17_s_axis_tready,
            M_AXIS_MAC17_TDATA => s_mac17_s_axis_tdata,
            M_AXIS_MAC17_TLAST => s_mac17_s_axis_tlast,
            M_AXIS_MAC17_TVALID => s_mac17_s_axis_tvalid,

            M_AXIS_MAC18_TREADY => s_mac18_s_axis_tready,
            M_AXIS_MAC18_TDATA => s_mac18_s_axis_tdata,
            M_AXIS_MAC18_TLAST => s_mac18_s_axis_tlast,
            M_AXIS_MAC18_TVALID => s_mac18_s_axis_tvalid,

            M_AXIS_MAC19_TREADY => s_mac19_s_axis_tready,
            M_AXIS_MAC19_TDATA => s_mac19_s_axis_tdata,
            M_AXIS_MAC19_TLAST => s_mac19_s_axis_tlast,
            M_AXIS_MAC19_TVALID => s_mac19_s_axis_tvalid,

            M_AXIS_MAC20_TREADY => s_mac20_s_axis_tready,
            M_AXIS_MAC20_TDATA => s_mac20_s_axis_tdata,
            M_AXIS_MAC20_TLAST => s_mac20_s_axis_tlast,
            M_AXIS_MAC20_TVALID => s_mac20_s_axis_tvalid,

            M_AXIS_MAC21_TREADY => s_mac21_s_axis_tready,
            M_AXIS_MAC21_TDATA => s_mac21_s_axis_tdata,
            M_AXIS_MAC21_TLAST => s_mac21_s_axis_tlast,
            M_AXIS_MAC21_TVALID => s_mac21_s_axis_tvalid,

            M_AXIS_MAC22_TREADY => s_mac22_s_axis_tready,
            M_AXIS_MAC22_TDATA => s_mac22_s_axis_tdata,
            M_AXIS_MAC22_TLAST => s_mac22_s_axis_tlast,
            M_AXIS_MAC22_TVALID => s_mac22_s_axis_tvalid,

            M_AXIS_MAC23_TREADY => s_mac23_s_axis_tready,
            M_AXIS_MAC23_TDATA => s_mac23_s_axis_tdata,
            M_AXIS_MAC23_TLAST => s_mac23_s_axis_tlast,
            M_AXIS_MAC23_TVALID => s_mac23_s_axis_tvalid,

            M_AXIS_MAC24_TREADY => s_mac24_s_axis_tready,
            M_AXIS_MAC24_TDATA => s_mac24_s_axis_tdata,
            M_AXIS_MAC24_TLAST => s_mac24_s_axis_tlast,
            M_AXIS_MAC24_TVALID => s_mac24_s_axis_tvalid,

            M_AXIS_MAC25_TREADY => s_mac25_s_axis_tready,
            M_AXIS_MAC25_TDATA => s_mac25_s_axis_tdata,
            M_AXIS_MAC25_TLAST => s_mac25_s_axis_tlast,
            M_AXIS_MAC25_TVALID => s_mac25_s_axis_tvalid,

            M_AXIS_MAC26_TREADY => s_mac26_s_axis_tready,
            M_AXIS_MAC26_TDATA => s_mac26_s_axis_tdata,
            M_AXIS_MAC26_TLAST => s_mac26_s_axis_tlast,
            M_AXIS_MAC26_TVALID => s_mac26_s_axis_tvalid,

            M_AXIS_MAC27_TREADY => s_mac27_s_axis_tready,
            M_AXIS_MAC27_TDATA => s_mac27_s_axis_tdata,
            M_AXIS_MAC27_TLAST => s_mac27_s_axis_tlast,
            M_AXIS_MAC27_TVALID => s_mac27_s_axis_tvalid,

            M_AXIS_MAC28_TREADY => s_mac28_s_axis_tready,
            M_AXIS_MAC28_TDATA => s_mac28_s_axis_tdata,
            M_AXIS_MAC28_TLAST => s_mac28_s_axis_tlast,
            M_AXIS_MAC28_TVALID => s_mac28_s_axis_tvalid,

            M_AXIS_MAC29_TREADY => s_mac29_s_axis_tready,
            M_AXIS_MAC29_TDATA => s_mac29_s_axis_tdata,
            M_AXIS_MAC29_TLAST => s_mac29_s_axis_tlast,
            M_AXIS_MAC29_TVALID => s_mac29_s_axis_tvalid,

            M_AXIS_MAC30_TREADY => s_mac30_s_axis_tready,
            M_AXIS_MAC30_TDATA => s_mac30_s_axis_tdata,
            M_AXIS_MAC30_TLAST => s_mac30_s_axis_tlast,
            M_AXIS_MAC30_TVALID => s_mac30_s_axis_tvalid,

            M_AXIS_MAC31_TREADY => s_mac31_s_axis_tready,
            M_AXIS_MAC31_TDATA => s_mac31_s_axis_tdata,
            M_AXIS_MAC31_TLAST => s_mac31_s_axis_tlast,
            M_AXIS_MAC31_TVALID => s_mac31_s_axis_tvalid,

            M_AXIS_MAC32_TREADY => s_mac32_s_axis_tready,
            M_AXIS_MAC32_TDATA => s_mac32_s_axis_tdata,
            M_AXIS_MAC32_TLAST => s_mac32_s_axis_tlast,
            M_AXIS_MAC32_TVALID => s_mac32_s_axis_tvalid,

            M_AXIS_MAC33_TREADY => s_mac33_s_axis_tready,
            M_AXIS_MAC33_TDATA => s_mac33_s_axis_tdata,
            M_AXIS_MAC33_TLAST => s_mac33_s_axis_tlast,
            M_AXIS_MAC33_TVALID => s_mac33_s_axis_tvalid,

            M_AXIS_MAC34_TREADY => s_mac34_s_axis_tready,
            M_AXIS_MAC34_TDATA => s_mac34_s_axis_tdata,
            M_AXIS_MAC34_TLAST => s_mac34_s_axis_tlast,
            M_AXIS_MAC34_TVALID => s_mac34_s_axis_tvalid,

            M_AXIS_MAC35_TREADY => s_mac35_s_axis_tready,
            M_AXIS_MAC35_TDATA => s_mac35_s_axis_tdata,
            M_AXIS_MAC35_TLAST => s_mac35_s_axis_tlast,
            M_AXIS_MAC35_TVALID => s_mac35_s_axis_tvalid,

            M_AXIS_MAC36_TREADY => s_mac36_s_axis_tready,
            M_AXIS_MAC36_TDATA => s_mac36_s_axis_tdata,
            M_AXIS_MAC36_TLAST => s_mac36_s_axis_tlast,
            M_AXIS_MAC36_TVALID => s_mac36_s_axis_tvalid,

            M_AXIS_MAC37_TREADY => s_mac37_s_axis_tready,
            M_AXIS_MAC37_TDATA => s_mac37_s_axis_tdata,
            M_AXIS_MAC37_TLAST => s_mac37_s_axis_tlast,
            M_AXIS_MAC37_TVALID => s_mac37_s_axis_tvalid,

            M_AXIS_MAC38_TREADY => s_mac38_s_axis_tready,
            M_AXIS_MAC38_TDATA => s_mac38_s_axis_tdata,
            M_AXIS_MAC38_TLAST => s_mac38_s_axis_tlast,
            M_AXIS_MAC38_TVALID => s_mac38_s_axis_tvalid,

            M_AXIS_MAC39_TREADY => s_mac39_s_axis_tready,
            M_AXIS_MAC39_TDATA => s_mac39_s_axis_tdata,
            M_AXIS_MAC39_TLAST => s_mac39_s_axis_tlast,
            M_AXIS_MAC39_TVALID => s_mac39_s_axis_tvalid,

            M_AXIS_MAC40_TREADY => s_mac40_s_axis_tready,
            M_AXIS_MAC40_TDATA => s_mac40_s_axis_tdata,
            M_AXIS_MAC40_TLAST => s_mac40_s_axis_tlast,
            M_AXIS_MAC40_TVALID => s_mac40_s_axis_tvalid,

            M_AXIS_MAC41_TREADY => s_mac41_s_axis_tready,
            M_AXIS_MAC41_TDATA => s_mac41_s_axis_tdata,
            M_AXIS_MAC41_TLAST => s_mac41_s_axis_tlast,
            M_AXIS_MAC41_TVALID => s_mac41_s_axis_tvalid,

            M_AXIS_MAC42_TREADY => s_mac42_s_axis_tready,
            M_AXIS_MAC42_TDATA => s_mac42_s_axis_tdata,
            M_AXIS_MAC42_TLAST => s_mac42_s_axis_tlast,
            M_AXIS_MAC42_TVALID => s_mac42_s_axis_tvalid,

            M_AXIS_MAC43_TREADY => s_mac43_s_axis_tready,
            M_AXIS_MAC43_TDATA => s_mac43_s_axis_tdata,
            M_AXIS_MAC43_TLAST => s_mac43_s_axis_tlast,
            M_AXIS_MAC43_TVALID => s_mac43_s_axis_tvalid,

            M_AXIS_MAC44_TREADY => s_mac44_s_axis_tready,
            M_AXIS_MAC44_TDATA => s_mac44_s_axis_tdata,
            M_AXIS_MAC44_TLAST => s_mac44_s_axis_tlast,
            M_AXIS_MAC44_TVALID => s_mac44_s_axis_tvalid,

            M_AXIS_MAC45_TREADY => s_mac45_s_axis_tready,
            M_AXIS_MAC45_TDATA => s_mac45_s_axis_tdata,
            M_AXIS_MAC45_TLAST => s_mac45_s_axis_tlast,
            M_AXIS_MAC45_TVALID => s_mac45_s_axis_tvalid,

            M_AXIS_MAC46_TREADY => s_mac46_s_axis_tready,
            M_AXIS_MAC46_TDATA => s_mac46_s_axis_tdata,
            M_AXIS_MAC46_TLAST => s_mac46_s_axis_tlast,
            M_AXIS_MAC46_TVALID => s_mac46_s_axis_tvalid,

            M_AXIS_MAC47_TREADY => s_mac47_s_axis_tready,
            M_AXIS_MAC47_TDATA => s_mac47_s_axis_tdata,
            M_AXIS_MAC47_TLAST => s_mac47_s_axis_tlast,
            M_AXIS_MAC47_TVALID => s_mac47_s_axis_tvalid,

            M_AXIS_MAC48_TREADY => s_mac48_s_axis_tready,
            M_AXIS_MAC48_TDATA => s_mac48_s_axis_tdata,
            M_AXIS_MAC48_TLAST => s_mac48_s_axis_tlast,
            M_AXIS_MAC48_TVALID => s_mac48_s_axis_tvalid,

            M_AXIS_MAC49_TREADY => s_mac49_s_axis_tready,
            M_AXIS_MAC49_TDATA => s_mac49_s_axis_tdata,
            M_AXIS_MAC49_TLAST => s_mac49_s_axis_tlast,
            M_AXIS_MAC49_TVALID => s_mac49_s_axis_tvalid,

            M_AXIS_MAC50_TREADY => s_mac50_s_axis_tready,
            M_AXIS_MAC50_TDATA => s_mac50_s_axis_tdata,
            M_AXIS_MAC50_TLAST => s_mac50_s_axis_tlast,
            M_AXIS_MAC50_TVALID => s_mac50_s_axis_tvalid,

            M_AXIS_MAC51_TREADY => s_mac51_s_axis_tready,
            M_AXIS_MAC51_TDATA => s_mac51_s_axis_tdata,
            M_AXIS_MAC51_TLAST => s_mac51_s_axis_tlast,
            M_AXIS_MAC51_TVALID => s_mac51_s_axis_tvalid,

            M_AXIS_MAC52_TREADY => s_mac52_s_axis_tready,
            M_AXIS_MAC52_TDATA => s_mac52_s_axis_tdata,
            M_AXIS_MAC52_TLAST => s_mac52_s_axis_tlast,
            M_AXIS_MAC52_TVALID => s_mac52_s_axis_tvalid,

            M_AXIS_MAC53_TREADY => s_mac53_s_axis_tready,
            M_AXIS_MAC53_TDATA => s_mac53_s_axis_tdata,
            M_AXIS_MAC53_TLAST => s_mac53_s_axis_tlast,
            M_AXIS_MAC53_TVALID => s_mac53_s_axis_tvalid,

            M_AXIS_MAC54_TREADY => s_mac54_s_axis_tready,
            M_AXIS_MAC54_TDATA => s_mac54_s_axis_tdata,
            M_AXIS_MAC54_TLAST => s_mac54_s_axis_tlast,
            M_AXIS_MAC54_TVALID => s_mac54_s_axis_tvalid,

            M_AXIS_MAC55_TREADY => s_mac55_s_axis_tready,
            M_AXIS_MAC55_TDATA => s_mac55_s_axis_tdata,
            M_AXIS_MAC55_TLAST => s_mac55_s_axis_tlast,
            M_AXIS_MAC55_TVALID => s_mac55_s_axis_tvalid,

            M_AXIS_MAC56_TREADY => s_mac56_s_axis_tready,
            M_AXIS_MAC56_TDATA => s_mac56_s_axis_tdata,
            M_AXIS_MAC56_TLAST => s_mac56_s_axis_tlast,
            M_AXIS_MAC56_TVALID => s_mac56_s_axis_tvalid,

            M_AXIS_MAC57_TREADY => s_mac57_s_axis_tready,
            M_AXIS_MAC57_TDATA => s_mac57_s_axis_tdata,
            M_AXIS_MAC57_TLAST => s_mac57_s_axis_tlast,
            M_AXIS_MAC57_TVALID => s_mac57_s_axis_tvalid,

            M_AXIS_MAC58_TREADY => s_mac58_s_axis_tready,
            M_AXIS_MAC58_TDATA => s_mac58_s_axis_tdata,
            M_AXIS_MAC58_TLAST => s_mac58_s_axis_tlast,
            M_AXIS_MAC58_TVALID => s_mac58_s_axis_tvalid,

            M_AXIS_MAC59_TREADY => s_mac59_s_axis_tready,
            M_AXIS_MAC59_TDATA => s_mac59_s_axis_tdata,
            M_AXIS_MAC59_TLAST => s_mac59_s_axis_tlast,
            M_AXIS_MAC59_TVALID => s_mac59_s_axis_tvalid,

            M_AXIS_MAC60_TREADY => s_mac60_s_axis_tready,
            M_AXIS_MAC60_TDATA => s_mac60_s_axis_tdata,
            M_AXIS_MAC60_TLAST => s_mac60_s_axis_tlast,
            M_AXIS_MAC60_TVALID => s_mac60_s_axis_tvalid,

            M_AXIS_MAC61_TREADY => s_mac61_s_axis_tready,
            M_AXIS_MAC61_TDATA => s_mac61_s_axis_tdata,
            M_AXIS_MAC61_TLAST => s_mac61_s_axis_tlast,
            M_AXIS_MAC61_TVALID => s_mac61_s_axis_tvalid,

            M_AXIS_MAC62_TREADY => s_mac62_s_axis_tready,
            M_AXIS_MAC62_TDATA => s_mac62_s_axis_tdata,
            M_AXIS_MAC62_TLAST => s_mac62_s_axis_tlast,
            M_AXIS_MAC62_TVALID => s_mac62_s_axis_tvalid,

            M_AXIS_MAC63_TREADY => s_mac63_s_axis_tready,
            M_AXIS_MAC63_TDATA => s_mac63_s_axis_tdata,
            M_AXIS_MAC63_TLAST => s_mac63_s_axis_tlast,
            M_AXIS_MAC63_TVALID => s_mac63_s_axis_tvalid,

            rst => rst,
            clk => clk
        );



    dsp_mac_00 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,
            
            M_AXIS_tdata => s_mac00_m_axis_tdata,
            M_AXIS_tlast => s_mac00_m_axis_tlast,
            M_AXIS_tready => s_mac00_m_axis_tready,
            M_AXIS_tvalid => s_mac00_m_axis_tvalid,
            
            S_AXIS_tdata => s_mac00_s_axis_tdata,
            S_AXIS_tlast => s_mac00_s_axis_tlast,
            S_AXIS_tready => s_mac00_s_axis_tready,
            S_AXIS_tvalid => s_mac00_s_axis_tvalid,
            
            bias => mac00_bias
      );

    dsp_mac_01 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,
            
            M_AXIS_tdata => s_mac01_m_axis_tdata,
            M_AXIS_tlast => s_mac01_m_axis_tlast,
            M_AXIS_tready => s_mac01_m_axis_tready,
            M_AXIS_tvalid => s_mac01_m_axis_tvalid,
            
            S_AXIS_tdata => s_mac01_s_axis_tdata,
            S_AXIS_tlast => s_mac01_s_axis_tlast,
            S_AXIS_tready => s_mac01_s_axis_tready,
            S_AXIS_tvalid => s_mac01_s_axis_tvalid,
            
            bias => mac01_bias
      );

    dsp_mac_02 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,
            
            M_AXIS_tdata => s_mac02_m_axis_tdata,
            M_AXIS_tlast => s_mac02_m_axis_tlast,
            M_AXIS_tready => s_mac02_m_axis_tready,
            M_AXIS_tvalid => s_mac02_m_axis_tvalid,
            
            S_AXIS_tdata => s_mac02_s_axis_tdata,
            S_AXIS_tlast => s_mac02_s_axis_tlast,
            S_AXIS_tready => s_mac02_s_axis_tready,
            S_AXIS_tvalid => s_mac02_s_axis_tvalid,
            
            bias => mac02_bias
      );



    dsp_mac_03 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,
            
            M_AXIS_tdata => s_mac03_m_axis_tdata,
            M_AXIS_tlast => s_mac03_m_axis_tlast,
            M_AXIS_tready => s_mac03_m_axis_tready,
            M_AXIS_tvalid => s_mac03_m_axis_tvalid,
            
            S_AXIS_tdata => s_mac03_s_axis_tdata,
            S_AXIS_tlast => s_mac03_s_axis_tlast,
            S_AXIS_tready => s_mac03_s_axis_tready,
            S_AXIS_tvalid => s_mac03_s_axis_tvalid,
            
            bias => mac03_bias
      );


    -- MACs 4-63
    dsp_mac_04 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac04_m_axis_tdata,
            M_AXIS_tlast => s_mac04_m_axis_tlast,
            M_AXIS_tready => s_mac04_m_axis_tready,
            M_AXIS_tvalid => s_mac04_m_axis_tvalid,

            S_AXIS_tdata => s_mac04_s_axis_tdata,
            S_AXIS_tlast => s_mac04_s_axis_tlast,
            S_AXIS_tready => s_mac04_s_axis_tready,
            S_AXIS_tvalid => s_mac04_s_axis_tvalid,

            bias => mac04_bias
      );

    dsp_mac_05 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac05_m_axis_tdata,
            M_AXIS_tlast => s_mac05_m_axis_tlast,
            M_AXIS_tready => s_mac05_m_axis_tready,
            M_AXIS_tvalid => s_mac05_m_axis_tvalid,

            S_AXIS_tdata => s_mac05_s_axis_tdata,
            S_AXIS_tlast => s_mac05_s_axis_tlast,
            S_AXIS_tready => s_mac05_s_axis_tready,
            S_AXIS_tvalid => s_mac05_s_axis_tvalid,

            bias => mac05_bias
      );

    dsp_mac_06 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac06_m_axis_tdata,
            M_AXIS_tlast => s_mac06_m_axis_tlast,
            M_AXIS_tready => s_mac06_m_axis_tready,
            M_AXIS_tvalid => s_mac06_m_axis_tvalid,

            S_AXIS_tdata => s_mac06_s_axis_tdata,
            S_AXIS_tlast => s_mac06_s_axis_tlast,
            S_AXIS_tready => s_mac06_s_axis_tready,
            S_AXIS_tvalid => s_mac06_s_axis_tvalid,

            bias => mac06_bias
      );

    dsp_mac_07 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac07_m_axis_tdata,
            M_AXIS_tlast => s_mac07_m_axis_tlast,
            M_AXIS_tready => s_mac07_m_axis_tready,
            M_AXIS_tvalid => s_mac07_m_axis_tvalid,

            S_AXIS_tdata => s_mac07_s_axis_tdata,
            S_AXIS_tlast => s_mac07_s_axis_tlast,
            S_AXIS_tready => s_mac07_s_axis_tready,
            S_AXIS_tvalid => s_mac07_s_axis_tvalid,

            bias => mac07_bias
      );

    dsp_mac_08 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac08_m_axis_tdata,
            M_AXIS_tlast => s_mac08_m_axis_tlast,
            M_AXIS_tready => s_mac08_m_axis_tready,
            M_AXIS_tvalid => s_mac08_m_axis_tvalid,

            S_AXIS_tdata => s_mac08_s_axis_tdata,
            S_AXIS_tlast => s_mac08_s_axis_tlast,
            S_AXIS_tready => s_mac08_s_axis_tready,
            S_AXIS_tvalid => s_mac08_s_axis_tvalid,

            bias => mac08_bias
      );

    dsp_mac_09 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac09_m_axis_tdata,
            M_AXIS_tlast => s_mac09_m_axis_tlast,
            M_AXIS_tready => s_mac09_m_axis_tready,
            M_AXIS_tvalid => s_mac09_m_axis_tvalid,

            S_AXIS_tdata => s_mac09_s_axis_tdata,
            S_AXIS_tlast => s_mac09_s_axis_tlast,
            S_AXIS_tready => s_mac09_s_axis_tready,
            S_AXIS_tvalid => s_mac09_s_axis_tvalid,

            bias => mac09_bias
      );

    dsp_mac_10 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac10_m_axis_tdata,
            M_AXIS_tlast => s_mac10_m_axis_tlast,
            M_AXIS_tready => s_mac10_m_axis_tready,
            M_AXIS_tvalid => s_mac10_m_axis_tvalid,

            S_AXIS_tdata => s_mac10_s_axis_tdata,
            S_AXIS_tlast => s_mac10_s_axis_tlast,
            S_AXIS_tready => s_mac10_s_axis_tready,
            S_AXIS_tvalid => s_mac10_s_axis_tvalid,

            bias => mac10_bias
      );

    dsp_mac_11 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac11_m_axis_tdata,
            M_AXIS_tlast => s_mac11_m_axis_tlast,
            M_AXIS_tready => s_mac11_m_axis_tready,
            M_AXIS_tvalid => s_mac11_m_axis_tvalid,

            S_AXIS_tdata => s_mac11_s_axis_tdata,
            S_AXIS_tlast => s_mac11_s_axis_tlast,
            S_AXIS_tready => s_mac11_s_axis_tready,
            S_AXIS_tvalid => s_mac11_s_axis_tvalid,

            bias => mac11_bias
      );

    dsp_mac_12 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac12_m_axis_tdata,
            M_AXIS_tlast => s_mac12_m_axis_tlast,
            M_AXIS_tready => s_mac12_m_axis_tready,
            M_AXIS_tvalid => s_mac12_m_axis_tvalid,

            S_AXIS_tdata => s_mac12_s_axis_tdata,
            S_AXIS_tlast => s_mac12_s_axis_tlast,
            S_AXIS_tready => s_mac12_s_axis_tready,
            S_AXIS_tvalid => s_mac12_s_axis_tvalid,

            bias => mac12_bias
      );

    dsp_mac_13 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac13_m_axis_tdata,
            M_AXIS_tlast => s_mac13_m_axis_tlast,
            M_AXIS_tready => s_mac13_m_axis_tready,
            M_AXIS_tvalid => s_mac13_m_axis_tvalid,

            S_AXIS_tdata => s_mac13_s_axis_tdata,
            S_AXIS_tlast => s_mac13_s_axis_tlast,
            S_AXIS_tready => s_mac13_s_axis_tready,
            S_AXIS_tvalid => s_mac13_s_axis_tvalid,

            bias => mac13_bias
      );

    dsp_mac_14 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac14_m_axis_tdata,
            M_AXIS_tlast => s_mac14_m_axis_tlast,
            M_AXIS_tready => s_mac14_m_axis_tready,
            M_AXIS_tvalid => s_mac14_m_axis_tvalid,

            S_AXIS_tdata => s_mac14_s_axis_tdata,
            S_AXIS_tlast => s_mac14_s_axis_tlast,
            S_AXIS_tready => s_mac14_s_axis_tready,
            S_AXIS_tvalid => s_mac14_s_axis_tvalid,

            bias => mac14_bias
      );

    dsp_mac_15 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac15_m_axis_tdata,
            M_AXIS_tlast => s_mac15_m_axis_tlast,
            M_AXIS_tready => s_mac15_m_axis_tready,
            M_AXIS_tvalid => s_mac15_m_axis_tvalid,

            S_AXIS_tdata => s_mac15_s_axis_tdata,
            S_AXIS_tlast => s_mac15_s_axis_tlast,
            S_AXIS_tready => s_mac15_s_axis_tready,
            S_AXIS_tvalid => s_mac15_s_axis_tvalid,

            bias => mac15_bias
      );

    dsp_mac_16 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac16_m_axis_tdata,
            M_AXIS_tlast => s_mac16_m_axis_tlast,
            M_AXIS_tready => s_mac16_m_axis_tready,
            M_AXIS_tvalid => s_mac16_m_axis_tvalid,

            S_AXIS_tdata => s_mac16_s_axis_tdata,
            S_AXIS_tlast => s_mac16_s_axis_tlast,
            S_AXIS_tready => s_mac16_s_axis_tready,
            S_AXIS_tvalid => s_mac16_s_axis_tvalid,

            bias => mac16_bias
      );

    dsp_mac_17 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac17_m_axis_tdata,
            M_AXIS_tlast => s_mac17_m_axis_tlast,
            M_AXIS_tready => s_mac17_m_axis_tready,
            M_AXIS_tvalid => s_mac17_m_axis_tvalid,

            S_AXIS_tdata => s_mac17_s_axis_tdata,
            S_AXIS_tlast => s_mac17_s_axis_tlast,
            S_AXIS_tready => s_mac17_s_axis_tready,
            S_AXIS_tvalid => s_mac17_s_axis_tvalid,

            bias => mac17_bias
      );

    dsp_mac_18 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac18_m_axis_tdata,
            M_AXIS_tlast => s_mac18_m_axis_tlast,
            M_AXIS_tready => s_mac18_m_axis_tready,
            M_AXIS_tvalid => s_mac18_m_axis_tvalid,

            S_AXIS_tdata => s_mac18_s_axis_tdata,
            S_AXIS_tlast => s_mac18_s_axis_tlast,
            S_AXIS_tready => s_mac18_s_axis_tready,
            S_AXIS_tvalid => s_mac18_s_axis_tvalid,

            bias => mac18_bias
      );

    dsp_mac_19 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac19_m_axis_tdata,
            M_AXIS_tlast => s_mac19_m_axis_tlast,
            M_AXIS_tready => s_mac19_m_axis_tready,
            M_AXIS_tvalid => s_mac19_m_axis_tvalid,

            S_AXIS_tdata => s_mac19_s_axis_tdata,
            S_AXIS_tlast => s_mac19_s_axis_tlast,
            S_AXIS_tready => s_mac19_s_axis_tready,
            S_AXIS_tvalid => s_mac19_s_axis_tvalid,

            bias => mac19_bias
      );

    dsp_mac_20 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac20_m_axis_tdata,
            M_AXIS_tlast => s_mac20_m_axis_tlast,
            M_AXIS_tready => s_mac20_m_axis_tready,
            M_AXIS_tvalid => s_mac20_m_axis_tvalid,

            S_AXIS_tdata => s_mac20_s_axis_tdata,
            S_AXIS_tlast => s_mac20_s_axis_tlast,
            S_AXIS_tready => s_mac20_s_axis_tready,
            S_AXIS_tvalid => s_mac20_s_axis_tvalid,

            bias => mac20_bias
      );

    dsp_mac_21 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac21_m_axis_tdata,
            M_AXIS_tlast => s_mac21_m_axis_tlast,
            M_AXIS_tready => s_mac21_m_axis_tready,
            M_AXIS_tvalid => s_mac21_m_axis_tvalid,

            S_AXIS_tdata => s_mac21_s_axis_tdata,
            S_AXIS_tlast => s_mac21_s_axis_tlast,
            S_AXIS_tready => s_mac21_s_axis_tready,
            S_AXIS_tvalid => s_mac21_s_axis_tvalid,

            bias => mac21_bias
      );

    dsp_mac_22 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac22_m_axis_tdata,
            M_AXIS_tlast => s_mac22_m_axis_tlast,
            M_AXIS_tready => s_mac22_m_axis_tready,
            M_AXIS_tvalid => s_mac22_m_axis_tvalid,

            S_AXIS_tdata => s_mac22_s_axis_tdata,
            S_AXIS_tlast => s_mac22_s_axis_tlast,
            S_AXIS_tready => s_mac22_s_axis_tready,
            S_AXIS_tvalid => s_mac22_s_axis_tvalid,

            bias => mac22_bias
      );

    dsp_mac_23 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac23_m_axis_tdata,
            M_AXIS_tlast => s_mac23_m_axis_tlast,
            M_AXIS_tready => s_mac23_m_axis_tready,
            M_AXIS_tvalid => s_mac23_m_axis_tvalid,

            S_AXIS_tdata => s_mac23_s_axis_tdata,
            S_AXIS_tlast => s_mac23_s_axis_tlast,
            S_AXIS_tready => s_mac23_s_axis_tready,
            S_AXIS_tvalid => s_mac23_s_axis_tvalid,

            bias => mac23_bias
      );

    dsp_mac_24 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac24_m_axis_tdata,
            M_AXIS_tlast => s_mac24_m_axis_tlast,
            M_AXIS_tready => s_mac24_m_axis_tready,
            M_AXIS_tvalid => s_mac24_m_axis_tvalid,

            S_AXIS_tdata => s_mac24_s_axis_tdata,
            S_AXIS_tlast => s_mac24_s_axis_tlast,
            S_AXIS_tready => s_mac24_s_axis_tready,
            S_AXIS_tvalid => s_mac24_s_axis_tvalid,

            bias => mac24_bias
      );

    dsp_mac_25 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac25_m_axis_tdata,
            M_AXIS_tlast => s_mac25_m_axis_tlast,
            M_AXIS_tready => s_mac25_m_axis_tready,
            M_AXIS_tvalid => s_mac25_m_axis_tvalid,

            S_AXIS_tdata => s_mac25_s_axis_tdata,
            S_AXIS_tlast => s_mac25_s_axis_tlast,
            S_AXIS_tready => s_mac25_s_axis_tready,
            S_AXIS_tvalid => s_mac25_s_axis_tvalid,

            bias => mac25_bias
      );

    dsp_mac_26 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac26_m_axis_tdata,
            M_AXIS_tlast => s_mac26_m_axis_tlast,
            M_AXIS_tready => s_mac26_m_axis_tready,
            M_AXIS_tvalid => s_mac26_m_axis_tvalid,

            S_AXIS_tdata => s_mac26_s_axis_tdata,
            S_AXIS_tlast => s_mac26_s_axis_tlast,
            S_AXIS_tready => s_mac26_s_axis_tready,
            S_AXIS_tvalid => s_mac26_s_axis_tvalid,

            bias => mac26_bias
      );

    dsp_mac_27 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac27_m_axis_tdata,
            M_AXIS_tlast => s_mac27_m_axis_tlast,
            M_AXIS_tready => s_mac27_m_axis_tready,
            M_AXIS_tvalid => s_mac27_m_axis_tvalid,

            S_AXIS_tdata => s_mac27_s_axis_tdata,
            S_AXIS_tlast => s_mac27_s_axis_tlast,
            S_AXIS_tready => s_mac27_s_axis_tready,
            S_AXIS_tvalid => s_mac27_s_axis_tvalid,

            bias => mac27_bias
      );

    dsp_mac_28 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac28_m_axis_tdata,
            M_AXIS_tlast => s_mac28_m_axis_tlast,
            M_AXIS_tready => s_mac28_m_axis_tready,
            M_AXIS_tvalid => s_mac28_m_axis_tvalid,

            S_AXIS_tdata => s_mac28_s_axis_tdata,
            S_AXIS_tlast => s_mac28_s_axis_tlast,
            S_AXIS_tready => s_mac28_s_axis_tready,
            S_AXIS_tvalid => s_mac28_s_axis_tvalid,

            bias => mac28_bias
      );

    dsp_mac_29 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac29_m_axis_tdata,
            M_AXIS_tlast => s_mac29_m_axis_tlast,
            M_AXIS_tready => s_mac29_m_axis_tready,
            M_AXIS_tvalid => s_mac29_m_axis_tvalid,

            S_AXIS_tdata => s_mac29_s_axis_tdata,
            S_AXIS_tlast => s_mac29_s_axis_tlast,
            S_AXIS_tready => s_mac29_s_axis_tready,
            S_AXIS_tvalid => s_mac29_s_axis_tvalid,

            bias => mac29_bias
      );

    dsp_mac_30 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac30_m_axis_tdata,
            M_AXIS_tlast => s_mac30_m_axis_tlast,
            M_AXIS_tready => s_mac30_m_axis_tready,
            M_AXIS_tvalid => s_mac30_m_axis_tvalid,

            S_AXIS_tdata => s_mac30_s_axis_tdata,
            S_AXIS_tlast => s_mac30_s_axis_tlast,
            S_AXIS_tready => s_mac30_s_axis_tready,
            S_AXIS_tvalid => s_mac30_s_axis_tvalid,

            bias => mac30_bias
      );

    dsp_mac_31 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac31_m_axis_tdata,
            M_AXIS_tlast => s_mac31_m_axis_tlast,
            M_AXIS_tready => s_mac31_m_axis_tready,
            M_AXIS_tvalid => s_mac31_m_axis_tvalid,

            S_AXIS_tdata => s_mac31_s_axis_tdata,
            S_AXIS_tlast => s_mac31_s_axis_tlast,
            S_AXIS_tready => s_mac31_s_axis_tready,
            S_AXIS_tvalid => s_mac31_s_axis_tvalid,

            bias => mac31_bias
      );

    dsp_mac_32 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac32_m_axis_tdata,
            M_AXIS_tlast => s_mac32_m_axis_tlast,
            M_AXIS_tready => s_mac32_m_axis_tready,
            M_AXIS_tvalid => s_mac32_m_axis_tvalid,

            S_AXIS_tdata => s_mac32_s_axis_tdata,
            S_AXIS_tlast => s_mac32_s_axis_tlast,
            S_AXIS_tready => s_mac32_s_axis_tready,
            S_AXIS_tvalid => s_mac32_s_axis_tvalid,

            bias => mac32_bias
      );

    dsp_mac_33 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac33_m_axis_tdata,
            M_AXIS_tlast => s_mac33_m_axis_tlast,
            M_AXIS_tready => s_mac33_m_axis_tready,
            M_AXIS_tvalid => s_mac33_m_axis_tvalid,

            S_AXIS_tdata => s_mac33_s_axis_tdata,
            S_AXIS_tlast => s_mac33_s_axis_tlast,
            S_AXIS_tready => s_mac33_s_axis_tready,
            S_AXIS_tvalid => s_mac33_s_axis_tvalid,

            bias => mac33_bias
      );

    dsp_mac_34 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac34_m_axis_tdata,
            M_AXIS_tlast => s_mac34_m_axis_tlast,
            M_AXIS_tready => s_mac34_m_axis_tready,
            M_AXIS_tvalid => s_mac34_m_axis_tvalid,

            S_AXIS_tdata => s_mac34_s_axis_tdata,
            S_AXIS_tlast => s_mac34_s_axis_tlast,
            S_AXIS_tready => s_mac34_s_axis_tready,
            S_AXIS_tvalid => s_mac34_s_axis_tvalid,

            bias => mac34_bias
      );

    dsp_mac_35 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac35_m_axis_tdata,
            M_AXIS_tlast => s_mac35_m_axis_tlast,
            M_AXIS_tready => s_mac35_m_axis_tready,
            M_AXIS_tvalid => s_mac35_m_axis_tvalid,

            S_AXIS_tdata => s_mac35_s_axis_tdata,
            S_AXIS_tlast => s_mac35_s_axis_tlast,
            S_AXIS_tready => s_mac35_s_axis_tready,
            S_AXIS_tvalid => s_mac35_s_axis_tvalid,

            bias => mac35_bias
      );

    dsp_mac_36 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac36_m_axis_tdata,
            M_AXIS_tlast => s_mac36_m_axis_tlast,
            M_AXIS_tready => s_mac36_m_axis_tready,
            M_AXIS_tvalid => s_mac36_m_axis_tvalid,

            S_AXIS_tdata => s_mac36_s_axis_tdata,
            S_AXIS_tlast => s_mac36_s_axis_tlast,
            S_AXIS_tready => s_mac36_s_axis_tready,
            S_AXIS_tvalid => s_mac36_s_axis_tvalid,

            bias => mac36_bias
      );

    dsp_mac_37 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac37_m_axis_tdata,
            M_AXIS_tlast => s_mac37_m_axis_tlast,
            M_AXIS_tready => s_mac37_m_axis_tready,
            M_AXIS_tvalid => s_mac37_m_axis_tvalid,

            S_AXIS_tdata => s_mac37_s_axis_tdata,
            S_AXIS_tlast => s_mac37_s_axis_tlast,
            S_AXIS_tready => s_mac37_s_axis_tready,
            S_AXIS_tvalid => s_mac37_s_axis_tvalid,

            bias => mac37_bias
      );

    dsp_mac_38 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac38_m_axis_tdata,
            M_AXIS_tlast => s_mac38_m_axis_tlast,
            M_AXIS_tready => s_mac38_m_axis_tready,
            M_AXIS_tvalid => s_mac38_m_axis_tvalid,

            S_AXIS_tdata => s_mac38_s_axis_tdata,
            S_AXIS_tlast => s_mac38_s_axis_tlast,
            S_AXIS_tready => s_mac38_s_axis_tready,
            S_AXIS_tvalid => s_mac38_s_axis_tvalid,

            bias => mac38_bias
      );

    dsp_mac_39 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac39_m_axis_tdata,
            M_AXIS_tlast => s_mac39_m_axis_tlast,
            M_AXIS_tready => s_mac39_m_axis_tready,
            M_AXIS_tvalid => s_mac39_m_axis_tvalid,

            S_AXIS_tdata => s_mac39_s_axis_tdata,
            S_AXIS_tlast => s_mac39_s_axis_tlast,
            S_AXIS_tready => s_mac39_s_axis_tready,
            S_AXIS_tvalid => s_mac39_s_axis_tvalid,

            bias => mac39_bias
      );

    dsp_mac_40 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac40_m_axis_tdata,
            M_AXIS_tlast => s_mac40_m_axis_tlast,
            M_AXIS_tready => s_mac40_m_axis_tready,
            M_AXIS_tvalid => s_mac40_m_axis_tvalid,

            S_AXIS_tdata => s_mac40_s_axis_tdata,
            S_AXIS_tlast => s_mac40_s_axis_tlast,
            S_AXIS_tready => s_mac40_s_axis_tready,
            S_AXIS_tvalid => s_mac40_s_axis_tvalid,

            bias => mac40_bias
      );

    dsp_mac_41 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac41_m_axis_tdata,
            M_AXIS_tlast => s_mac41_m_axis_tlast,
            M_AXIS_tready => s_mac41_m_axis_tready,
            M_AXIS_tvalid => s_mac41_m_axis_tvalid,

            S_AXIS_tdata => s_mac41_s_axis_tdata,
            S_AXIS_tlast => s_mac41_s_axis_tlast,
            S_AXIS_tready => s_mac41_s_axis_tready,
            S_AXIS_tvalid => s_mac41_s_axis_tvalid,

            bias => mac41_bias
      );

    dsp_mac_42 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac42_m_axis_tdata,
            M_AXIS_tlast => s_mac42_m_axis_tlast,
            M_AXIS_tready => s_mac42_m_axis_tready,
            M_AXIS_tvalid => s_mac42_m_axis_tvalid,

            S_AXIS_tdata => s_mac42_s_axis_tdata,
            S_AXIS_tlast => s_mac42_s_axis_tlast,
            S_AXIS_tready => s_mac42_s_axis_tready,
            S_AXIS_tvalid => s_mac42_s_axis_tvalid,

            bias => mac42_bias
      );

    dsp_mac_43 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac43_m_axis_tdata,
            M_AXIS_tlast => s_mac43_m_axis_tlast,
            M_AXIS_tready => s_mac43_m_axis_tready,
            M_AXIS_tvalid => s_mac43_m_axis_tvalid,

            S_AXIS_tdata => s_mac43_s_axis_tdata,
            S_AXIS_tlast => s_mac43_s_axis_tlast,
            S_AXIS_tready => s_mac43_s_axis_tready,
            S_AXIS_tvalid => s_mac43_s_axis_tvalid,

            bias => mac43_bias
      );

    dsp_mac_44 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac44_m_axis_tdata,
            M_AXIS_tlast => s_mac44_m_axis_tlast,
            M_AXIS_tready => s_mac44_m_axis_tready,
            M_AXIS_tvalid => s_mac44_m_axis_tvalid,

            S_AXIS_tdata => s_mac44_s_axis_tdata,
            S_AXIS_tlast => s_mac44_s_axis_tlast,
            S_AXIS_tready => s_mac44_s_axis_tready,
            S_AXIS_tvalid => s_mac44_s_axis_tvalid,

            bias => mac44_bias
      );

    dsp_mac_45 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac45_m_axis_tdata,
            M_AXIS_tlast => s_mac45_m_axis_tlast,
            M_AXIS_tready => s_mac45_m_axis_tready,
            M_AXIS_tvalid => s_mac45_m_axis_tvalid,

            S_AXIS_tdata => s_mac45_s_axis_tdata,
            S_AXIS_tlast => s_mac45_s_axis_tlast,
            S_AXIS_tready => s_mac45_s_axis_tready,
            S_AXIS_tvalid => s_mac45_s_axis_tvalid,

            bias => mac45_bias
      );

    dsp_mac_46 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac46_m_axis_tdata,
            M_AXIS_tlast => s_mac46_m_axis_tlast,
            M_AXIS_tready => s_mac46_m_axis_tready,
            M_AXIS_tvalid => s_mac46_m_axis_tvalid,

            S_AXIS_tdata => s_mac46_s_axis_tdata,
            S_AXIS_tlast => s_mac46_s_axis_tlast,
            S_AXIS_tready => s_mac46_s_axis_tready,
            S_AXIS_tvalid => s_mac46_s_axis_tvalid,

            bias => mac46_bias
      );

    dsp_mac_47 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac47_m_axis_tdata,
            M_AXIS_tlast => s_mac47_m_axis_tlast,
            M_AXIS_tready => s_mac47_m_axis_tready,
            M_AXIS_tvalid => s_mac47_m_axis_tvalid,

            S_AXIS_tdata => s_mac47_s_axis_tdata,
            S_AXIS_tlast => s_mac47_s_axis_tlast,
            S_AXIS_tready => s_mac47_s_axis_tready,
            S_AXIS_tvalid => s_mac47_s_axis_tvalid,

            bias => mac47_bias
      );

    dsp_mac_48 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac48_m_axis_tdata,
            M_AXIS_tlast => s_mac48_m_axis_tlast,
            M_AXIS_tready => s_mac48_m_axis_tready,
            M_AXIS_tvalid => s_mac48_m_axis_tvalid,

            S_AXIS_tdata => s_mac48_s_axis_tdata,
            S_AXIS_tlast => s_mac48_s_axis_tlast,
            S_AXIS_tready => s_mac48_s_axis_tready,
            S_AXIS_tvalid => s_mac48_s_axis_tvalid,

            bias => mac48_bias
      );

    dsp_mac_49 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac49_m_axis_tdata,
            M_AXIS_tlast => s_mac49_m_axis_tlast,
            M_AXIS_tready => s_mac49_m_axis_tready,
            M_AXIS_tvalid => s_mac49_m_axis_tvalid,

            S_AXIS_tdata => s_mac49_s_axis_tdata,
            S_AXIS_tlast => s_mac49_s_axis_tlast,
            S_AXIS_tready => s_mac49_s_axis_tready,
            S_AXIS_tvalid => s_mac49_s_axis_tvalid,

            bias => mac49_bias
      );

    dsp_mac_50 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac50_m_axis_tdata,
            M_AXIS_tlast => s_mac50_m_axis_tlast,
            M_AXIS_tready => s_mac50_m_axis_tready,
            M_AXIS_tvalid => s_mac50_m_axis_tvalid,

            S_AXIS_tdata => s_mac50_s_axis_tdata,
            S_AXIS_tlast => s_mac50_s_axis_tlast,
            S_AXIS_tready => s_mac50_s_axis_tready,
            S_AXIS_tvalid => s_mac50_s_axis_tvalid,

            bias => mac50_bias
      );

    dsp_mac_51 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac51_m_axis_tdata,
            M_AXIS_tlast => s_mac51_m_axis_tlast,
            M_AXIS_tready => s_mac51_m_axis_tready,
            M_AXIS_tvalid => s_mac51_m_axis_tvalid,

            S_AXIS_tdata => s_mac51_s_axis_tdata,
            S_AXIS_tlast => s_mac51_s_axis_tlast,
            S_AXIS_tready => s_mac51_s_axis_tready,
            S_AXIS_tvalid => s_mac51_s_axis_tvalid,

            bias => mac51_bias
      );

    dsp_mac_52 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac52_m_axis_tdata,
            M_AXIS_tlast => s_mac52_m_axis_tlast,
            M_AXIS_tready => s_mac52_m_axis_tready,
            M_AXIS_tvalid => s_mac52_m_axis_tvalid,

            S_AXIS_tdata => s_mac52_s_axis_tdata,
            S_AXIS_tlast => s_mac52_s_axis_tlast,
            S_AXIS_tready => s_mac52_s_axis_tready,
            S_AXIS_tvalid => s_mac52_s_axis_tvalid,

            bias => mac52_bias
      );

    dsp_mac_53 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac53_m_axis_tdata,
            M_AXIS_tlast => s_mac53_m_axis_tlast,
            M_AXIS_tready => s_mac53_m_axis_tready,
            M_AXIS_tvalid => s_mac53_m_axis_tvalid,

            S_AXIS_tdata => s_mac53_s_axis_tdata,
            S_AXIS_tlast => s_mac53_s_axis_tlast,
            S_AXIS_tready => s_mac53_s_axis_tready,
            S_AXIS_tvalid => s_mac53_s_axis_tvalid,

            bias => mac53_bias
      );

    dsp_mac_54 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac54_m_axis_tdata,
            M_AXIS_tlast => s_mac54_m_axis_tlast,
            M_AXIS_tready => s_mac54_m_axis_tready,
            M_AXIS_tvalid => s_mac54_m_axis_tvalid,

            S_AXIS_tdata => s_mac54_s_axis_tdata,
            S_AXIS_tlast => s_mac54_s_axis_tlast,
            S_AXIS_tready => s_mac54_s_axis_tready,
            S_AXIS_tvalid => s_mac54_s_axis_tvalid,

            bias => mac54_bias
      );

    dsp_mac_55 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac55_m_axis_tdata,
            M_AXIS_tlast => s_mac55_m_axis_tlast,
            M_AXIS_tready => s_mac55_m_axis_tready,
            M_AXIS_tvalid => s_mac55_m_axis_tvalid,

            S_AXIS_tdata => s_mac55_s_axis_tdata,
            S_AXIS_tlast => s_mac55_s_axis_tlast,
            S_AXIS_tready => s_mac55_s_axis_tready,
            S_AXIS_tvalid => s_mac55_s_axis_tvalid,

            bias => mac55_bias
      );

    dsp_mac_56 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac56_m_axis_tdata,
            M_AXIS_tlast => s_mac56_m_axis_tlast,
            M_AXIS_tready => s_mac56_m_axis_tready,
            M_AXIS_tvalid => s_mac56_m_axis_tvalid,

            S_AXIS_tdata => s_mac56_s_axis_tdata,
            S_AXIS_tlast => s_mac56_s_axis_tlast,
            S_AXIS_tready => s_mac56_s_axis_tready,
            S_AXIS_tvalid => s_mac56_s_axis_tvalid,

            bias => mac56_bias
      );

    dsp_mac_57 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac57_m_axis_tdata,
            M_AXIS_tlast => s_mac57_m_axis_tlast,
            M_AXIS_tready => s_mac57_m_axis_tready,
            M_AXIS_tvalid => s_mac57_m_axis_tvalid,

            S_AXIS_tdata => s_mac57_s_axis_tdata,
            S_AXIS_tlast => s_mac57_s_axis_tlast,
            S_AXIS_tready => s_mac57_s_axis_tready,
            S_AXIS_tvalid => s_mac57_s_axis_tvalid,

            bias => mac57_bias
      );

    dsp_mac_58 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac58_m_axis_tdata,
            M_AXIS_tlast => s_mac58_m_axis_tlast,
            M_AXIS_tready => s_mac58_m_axis_tready,
            M_AXIS_tvalid => s_mac58_m_axis_tvalid,

            S_AXIS_tdata => s_mac58_s_axis_tdata,
            S_AXIS_tlast => s_mac58_s_axis_tlast,
            S_AXIS_tready => s_mac58_s_axis_tready,
            S_AXIS_tvalid => s_mac58_s_axis_tvalid,

            bias => mac58_bias
      );

    dsp_mac_59 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac59_m_axis_tdata,
            M_AXIS_tlast => s_mac59_m_axis_tlast,
            M_AXIS_tready => s_mac59_m_axis_tready,
            M_AXIS_tvalid => s_mac59_m_axis_tvalid,

            S_AXIS_tdata => s_mac59_s_axis_tdata,
            S_AXIS_tlast => s_mac59_s_axis_tlast,
            S_AXIS_tready => s_mac59_s_axis_tready,
            S_AXIS_tvalid => s_mac59_s_axis_tvalid,

            bias => mac59_bias
      );

    dsp_mac_60 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac60_m_axis_tdata,
            M_AXIS_tlast => s_mac60_m_axis_tlast,
            M_AXIS_tready => s_mac60_m_axis_tready,
            M_AXIS_tvalid => s_mac60_m_axis_tvalid,

            S_AXIS_tdata => s_mac60_s_axis_tdata,
            S_AXIS_tlast => s_mac60_s_axis_tlast,
            S_AXIS_tready => s_mac60_s_axis_tready,
            S_AXIS_tvalid => s_mac60_s_axis_tvalid,

            bias => mac60_bias
      );

    dsp_mac_61 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac61_m_axis_tdata,
            M_AXIS_tlast => s_mac61_m_axis_tlast,
            M_AXIS_tready => s_mac61_m_axis_tready,
            M_AXIS_tvalid => s_mac61_m_axis_tvalid,

            S_AXIS_tdata => s_mac61_s_axis_tdata,
            S_AXIS_tlast => s_mac61_s_axis_tlast,
            S_AXIS_tready => s_mac61_s_axis_tready,
            S_AXIS_tvalid => s_mac61_s_axis_tvalid,

            bias => mac61_bias
      );

    dsp_mac_62 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac62_m_axis_tdata,
            M_AXIS_tlast => s_mac62_m_axis_tlast,
            M_AXIS_tready => s_mac62_m_axis_tready,
            M_AXIS_tvalid => s_mac62_m_axis_tvalid,

            S_AXIS_tdata => s_mac62_s_axis_tdata,
            S_AXIS_tlast => s_mac62_s_axis_tlast,
            S_AXIS_tready => s_mac62_s_axis_tready,
            S_AXIS_tvalid => s_mac62_s_axis_tvalid,

            bias => mac62_bias
      );

    dsp_mac_63 : axis_dsp_mac_0
        port map (
            ACLK => clk,
            ARESETN => rst,

            M_AXIS_tdata => s_mac63_m_axis_tdata,
            M_AXIS_tlast => s_mac63_m_axis_tlast,
            M_AXIS_tready => s_mac63_m_axis_tready,
            M_AXIS_tvalid => s_mac63_m_axis_tvalid,

            S_AXIS_tdata => s_mac63_s_axis_tdata,
            S_AXIS_tlast => s_mac63_s_axis_tlast,
            S_AXIS_tready => s_mac63_s_axis_tready,
            S_AXIS_tvalid => s_mac63_s_axis_tvalid,

            bias => mac63_bias
      );


    -- Output to BRAM and mark convolution complete when done

    -- Combine the AXI streams from the MAC units into one stream to pass through the dequantization and output storage logic
    -- Note that this buffers the data in a register first so the MAC units are not held up by the dequantization stage.
    g_out_combiner: entity work.axis_buffered_round_robin_combiner
        generic map(
            C_DATA_WIDTH => MAC_OUTPUT_DATA_WIDTH,
            C_NUM_INPUTS => 64,
            C_TID_WIDTH => 6
        )
        port map(
            S_AXIS_TREADY(0) => s_mac00_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*1-1 downto MAC_OUTPUT_DATA_WIDTH*0) => s_mac00_m_axis_tdata,
            S_AXIS_TLAST(0) => s_mac00_m_axis_tlast,
            S_AXIS_TVALID(0) => s_mac00_m_axis_tvalid,

            S_AXIS_TREADY(1) => s_mac01_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*2-1 downto MAC_OUTPUT_DATA_WIDTH*1) => s_mac01_m_axis_tdata,
            S_AXIS_TLAST(1) => s_mac01_m_axis_tlast,
            S_AXIS_TVALID(1) => s_mac01_m_axis_tvalid,

            S_AXIS_TREADY(2) => s_mac02_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*3-1 downto MAC_OUTPUT_DATA_WIDTH*2) => s_mac02_m_axis_tdata,
            S_AXIS_TLAST(2) => s_mac02_m_axis_tlast,
            S_AXIS_TVALID(2) => s_mac02_m_axis_tvalid,

            S_AXIS_TREADY(3) => s_mac03_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*4-1 downto MAC_OUTPUT_DATA_WIDTH*3) => s_mac03_m_axis_tdata,
            S_AXIS_TLAST(3) => s_mac03_m_axis_tlast,
            S_AXIS_TVALID(3) => s_mac03_m_axis_tvalid,

            S_AXIS_TREADY(4) => s_mac04_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*5-1 downto MAC_OUTPUT_DATA_WIDTH*4) => s_mac04_m_axis_tdata,
            S_AXIS_TLAST(4) => s_mac04_m_axis_tlast,
            S_AXIS_TVALID(4) => s_mac04_m_axis_tvalid,

            S_AXIS_TREADY(5) => s_mac05_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*6-1 downto MAC_OUTPUT_DATA_WIDTH*5) => s_mac05_m_axis_tdata,
            S_AXIS_TLAST(5) => s_mac05_m_axis_tlast,
            S_AXIS_TVALID(5) => s_mac05_m_axis_tvalid,

            S_AXIS_TREADY(6) => s_mac06_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*7-1 downto MAC_OUTPUT_DATA_WIDTH*6) => s_mac06_m_axis_tdata,
            S_AXIS_TLAST(6) => s_mac06_m_axis_tlast,
            S_AXIS_TVALID(6) => s_mac06_m_axis_tvalid,

            S_AXIS_TREADY(7) => s_mac07_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*8-1 downto MAC_OUTPUT_DATA_WIDTH*7) => s_mac07_m_axis_tdata,
            S_AXIS_TLAST(7) => s_mac07_m_axis_tlast,
            S_AXIS_TVALID(7) => s_mac07_m_axis_tvalid,

            S_AXIS_TREADY(8) => s_mac08_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*9-1 downto MAC_OUTPUT_DATA_WIDTH*8) => s_mac08_m_axis_tdata,
            S_AXIS_TLAST(8) => s_mac08_m_axis_tlast,
            S_AXIS_TVALID(8) => s_mac08_m_axis_tvalid,

            S_AXIS_TREADY(9) => s_mac09_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*10-1 downto MAC_OUTPUT_DATA_WIDTH*9) => s_mac09_m_axis_tdata,
            S_AXIS_TLAST(9) => s_mac09_m_axis_tlast,
            S_AXIS_TVALID(9) => s_mac09_m_axis_tvalid,

            S_AXIS_TREADY(10) => s_mac10_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*11-1 downto MAC_OUTPUT_DATA_WIDTH*10) => s_mac10_m_axis_tdata,
            S_AXIS_TLAST(10) => s_mac10_m_axis_tlast,
            S_AXIS_TVALID(10) => s_mac10_m_axis_tvalid,

            S_AXIS_TREADY(11) => s_mac11_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*12-1 downto MAC_OUTPUT_DATA_WIDTH*11) => s_mac11_m_axis_tdata,
            S_AXIS_TLAST(11) => s_mac11_m_axis_tlast,
            S_AXIS_TVALID(11) => s_mac11_m_axis_tvalid,

            S_AXIS_TREADY(12) => s_mac12_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*13-1 downto MAC_OUTPUT_DATA_WIDTH*12) => s_mac12_m_axis_tdata,
            S_AXIS_TLAST(12) => s_mac12_m_axis_tlast,
            S_AXIS_TVALID(12) => s_mac12_m_axis_tvalid,

            S_AXIS_TREADY(13) => s_mac13_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*14-1 downto MAC_OUTPUT_DATA_WIDTH*13) => s_mac13_m_axis_tdata,
            S_AXIS_TLAST(13) => s_mac13_m_axis_tlast,
            S_AXIS_TVALID(13) => s_mac13_m_axis_tvalid,

            S_AXIS_TREADY(14) => s_mac14_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*15-1 downto MAC_OUTPUT_DATA_WIDTH*14) => s_mac14_m_axis_tdata,
            S_AXIS_TLAST(14) => s_mac14_m_axis_tlast,
            S_AXIS_TVALID(14) => s_mac14_m_axis_tvalid,

            S_AXIS_TREADY(15) => s_mac15_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*16-1 downto MAC_OUTPUT_DATA_WIDTH*15) => s_mac15_m_axis_tdata,
            S_AXIS_TLAST(15) => s_mac15_m_axis_tlast,
            S_AXIS_TVALID(15) => s_mac15_m_axis_tvalid,

            S_AXIS_TREADY(16) => s_mac16_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*17-1 downto MAC_OUTPUT_DATA_WIDTH*16) => s_mac16_m_axis_tdata,
            S_AXIS_TLAST(16) => s_mac16_m_axis_tlast,
            S_AXIS_TVALID(16) => s_mac16_m_axis_tvalid,

            S_AXIS_TREADY(17) => s_mac17_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*18-1 downto MAC_OUTPUT_DATA_WIDTH*17) => s_mac17_m_axis_tdata,
            S_AXIS_TLAST(17) => s_mac17_m_axis_tlast,
            S_AXIS_TVALID(17) => s_mac17_m_axis_tvalid,

            S_AXIS_TREADY(18) => s_mac18_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*19-1 downto MAC_OUTPUT_DATA_WIDTH*18) => s_mac18_m_axis_tdata,
            S_AXIS_TLAST(18) => s_mac18_m_axis_tlast,
            S_AXIS_TVALID(18) => s_mac18_m_axis_tvalid,

            S_AXIS_TREADY(19) => s_mac19_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*20-1 downto MAC_OUTPUT_DATA_WIDTH*19) => s_mac19_m_axis_tdata,
            S_AXIS_TLAST(19) => s_mac19_m_axis_tlast,
            S_AXIS_TVALID(19) => s_mac19_m_axis_tvalid,

            S_AXIS_TREADY(20) => s_mac20_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*21-1 downto MAC_OUTPUT_DATA_WIDTH*20) => s_mac20_m_axis_tdata,
            S_AXIS_TLAST(20) => s_mac20_m_axis_tlast,
            S_AXIS_TVALID(20) => s_mac20_m_axis_tvalid,

            S_AXIS_TREADY(21) => s_mac21_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*22-1 downto MAC_OUTPUT_DATA_WIDTH*21) => s_mac21_m_axis_tdata,
            S_AXIS_TLAST(21) => s_mac21_m_axis_tlast,
            S_AXIS_TVALID(21) => s_mac21_m_axis_tvalid,

            S_AXIS_TREADY(22) => s_mac22_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*23-1 downto MAC_OUTPUT_DATA_WIDTH*22) => s_mac22_m_axis_tdata,
            S_AXIS_TLAST(22) => s_mac22_m_axis_tlast,
            S_AXIS_TVALID(22) => s_mac22_m_axis_tvalid,

            S_AXIS_TREADY(23) => s_mac23_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*24-1 downto MAC_OUTPUT_DATA_WIDTH*23) => s_mac23_m_axis_tdata,
            S_AXIS_TLAST(23) => s_mac23_m_axis_tlast,
            S_AXIS_TVALID(23) => s_mac23_m_axis_tvalid,

            S_AXIS_TREADY(24) => s_mac24_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*25-1 downto MAC_OUTPUT_DATA_WIDTH*24) => s_mac24_m_axis_tdata,
            S_AXIS_TLAST(24) => s_mac24_m_axis_tlast,
            S_AXIS_TVALID(24) => s_mac24_m_axis_tvalid,

            S_AXIS_TREADY(25) => s_mac25_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*26-1 downto MAC_OUTPUT_DATA_WIDTH*25) => s_mac25_m_axis_tdata,
            S_AXIS_TLAST(25) => s_mac25_m_axis_tlast,
            S_AXIS_TVALID(25) => s_mac25_m_axis_tvalid,

            S_AXIS_TREADY(26) => s_mac26_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*27-1 downto MAC_OUTPUT_DATA_WIDTH*26) => s_mac26_m_axis_tdata,
            S_AXIS_TLAST(26) => s_mac26_m_axis_tlast,
            S_AXIS_TVALID(26) => s_mac26_m_axis_tvalid,

            S_AXIS_TREADY(27) => s_mac27_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*28-1 downto MAC_OUTPUT_DATA_WIDTH*27) => s_mac27_m_axis_tdata,
            S_AXIS_TLAST(27) => s_mac27_m_axis_tlast,
            S_AXIS_TVALID(27) => s_mac27_m_axis_tvalid,

            S_AXIS_TREADY(28) => s_mac28_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*29-1 downto MAC_OUTPUT_DATA_WIDTH*28) => s_mac28_m_axis_tdata,
            S_AXIS_TLAST(28) => s_mac28_m_axis_tlast,
            S_AXIS_TVALID(28) => s_mac28_m_axis_tvalid,

            S_AXIS_TREADY(29) => s_mac29_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*30-1 downto MAC_OUTPUT_DATA_WIDTH*29) => s_mac29_m_axis_tdata,
            S_AXIS_TLAST(29) => s_mac29_m_axis_tlast,
            S_AXIS_TVALID(29) => s_mac29_m_axis_tvalid,

            S_AXIS_TREADY(30) => s_mac30_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*31-1 downto MAC_OUTPUT_DATA_WIDTH*30) => s_mac30_m_axis_tdata,
            S_AXIS_TLAST(30) => s_mac30_m_axis_tlast,
            S_AXIS_TVALID(30) => s_mac30_m_axis_tvalid,

            S_AXIS_TREADY(31) => s_mac31_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*32-1 downto MAC_OUTPUT_DATA_WIDTH*31) => s_mac31_m_axis_tdata,
            S_AXIS_TLAST(31) => s_mac31_m_axis_tlast,
            S_AXIS_TVALID(31) => s_mac31_m_axis_tvalid,

            S_AXIS_TREADY(32) => s_mac32_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*33-1 downto MAC_OUTPUT_DATA_WIDTH*32) => s_mac32_m_axis_tdata,
            S_AXIS_TLAST(32) => s_mac32_m_axis_tlast,
            S_AXIS_TVALID(32) => s_mac32_m_axis_tvalid,

            S_AXIS_TREADY(33) => s_mac33_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*34-1 downto MAC_OUTPUT_DATA_WIDTH*33) => s_mac33_m_axis_tdata,
            S_AXIS_TLAST(33) => s_mac33_m_axis_tlast,
            S_AXIS_TVALID(33) => s_mac33_m_axis_tvalid,

            S_AXIS_TREADY(34) => s_mac34_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*35-1 downto MAC_OUTPUT_DATA_WIDTH*34) => s_mac34_m_axis_tdata,
            S_AXIS_TLAST(34) => s_mac34_m_axis_tlast,
            S_AXIS_TVALID(34) => s_mac34_m_axis_tvalid,

            S_AXIS_TREADY(35) => s_mac35_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*36-1 downto MAC_OUTPUT_DATA_WIDTH*35) => s_mac35_m_axis_tdata,
            S_AXIS_TLAST(35) => s_mac35_m_axis_tlast,
            S_AXIS_TVALID(35) => s_mac35_m_axis_tvalid,

            S_AXIS_TREADY(36) => s_mac36_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*37-1 downto MAC_OUTPUT_DATA_WIDTH*36) => s_mac36_m_axis_tdata,
            S_AXIS_TLAST(36) => s_mac36_m_axis_tlast,
            S_AXIS_TVALID(36) => s_mac36_m_axis_tvalid,

            S_AXIS_TREADY(37) => s_mac37_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*38-1 downto MAC_OUTPUT_DATA_WIDTH*37) => s_mac37_m_axis_tdata,
            S_AXIS_TLAST(37) => s_mac37_m_axis_tlast,
            S_AXIS_TVALID(37) => s_mac37_m_axis_tvalid,

            S_AXIS_TREADY(38) => s_mac38_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*39-1 downto MAC_OUTPUT_DATA_WIDTH*38) => s_mac38_m_axis_tdata,
            S_AXIS_TLAST(38) => s_mac38_m_axis_tlast,
            S_AXIS_TVALID(38) => s_mac38_m_axis_tvalid,

            S_AXIS_TREADY(39) => s_mac39_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*40-1 downto MAC_OUTPUT_DATA_WIDTH*39) => s_mac39_m_axis_tdata,
            S_AXIS_TLAST(39) => s_mac39_m_axis_tlast,
            S_AXIS_TVALID(39) => s_mac39_m_axis_tvalid,

            S_AXIS_TREADY(40) => s_mac40_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*41-1 downto MAC_OUTPUT_DATA_WIDTH*40) => s_mac40_m_axis_tdata,
            S_AXIS_TLAST(40) => s_mac40_m_axis_tlast,
            S_AXIS_TVALID(40) => s_mac40_m_axis_tvalid,

            S_AXIS_TREADY(41) => s_mac41_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*42-1 downto MAC_OUTPUT_DATA_WIDTH*41) => s_mac41_m_axis_tdata,
            S_AXIS_TLAST(41) => s_mac41_m_axis_tlast,
            S_AXIS_TVALID(41) => s_mac41_m_axis_tvalid,

            S_AXIS_TREADY(42) => s_mac42_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*43-1 downto MAC_OUTPUT_DATA_WIDTH*42) => s_mac42_m_axis_tdata,
            S_AXIS_TLAST(42) => s_mac42_m_axis_tlast,
            S_AXIS_TVALID(42) => s_mac42_m_axis_tvalid,

            S_AXIS_TREADY(43) => s_mac43_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*44-1 downto MAC_OUTPUT_DATA_WIDTH*43) => s_mac43_m_axis_tdata,
            S_AXIS_TLAST(43) => s_mac43_m_axis_tlast,
            S_AXIS_TVALID(43) => s_mac43_m_axis_tvalid,

            S_AXIS_TREADY(44) => s_mac44_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*45-1 downto MAC_OUTPUT_DATA_WIDTH*44) => s_mac44_m_axis_tdata,
            S_AXIS_TLAST(44) => s_mac44_m_axis_tlast,
            S_AXIS_TVALID(44) => s_mac44_m_axis_tvalid,

            S_AXIS_TREADY(45) => s_mac45_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*46-1 downto MAC_OUTPUT_DATA_WIDTH*45) => s_mac45_m_axis_tdata,
            S_AXIS_TLAST(45) => s_mac45_m_axis_tlast,
            S_AXIS_TVALID(45) => s_mac45_m_axis_tvalid,

            S_AXIS_TREADY(46) => s_mac46_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*47-1 downto MAC_OUTPUT_DATA_WIDTH*46) => s_mac46_m_axis_tdata,
            S_AXIS_TLAST(46) => s_mac46_m_axis_tlast,
            S_AXIS_TVALID(46) => s_mac46_m_axis_tvalid,

            S_AXIS_TREADY(47) => s_mac47_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*48-1 downto MAC_OUTPUT_DATA_WIDTH*47) => s_mac47_m_axis_tdata,
            S_AXIS_TLAST(47) => s_mac47_m_axis_tlast,
            S_AXIS_TVALID(47) => s_mac47_m_axis_tvalid,

            S_AXIS_TREADY(48) => s_mac48_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*49-1 downto MAC_OUTPUT_DATA_WIDTH*48) => s_mac48_m_axis_tdata,
            S_AXIS_TLAST(48) => s_mac48_m_axis_tlast,
            S_AXIS_TVALID(48) => s_mac48_m_axis_tvalid,

            S_AXIS_TREADY(49) => s_mac49_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*50-1 downto MAC_OUTPUT_DATA_WIDTH*49) => s_mac49_m_axis_tdata,
            S_AXIS_TLAST(49) => s_mac49_m_axis_tlast,
            S_AXIS_TVALID(49) => s_mac49_m_axis_tvalid,

            S_AXIS_TREADY(50) => s_mac50_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*51-1 downto MAC_OUTPUT_DATA_WIDTH*50) => s_mac50_m_axis_tdata,
            S_AXIS_TLAST(50) => s_mac50_m_axis_tlast,
            S_AXIS_TVALID(50) => s_mac50_m_axis_tvalid,

            S_AXIS_TREADY(51) => s_mac51_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*52-1 downto MAC_OUTPUT_DATA_WIDTH*51) => s_mac51_m_axis_tdata,
            S_AXIS_TLAST(51) => s_mac51_m_axis_tlast,
            S_AXIS_TVALID(51) => s_mac51_m_axis_tvalid,

            S_AXIS_TREADY(52) => s_mac52_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*53-1 downto MAC_OUTPUT_DATA_WIDTH*52) => s_mac52_m_axis_tdata,
            S_AXIS_TLAST(52) => s_mac52_m_axis_tlast,
            S_AXIS_TVALID(52) => s_mac52_m_axis_tvalid,

            S_AXIS_TREADY(53) => s_mac53_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*54-1 downto MAC_OUTPUT_DATA_WIDTH*53) => s_mac53_m_axis_tdata,
            S_AXIS_TLAST(53) => s_mac53_m_axis_tlast,
            S_AXIS_TVALID(53) => s_mac53_m_axis_tvalid,

            S_AXIS_TREADY(54) => s_mac54_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*55-1 downto MAC_OUTPUT_DATA_WIDTH*54) => s_mac54_m_axis_tdata,
            S_AXIS_TLAST(54) => s_mac54_m_axis_tlast,
            S_AXIS_TVALID(54) => s_mac54_m_axis_tvalid,

            S_AXIS_TREADY(55) => s_mac55_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*56-1 downto MAC_OUTPUT_DATA_WIDTH*55) => s_mac55_m_axis_tdata,
            S_AXIS_TLAST(55) => s_mac55_m_axis_tlast,
            S_AXIS_TVALID(55) => s_mac55_m_axis_tvalid,

            S_AXIS_TREADY(56) => s_mac56_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*57-1 downto MAC_OUTPUT_DATA_WIDTH*56) => s_mac56_m_axis_tdata,
            S_AXIS_TLAST(56) => s_mac56_m_axis_tlast,
            S_AXIS_TVALID(56) => s_mac56_m_axis_tvalid,

            S_AXIS_TREADY(57) => s_mac57_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*58-1 downto MAC_OUTPUT_DATA_WIDTH*57) => s_mac57_m_axis_tdata,
            S_AXIS_TLAST(57) => s_mac57_m_axis_tlast,
            S_AXIS_TVALID(57) => s_mac57_m_axis_tvalid,

            S_AXIS_TREADY(58) => s_mac58_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*59-1 downto MAC_OUTPUT_DATA_WIDTH*58) => s_mac58_m_axis_tdata,
            S_AXIS_TLAST(58) => s_mac58_m_axis_tlast,
            S_AXIS_TVALID(58) => s_mac58_m_axis_tvalid,

            S_AXIS_TREADY(59) => s_mac59_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*60-1 downto MAC_OUTPUT_DATA_WIDTH*59) => s_mac59_m_axis_tdata,
            S_AXIS_TLAST(59) => s_mac59_m_axis_tlast,
            S_AXIS_TVALID(59) => s_mac59_m_axis_tvalid,

            S_AXIS_TREADY(60) => s_mac60_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*61-1 downto MAC_OUTPUT_DATA_WIDTH*60) => s_mac60_m_axis_tdata,
            S_AXIS_TLAST(60) => s_mac60_m_axis_tlast,
            S_AXIS_TVALID(60) => s_mac60_m_axis_tvalid,

            S_AXIS_TREADY(61) => s_mac61_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*62-1 downto MAC_OUTPUT_DATA_WIDTH*61) => s_mac61_m_axis_tdata,
            S_AXIS_TLAST(61) => s_mac61_m_axis_tlast,
            S_AXIS_TVALID(61) => s_mac61_m_axis_tvalid,

            S_AXIS_TREADY(62) => s_mac62_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*63-1 downto MAC_OUTPUT_DATA_WIDTH*62) => s_mac62_m_axis_tdata,
            S_AXIS_TLAST(62) => s_mac62_m_axis_tlast,
            S_AXIS_TVALID(62) => s_mac62_m_axis_tvalid,

            S_AXIS_TREADY(63) => s_mac63_m_axis_tready,
            S_AXIS_TDATA(MAC_OUTPUT_DATA_WIDTH*64-1 downto MAC_OUTPUT_DATA_WIDTH*63) => s_mac63_m_axis_tdata,
            S_AXIS_TLAST(63) => s_mac63_m_axis_tlast,
            S_AXIS_TVALID(63) => s_mac63_m_axis_tvalid,

            M_AXIS_TREADY => s_out_combiner_m_axis_tready,
            M_AXIS_TDATA => s_out_combiner_m_axis_tdata,
            M_AXIS_TLAST => s_out_combiner_m_axis_tlast,
            M_AXIS_TID => s_out_combiner_m_axis_tid,
            M_AXIS_TVALID => s_out_combiner_m_axis_tvalid,

            clk => clk,
            rst => rst
        );

   g_dequantization: entity work.dequantization
        generic map(
            C_DATA_WIDTH => MAC_OUTPUT_DATA_WIDTH,
            C_TID_WIDTH => 6,
            C_OUT_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            S_AXIS_TREADY => s_out_combiner_m_axis_tready,
            S_AXIS_TDATA => s_out_combiner_m_axis_tdata,
            S_AXIS_TLAST => s_out_combiner_m_axis_tlast,
            S_AXIS_TID => s_out_combiner_m_axis_tid,
            S_AXIS_TVALID => s_out_combiner_m_axis_tvalid,

            relu => relu,
            q_scale => q_scale,
            q_zero => q_zero,

            M_AXIS_TREADY => s_dequantization_m_axis_tready,
            M_AXIS_TDATA => s_dequantization_m_axis_tdata,
            M_AXIS_TLAST => s_dequantization_m_axis_tlast,
            M_AXIS_TID => s_dequantization_m_axis_tid,
            M_AXIS_TVALID => s_dequantization_m_axis_tvalid,

            clk => clk,
            rst => rst
        );

    g_output_storage: entity work.output_storage
        generic map(
            DATA_WIDTH => MAC_DATA_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            ADDR_WIDTH => OUTPUT_ADDR_WIDTH,
            BRAM_ADDR_WIDTH => OUTPUT_BRAM_ADDR_WIDTH,
            DIM_WIDTH => DIM_WIDTH,
            C_TID_WIDTH => 6
        )
        port map(
            S_AXIS_TREADY => s_dequantization_m_axis_tready,
            S_AXIS_TDATA => s_dequantization_m_axis_tdata,
            S_AXIS_TLAST => s_dequantization_m_axis_tlast,
            S_AXIS_TID => s_dequantization_m_axis_tid,
            S_AXIS_TVALID => s_dequantization_m_axis_tvalid,

            BRAM_addr => BRAM_OUTPUT_addr,
            BRAM_din => BRAM_OUTPUT_din,
            BRAM_dout => BRAM_OUTPUT_dout,
            BRAM_en => BRAM_OUTPUT_en,
            BRAM_we => BRAM_OUTPUT_we,
            BRAM_rst => BRAM_OUTPUT_rst,
            BRAM_clk => BRAM_OUTPUT_clk,

            elements_per_channel => output_elements_per_channel,
            output_w => output_w,
            output_h => output_h,
            initial_offset => output_initial_offset,
            
            conv_complete => s_conv_complete,
            conv_idle => conv_idle,
            clk => clk,
            rst => rst
        );

end Behavioral;
