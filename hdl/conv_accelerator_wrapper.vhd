----------------------------------------------------------------------------------
-- Full Accelerator Wrapper with config unit
--
-- Gregory Ling, 2024
----------------------------------------------------------------------------------

library work;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.MATH_REAL.ALL;

entity conv_accelerator_wrapper is
    generic(
        C_AXI_ADDR_WIDTH : integer := 9; -- 2^(C_AXI_ADDR_WIDTH-2) registers
        C_AXI_DATA_WIDTH : integer := 32; -- Fixed by AXI-lite spec
        DIM_WIDTH : integer := 12; -- Max dim size is 2048 in a dense layer
        INPUT_ADDR_WIDTH : integer := 17; -- Max input size is 60*60*32 < 2^17
        FILTER_ADDR_WIDTH : integer := 11; -- Max filter size is 2048 <= 2^11
        OUTPUT_ADDR_WIDTH : integer := 17; -- Max output size is 60*60*32 < 2^17
        INPUT_BRAM_ADDR_WIDTH : integer := 15; -- Word address width to the BRAM interfaces, must be kept in sync with ADDR_WIDTH, BRAM_DATA_WIDTH, and MAC_DATA_WIDTH!!!
        FILTER_BRAM_ADDR_WIDTH : integer := 9; -- Word address width to the BRAM interfaces, must be kept in sync with ADDR_WIDTH, BRAM_DATA_WIDTH, and MAC_DATA_WIDTH!!!
        OUTPUT_BRAM_ADDR_WIDTH : integer := 15; -- Word address width to the BRAM interfaces, must be kept in sync with ADDR_WIDTH, BRAM_DATA_WIDTH, and MAC_DATA_WIDTH!!!
        BRAM_DATA_WIDTH : integer := 32; -- Data width of raw BRAM interface
        MAC_DATA_WIDTH : integer := 8; -- Data width of each MAC input operand, defaults to int8. Supports sub-byte indexing, must be power of 2 and less than BRAM_DATA_WIDTH
        MAC_OUTPUT_DATA_WIDTH : integer := 32 -- Data width of the raw output of the MAC unit
    );
    port(
        -- AXI4LITE interface for configuration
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

        -- BRAM blocks for high speed memory access
        -- --------- ME: BRAM ports interpretation ------------ 
        -- addr : address selecting which memory we are accessing
        -- din  : the data we are writing in memory (if we are) 
        -- dout : the data we are reading from memory (subject to latency)
        -- en   : disconnecting BRAM from power to save memory
        -- we   : controls weather we are writing to memory or reading. (this is a vector to enable byte writes)
        -- rst  : resetting the BRAM
        -- clc  : clock to BRAM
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

        accelerator_controls_activation_bram : out std_logic;
        invert_output_banks : out std_logic;
        invert_filter_banks : out std_logic
    );    
end conv_accelerator_wrapper;

architecture Behavioral of conv_accelerator_wrapper is

    -- ME: these attributes are just here so in vivado's GUI, these ports look grouped
    attribute X_INTERFACE_INFO : STRING;
    attribute X_INTERFACE_MODE : STRING;

    attribute X_INTERFACE_INFO of BRAM_INPUT_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_INPUT ADDR";
    attribute X_INTERFACE_INFO of BRAM_INPUT_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_INPUT CLK";
    attribute X_INTERFACE_INFO of BRAM_INPUT_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_INPUT DIN";
    attribute X_INTERFACE_INFO of BRAM_INPUT_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_INPUT DOUT";
    attribute X_INTERFACE_INFO of BRAM_INPUT_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_INPUT EN";
    attribute X_INTERFACE_INFO of BRAM_INPUT_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_INPUT WE";
    attribute X_INTERFACE_INFO of BRAM_INPUT_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_INPUT RST";
    attribute X_INTERFACE_MODE of BRAM_INPUT_addr:  SIGNAL is "Master"; 

    attribute X_INTERFACE_INFO of BRAM_FILTER00_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER00 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER00_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER00 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER00_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER00 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER00_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER00 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER00_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER00 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER00_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER00 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER00_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER00 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER00_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER01_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER01 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER01_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER01 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER01_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER01 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER01_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER01 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER01_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER01 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER01_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER01 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER01_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER01 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER01_addr:  SIGNAL is "Master";                                    
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER02_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER02 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER02_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER02 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER02_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER02 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER02_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER02 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER02_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER02 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER02_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER02 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER02_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER02 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER02_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER03_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER03 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER03_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER03 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER03_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER03 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER03_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER03 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER03_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER03 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER03_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER03 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER03_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER03 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER03_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER04_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER04 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER04_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER04 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER04_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER04 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER04_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER04 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER04_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER04 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER04_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER04 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER04_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER04 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER04_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER05_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER05 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER05_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER05 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER05_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER05 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER05_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER05 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER05_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER05 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER05_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER05 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER05_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER05 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER05_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER06_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER06 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER06_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER06 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER06_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER06 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER06_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER06 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER06_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER06 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER06_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER06 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER06_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER06 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER06_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER07_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER07 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER07_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER07 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER07_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER07 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER07_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER07 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER07_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER07 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER07_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER07 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER07_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER07 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER07_addr:  SIGNAL is "Master";                                     
                                                                                                                 
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER08_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER08 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER08_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER08 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER08_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER08 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER08_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER08 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER08_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER08 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER08_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER08 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER08_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER08 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER08_addr:  SIGNAL is "Master";                                    
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER09_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER09 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER09_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER09 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER09_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER09 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER09_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER09 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER09_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER09 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER09_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER09 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER09_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER09 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER09_addr:  SIGNAL is "Master";                                     

    attribute X_INTERFACE_INFO of BRAM_FILTER10_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER10 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER10_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER10 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER10_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER10 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER10_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER10 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER10_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER10 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER10_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER10 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER10_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER10 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER10_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER11_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER11 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER11_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER11 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER11_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER11 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER11_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER11 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER11_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER11 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER11_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER11 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER11_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER11 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER11_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER12_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER12 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER12_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER12 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER12_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER12 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER12_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER12 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER12_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER12 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER12_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER12 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER12_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER12 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER12_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER13_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER13 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER13_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER13 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER13_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER13 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER13_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER13 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER13_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER13 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER13_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER13 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER13_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER13 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER13_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER14_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER14 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER14_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER14 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER14_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER14 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER14_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER14 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER14_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER14 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER14_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER14 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER14_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER14 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER14_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER15_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER15 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER15_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER15 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER15_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER15 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER15_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER15 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER15_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER15 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER15_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER15 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER15_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER15 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER15_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER16_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER16 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER16_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER16 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER16_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER16 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER16_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER16 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER16_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER16 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER16_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER16 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER16_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER16 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER16_addr:  SIGNAL is "Master";                                     
                                                                                                                 
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER17_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER17 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER17_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER17 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER17_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER17 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER17_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER17 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER17_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER17 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER17_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER17 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER17_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER17 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER17_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER18_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER18 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER18_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER18 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER18_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER18 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER18_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER18 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER18_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER18 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER18_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER18 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER18_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER18 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER18_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER19_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER19 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER19_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER19 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER19_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER19 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER19_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER19 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER19_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER19 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER19_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER19 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER19_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER19 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER19_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER20_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER20 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER20_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER20 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER20_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER20 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER20_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER20 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER20_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER20 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER20_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER20 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER20_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER20 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER20_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER21_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER21 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER21_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER21 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER21_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER21 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER21_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER21 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER21_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER21 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER21_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER21 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER21_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER21 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER21_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER22_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER22 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER22_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER22 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER22_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER22 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER22_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER22 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER22_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER22 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER22_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER22 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER22_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER22 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER22_addr:  SIGNAL is "Master";                                     
                                                                                                                
    attribute X_INTERFACE_INFO of BRAM_FILTER23_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER23 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER23_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER23 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER23_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER23 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER23_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER23 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER23_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER23 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER23_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER23 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER23_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER23 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER23_addr:  SIGNAL is "Master";                                    
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER24_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER24 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER24_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER24 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER24_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER24 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER24_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER24 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER24_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER24 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER24_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER24 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER24_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER24 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER24_addr:  SIGNAL is "Master";                                   
                                                                                                                
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER25_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER25 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER25_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER25 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER25_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER25 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER25_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER25 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER25_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER25 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER25_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER25 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER25_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER25 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER25_addr:  SIGNAL is "Master";                               
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER26_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER26 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER26_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER26 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER26_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER26 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER26_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER26 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER26_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER26 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER26_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER26 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER26_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER26 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER26_addr:  SIGNAL is "Master";                           
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER27_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER27 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER27_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER27 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER27_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER27 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER27_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER27 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER27_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER27 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER27_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER27 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER27_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER27 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER27_addr:  SIGNAL is "Master";                        
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER28_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER28 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER28_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER28 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER28_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER28 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER28_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER28 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER28_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER28 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER28_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER28 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER28_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER28 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER28_addr:  SIGNAL is "Master";                                   
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER29_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER29 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER29_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER29 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER29_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER29 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER29_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER29 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER29_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER29 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER29_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER29 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER29_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER29 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER29_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER30_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER30 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER30_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER30 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER30_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER30 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER30_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER30 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER30_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER30 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER30_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER30 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER30_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER30 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER30_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER31_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER31 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER31_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER31 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER31_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER31 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER31_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER31 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER31_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER31 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER31_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER31 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER31_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER31 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER31_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER32_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER32 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER32_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER32 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER32_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER32 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER32_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER32 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER32_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER32 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER32_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER32 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER32_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER32 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER32_addr:  SIGNAL is "Master";                                    
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER33_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER33 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER33_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER33 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER33_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER33 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER33_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER33 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER33_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER33 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER33_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER33 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER33_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER33 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER33_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER34_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER34 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER34_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER34 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER34_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER34 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER34_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER34 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER34_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER34 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER34_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER34 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER34_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER34 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER34_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER35_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER35 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER35_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER35 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER35_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER35 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER35_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER35 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER35_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER35 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER35_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER35 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER35_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER35 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER35_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER36_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER36 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER36_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER36 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER36_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER36 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER36_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER36 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER36_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER36 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER36_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER36 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER36_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER36 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER36_addr:  SIGNAL is "Master";                                     
                                                                                                                 
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER37_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER37 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER37_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER37 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER37_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER37 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER37_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER37 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER37_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER37 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER37_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER37 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER37_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER37 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER37_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER38_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER38 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER38_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER38 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER38_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER38 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER38_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER38 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER38_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER38 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER38_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER38 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER38_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER38 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER38_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER39_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER39 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER39_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER39 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER39_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER39 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER39_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER39 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER39_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER39 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER39_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER39 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER39_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER39 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER39_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER40_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER40 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER40_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER40 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER40_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER40 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER40_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER40 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER40_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER40 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER40_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER40 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER40_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER40 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER40_addr:  SIGNAL is "Master";                                    
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER41_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER41 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER41_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER41 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER41_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER41 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER41_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER41 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER41_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER41 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER41_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER41 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER41_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER41 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER41_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER42_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER42 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER42_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER42 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER42_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER42 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER42_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER42 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER42_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER42 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER42_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER42 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER42_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER42 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER42_addr:  SIGNAL is "Master";                                    
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER43_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER43 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER43_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER43 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER43_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER43 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER43_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER43 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER43_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER43 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER43_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER43 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER43_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER43 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER43_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER44_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER44 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER44_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER44 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER44_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER44 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER44_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER44 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER44_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER44 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER44_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER44 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER44_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER44 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER44_addr:  SIGNAL is "Master";                                     
                                                                                                                 
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER45_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER45 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER45_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER45 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER45_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER45 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER45_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER45 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER45_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER45 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER45_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER45 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER45_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER45 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER45_addr:  SIGNAL is "Master";                                    
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER46_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER46 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER46_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER46 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER46_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER46 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER46_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER46 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER46_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER46 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER46_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER46 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER46_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER46 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER46_addr:  SIGNAL is "Master";                                    
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER47_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER47 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER47_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER47 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER47_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER47 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER47_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER47 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER47_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER47 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER47_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER47 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER47_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER47 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER47_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER48_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER48 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER48_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER48 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER48_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER48 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER48_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER48 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER48_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER48 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER48_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER48 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER48_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER48 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER48_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER49_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER49 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER49_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER49 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER49_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER49 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER49_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER49 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER49_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER49 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER49_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER49 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER49_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER49 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER49_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER50_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER50 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER50_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER50 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER50_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER50 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER50_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER50 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER50_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER50 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER50_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER50 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER50_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER50 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER50_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER51_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER51 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER51_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER51 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER51_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER51 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER51_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER51 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER51_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER51 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER51_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER51 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER51_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER51 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER51_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER52_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER52 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER52_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER52 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER52_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER52 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER52_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER52 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER52_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER52 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER52_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER52 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER52_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER52 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER52_addr:  SIGNAL is "Master";                                     
                                                                                                                 
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER53_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER53 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER53_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER53 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER53_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER53 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER53_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER53 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER53_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER53 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER53_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER53 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER53_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER53 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER53_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER54_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER54 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER54_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER54 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER54_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER54 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER54_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER54 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER54_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER54 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER54_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER54 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER54_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER54 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER54_addr:  SIGNAL is "Master";                                    
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER55_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER55 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER55_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER55 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER55_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER55 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER55_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER55 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER55_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER55 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER55_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER55 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER55_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER55 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER55_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER56_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER56 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER56_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER56 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER56_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER56 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER56_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER56 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER56_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER56 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER56_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER56 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER56_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER56 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER56_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER57_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER57 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER57_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER57 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER57_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER57 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER57_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER57 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER57_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER57 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER57_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER57 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER57_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER57 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER57_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER58_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER58 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER58_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER58 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER58_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER58 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER58_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER58 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER58_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER58 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER58_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER58 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER58_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER58 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER58_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER59_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER59 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER59_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER59 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER59_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER59 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER59_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER59 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER59_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER59 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER59_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER59 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER59_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER59 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER59_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER60_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER60 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER60_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER60 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER60_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER60 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER60_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER60 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER60_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER60 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER60_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER60 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER60_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER60 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER60_addr:  SIGNAL is "Master";                                     
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER61_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER61 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER61_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER61 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER61_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER61 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER61_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER61 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER61_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER61 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER61_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER61 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER61_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER61 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER61_addr:  SIGNAL is "Master";                                     
                                                                                                                
    attribute X_INTERFACE_INFO of BRAM_FILTER62_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER62 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER62_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER62 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER62_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER62 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER62_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER62 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER62_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER62 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER62_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER62 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER62_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER62 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER62_addr:  SIGNAL is "Master";                                    
                                                                                                                 
    attribute X_INTERFACE_INFO of BRAM_FILTER63_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER63 ADDR";
    attribute X_INTERFACE_INFO of BRAM_FILTER63_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER63 CLK";
    attribute X_INTERFACE_INFO of BRAM_FILTER63_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER63 DIN";
    attribute X_INTERFACE_INFO of BRAM_FILTER63_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER63 DOUT";
    attribute X_INTERFACE_INFO of BRAM_FILTER63_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER63 EN";
    attribute X_INTERFACE_INFO of BRAM_FILTER63_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER63 WE";
    attribute X_INTERFACE_INFO of BRAM_FILTER63_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_FILTER63 RST";
    attribute X_INTERFACE_MODE of BRAM_FILTER63_addr:  SIGNAL is "Master";                                    



    attribute X_INTERFACE_INFO of BRAM_OUTPUT_addr:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_OUTPUT ADDR";
    attribute X_INTERFACE_INFO of BRAM_OUTPUT_clk:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_OUTPUT CLK";
    attribute X_INTERFACE_INFO of BRAM_OUTPUT_din:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_OUTPUT DIN";
    attribute X_INTERFACE_INFO of BRAM_OUTPUT_dout:  SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_OUTPUT DOUT";
    attribute X_INTERFACE_INFO of BRAM_OUTPUT_en:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_OUTPUT EN";
    attribute X_INTERFACE_INFO of BRAM_OUTPUT_we:    SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_OUTPUT WE";
    attribute X_INTERFACE_INFO of BRAM_OUTPUT_rst:   SIGNAL is "xilinx.com:interface:bram_rtl:1.0 BRAM_OUTPUT RST";
    attribute X_INTERFACE_MODE of BRAM_OUTPUT_addr:  SIGNAL is "Master"; 

    signal s_conv_complete : std_logic;
    signal s_conv_idle : std_logic;
    signal s_reset: std_logic;
    signal s_clk : std_logic;

    -- ME: These are all controlled by the config unit registers
    signal s_max_pooling : std_logic;
    signal s_relu : std_logic;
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
    signal s_mac00_bias : std_logic_vector(31 downto 0);
    signal s_mac01_bias : std_logic_vector(31 downto 0);
    signal s_mac02_bias : std_logic_vector(31 downto 0);
    signal s_mac03_bias : std_logic_vector(31 downto 0);
    signal s_mac04_bias : std_logic_vector(31 downto 0);
    signal s_mac05_bias : std_logic_vector(31 downto 0);
    signal s_mac06_bias : std_logic_vector(31 downto 0);
    signal s_mac07_bias : std_logic_vector(31 downto 0);
    signal s_mac08_bias : std_logic_vector(31 downto 0);
    signal s_mac09_bias : std_logic_vector(31 downto 0);
    signal s_mac10_bias : std_logic_vector(31 downto 0);
    signal s_mac11_bias : std_logic_vector(31 downto 0);
    signal s_mac12_bias : std_logic_vector(31 downto 0);
    signal s_mac13_bias : std_logic_vector(31 downto 0);
    signal s_mac14_bias : std_logic_vector(31 downto 0);
    signal s_mac15_bias : std_logic_vector(31 downto 0);
    signal s_mac16_bias : std_logic_vector(31 downto 0);
    signal s_mac17_bias : std_logic_vector(31 downto 0);
    signal s_mac18_bias : std_logic_vector(31 downto 0);
    signal s_mac19_bias : std_logic_vector(31 downto 0);
    signal s_mac20_bias : std_logic_vector(31 downto 0);
    signal s_mac21_bias : std_logic_vector(31 downto 0);
    signal s_mac22_bias : std_logic_vector(31 downto 0);
    signal s_mac23_bias : std_logic_vector(31 downto 0);
    signal s_mac24_bias : std_logic_vector(31 downto 0);
    signal s_mac25_bias : std_logic_vector(31 downto 0);
    signal s_mac26_bias : std_logic_vector(31 downto 0);
    signal s_mac27_bias : std_logic_vector(31 downto 0);
    signal s_mac28_bias : std_logic_vector(31 downto 0);
    signal s_mac29_bias : std_logic_vector(31 downto 0);
    signal s_mac30_bias : std_logic_vector(31 downto 0);
    signal s_mac31_bias : std_logic_vector(31 downto 0);
    signal s_mac32_bias : std_logic_vector(31 downto 0);
    signal s_mac33_bias : std_logic_vector(31 downto 0);
    signal s_mac34_bias : std_logic_vector(31 downto 0);
    signal s_mac35_bias : std_logic_vector(31 downto 0);
    signal s_mac36_bias : std_logic_vector(31 downto 0);
    signal s_mac37_bias : std_logic_vector(31 downto 0);
    signal s_mac38_bias : std_logic_vector(31 downto 0);
    signal s_mac39_bias : std_logic_vector(31 downto 0);
    signal s_mac40_bias : std_logic_vector(31 downto 0);
    signal s_mac41_bias : std_logic_vector(31 downto 0);
    signal s_mac42_bias : std_logic_vector(31 downto 0);
    signal s_mac43_bias : std_logic_vector(31 downto 0);
    signal s_mac44_bias : std_logic_vector(31 downto 0);
    signal s_mac45_bias : std_logic_vector(31 downto 0);
    signal s_mac46_bias : std_logic_vector(31 downto 0);
    signal s_mac47_bias : std_logic_vector(31 downto 0);
    signal s_mac48_bias : std_logic_vector(31 downto 0);
    signal s_mac49_bias : std_logic_vector(31 downto 0);
    signal s_mac50_bias : std_logic_vector(31 downto 0);
    signal s_mac51_bias : std_logic_vector(31 downto 0);
    signal s_mac52_bias : std_logic_vector(31 downto 0);
    signal s_mac53_bias : std_logic_vector(31 downto 0);
    signal s_mac54_bias : std_logic_vector(31 downto 0);
    signal s_mac55_bias : std_logic_vector(31 downto 0);
    signal s_mac56_bias : std_logic_vector(31 downto 0);
    signal s_mac57_bias : std_logic_vector(31 downto 0);
    signal s_mac58_bias : std_logic_vector(31 downto 0);
    signal s_mac59_bias : std_logic_vector(31 downto 0);
    signal s_mac60_bias : std_logic_vector(31 downto 0);
    signal s_mac61_bias : std_logic_vector(31 downto 0);
    signal s_mac62_bias : std_logic_vector(31 downto 0);
    signal s_mac63_bias : std_logic_vector(31 downto 0);
    signal s_q_scale : std_logic_vector(MAC_OUTPUT_DATA_WIDTH-1 downto 0);
    signal s_q_zero : std_logic_vector(MAC_DATA_WIDTH-1 downto 0);

    attribute mark_debug : string;
    attribute mark_debug of s_max_pooling : signal is "true";
    attribute mark_debug of s_relu : signal is "true";
    attribute mark_debug of s_filter_w: signal is "true"; 
    attribute mark_debug of s_filter_h: signal is "true"; 
    attribute mark_debug of s_filter_c: signal is "true";
    attribute mark_debug of s_output_w: signal is "true"; 
    attribute mark_debug of s_output_h: signal is "true";
    attribute mark_debug of s_input_end_diff_fw: signal is "true"; 
    attribute mark_debug of s_input_end_diff_fh: signal is "true"; 
    attribute mark_debug of s_input_end_diff_fc: signal is "true"; 
    attribute mark_debug of s_input_end_diff_ow: signal is "true"; 
    attribute mark_debug of s_output_elements_per_channel: signal is "true";
    attribute mark_debug of s_output_initial_offset: signal is "true";
    attribute mark_debug of s_mac00_bias: signal is "true";
    attribute mark_debug of s_mac01_bias: signal is "true";
    attribute mark_debug of s_mac02_bias: signal is "true";
    attribute mark_debug of s_mac03_bias: signal is "true";
    attribute mark_debug of s_q_scale: signal is "true";
    attribute mark_debug of s_q_zero: signal is "true";
begin

    -- s_reset <= not S_AXI_LITE_ARESETN; 
    s_reset <= S_AXI_LITE_ARESETN; -- template had it inverted, but I have everyhing active low, soo changing it
    s_clk <= S_AXI_LITE_ACLK;

    -- AXI LITE configuration registers

    g_config: entity work.conv_config
        generic map(
            C_AXI_ADDR_WIDTH => C_AXI_ADDR_WIDTH,
            C_AXI_DATA_WIDTH => C_AXI_DATA_WIDTH,
            DIM_WIDTH => DIM_WIDTH,
            INPUT_ADDR_WIDTH => INPUT_ADDR_WIDTH,
            FILTER_ADDR_WIDTH => FILTER_ADDR_WIDTH,
            OUTPUT_ADDR_WIDTH => OUTPUT_ADDR_WIDTH,
            MAC_OUTPUT_DATA_WIDTH => MAC_OUTPUT_DATA_WIDTH,
            MAC_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            S_AXI_LITE_ACLK => S_AXI_LITE_ACLK,
            S_AXI_LITE_ARESETN => S_AXI_LITE_ARESETN,
            S_AXI_LITE_AWVALID => S_AXI_LITE_AWVALID,
            S_AXI_LITE_AWREADY => S_AXI_LITE_AWREADY,
            S_AXI_LITE_AWADDR => S_AXI_LITE_AWADDR,
            S_AXI_LITE_AWPROT => S_AXI_LITE_AWPROT,
            S_AXI_LITE_WVALID => S_AXI_LITE_WVALID,
            S_AXI_LITE_WREADY => S_AXI_LITE_WREADY,
            S_AXI_LITE_WDATA => S_AXI_LITE_WDATA,
            S_AXI_LITE_WSTRB => S_AXI_LITE_WSTRB,
            S_AXI_LITE_BVALID => S_AXI_LITE_BVALID,
            S_AXI_LITE_BREADY => S_AXI_LITE_BREADY,
            S_AXI_LITE_BRESP => S_AXI_LITE_BRESP,
            S_AXI_LITE_ARVALID => S_AXI_LITE_ARVALID,
            S_AXI_LITE_ARREADY => S_AXI_LITE_ARREADY,
            S_AXI_LITE_ARADDR => S_AXI_LITE_ARADDR,
            S_AXI_LITE_ARPROT => S_AXI_LITE_ARPROT,
            S_AXI_LITE_RVALID => S_AXI_LITE_RVALID,
            S_AXI_LITE_RREADY => S_AXI_LITE_RREADY,
            S_AXI_LITE_RDATA => S_AXI_LITE_RDATA,
            S_AXI_LITE_RRESP => S_AXI_LITE_RRESP,
            
            -- Configuration signals
            conv_idle => s_conv_idle,
            accelerator_controls_activation_bram => accelerator_controls_activation_bram,
            swap_activations => invert_output_banks,
            swap_filters => invert_filter_banks,
            relu => s_relu,
            max_pooling => s_max_pooling,
            filter_w => s_filter_w,
            filter_h => s_filter_h,
            filter_c => s_filter_c,
            output_w => s_output_w,
            output_h => s_output_h,
            input_end_diff_fw => s_input_end_diff_fw,
            input_end_diff_fh => s_input_end_diff_fh,
            input_end_diff_fc => s_input_end_diff_fc,
            input_end_diff_ow => s_input_end_diff_ow,
            output_elements_per_channel => s_output_elements_per_channel,
            output_initial_offset => s_output_initial_offset,
            mac00_bias => s_mac00_bias,
            mac02_bias => s_mac02_bias,
            mac01_bias => s_mac01_bias,
            mac03_bias => s_mac03_bias,
            mac04_bias => s_mac04_bias,
            mac05_bias => s_mac05_bias,
            mac06_bias => s_mac06_bias,
            mac07_bias => s_mac07_bias,
            mac08_bias => s_mac08_bias,
            mac09_bias => s_mac09_bias,
            mac10_bias => s_mac10_bias,
            mac11_bias => s_mac11_bias,
            mac12_bias => s_mac12_bias,
            mac13_bias => s_mac13_bias,
            mac14_bias => s_mac14_bias,
            mac15_bias => s_mac15_bias,
            mac16_bias => s_mac16_bias,
            mac17_bias => s_mac17_bias,
            mac18_bias => s_mac18_bias,
            mac19_bias => s_mac19_bias,
            mac20_bias => s_mac20_bias,
            mac21_bias => s_mac21_bias,
            mac22_bias => s_mac22_bias,
            mac23_bias => s_mac23_bias,
            mac24_bias => s_mac24_bias,
            mac25_bias => s_mac25_bias,
            mac26_bias => s_mac26_bias,
            mac27_bias => s_mac27_bias,
            mac28_bias => s_mac28_bias,
            mac29_bias => s_mac29_bias,
            mac30_bias => s_mac30_bias,
            mac31_bias => s_mac31_bias,
            mac32_bias => s_mac32_bias,
            mac33_bias => s_mac33_bias,
            mac34_bias => s_mac34_bias,
            mac35_bias => s_mac35_bias,
            mac36_bias => s_mac36_bias,
            mac37_bias => s_mac37_bias,
            mac38_bias => s_mac38_bias,
            mac39_bias => s_mac39_bias,
            mac40_bias => s_mac40_bias,
            mac41_bias => s_mac41_bias,
            mac42_bias => s_mac42_bias,
            mac43_bias => s_mac43_bias,
            mac44_bias => s_mac44_bias,
            mac45_bias => s_mac45_bias,
            mac46_bias => s_mac46_bias,
            mac47_bias => s_mac47_bias,
            mac48_bias => s_mac48_bias,
            mac49_bias => s_mac49_bias,
            mac50_bias => s_mac50_bias,
            mac51_bias => s_mac51_bias,
            mac52_bias => s_mac52_bias,
            mac53_bias => s_mac53_bias,
            mac54_bias => s_mac54_bias,
            mac55_bias => s_mac55_bias,
            mac56_bias => s_mac56_bias,
            mac57_bias => s_mac57_bias,
            mac58_bias => s_mac58_bias,
            mac59_bias => s_mac59_bias,
            mac60_bias => s_mac60_bias,
            mac61_bias => s_mac61_bias,
            mac62_bias => s_mac62_bias,
            mac63_bias => s_mac63_bias,
            q_scale => s_q_scale,
            q_zero => s_q_zero,
            
            -- It looks like we are going to read this register to see if convolution is complete (so we can poll it)
            -- each time it is complete, we set the config values of the next layer
            -- ALSO part of it is swapping the filter and output/input banks when necessary
            conv_complete => s_conv_complete
        );

    g_conv_accel: entity work.conv_accelerator
        generic map(
            DIM_WIDTH => DIM_WIDTH,
            INPUT_ADDR_WIDTH => INPUT_ADDR_WIDTH,
            FILTER_ADDR_WIDTH => FILTER_ADDR_WIDTH,
            OUTPUT_ADDR_WIDTH => OUTPUT_ADDR_WIDTH,
            INPUT_BRAM_ADDR_WIDTH => INPUT_BRAM_ADDR_WIDTH,
            FILTER_BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUTPUT_BRAM_ADDR_WIDTH => OUTPUT_BRAM_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            MAC_DATA_WIDTH => MAC_DATA_WIDTH,
            MAC_OUTPUT_DATA_WIDTH => MAC_OUTPUT_DATA_WIDTH
        )
        port map(
            -- Configuration values from conv_config unit
            relu => s_relu,
            max_pooling => s_max_pooling,
            filter_w => s_filter_w,
            filter_h => s_filter_h,
            filter_c => s_filter_c,
            output_w => s_output_w,
            output_h => s_output_h,
            input_end_diff_fw => s_input_end_diff_fw,
            input_end_diff_fh => s_input_end_diff_fh,
            input_end_diff_fc => s_input_end_diff_fc,
            input_end_diff_ow => s_input_end_diff_ow,
            output_elements_per_channel => s_output_elements_per_channel,
            output_initial_offset => s_output_initial_offset,
            mac00_bias => s_mac00_bias,
            mac01_bias => s_mac01_bias,
            mac02_bias => s_mac02_bias,
            mac03_bias => s_mac03_bias,
            mac04_bias => s_mac04_bias,
            mac05_bias => s_mac05_bias,
            mac06_bias => s_mac06_bias,
            mac07_bias => s_mac07_bias,
            mac08_bias => s_mac08_bias,
            mac09_bias => s_mac09_bias,
            mac10_bias => s_mac10_bias,
            mac11_bias => s_mac11_bias,
            mac12_bias => s_mac12_bias,
            mac13_bias => s_mac13_bias,
            mac14_bias => s_mac14_bias,
            mac15_bias => s_mac15_bias,
            mac16_bias => s_mac16_bias,
            mac17_bias => s_mac17_bias,
            mac18_bias => s_mac18_bias,
            mac19_bias => s_mac19_bias,
            mac20_bias => s_mac20_bias,
            mac21_bias => s_mac21_bias,
            mac22_bias => s_mac22_bias,
            mac23_bias => s_mac23_bias,
            mac24_bias => s_mac24_bias,
            mac25_bias => s_mac25_bias,
            mac26_bias => s_mac26_bias,
            mac27_bias => s_mac27_bias,
            mac28_bias => s_mac28_bias,
            mac29_bias => s_mac29_bias,
            mac30_bias => s_mac30_bias,
            mac31_bias => s_mac31_bias,
            mac32_bias => s_mac32_bias,
            mac33_bias => s_mac33_bias,
            mac34_bias => s_mac34_bias,
            mac35_bias => s_mac35_bias,
            mac36_bias => s_mac36_bias,
            mac37_bias => s_mac37_bias,
            mac38_bias => s_mac38_bias,
            mac39_bias => s_mac39_bias,
            mac40_bias => s_mac40_bias,
            mac41_bias => s_mac41_bias,
            mac42_bias => s_mac42_bias,
            mac43_bias => s_mac43_bias,
            mac44_bias => s_mac44_bias,
            mac45_bias => s_mac45_bias,
            mac46_bias => s_mac46_bias,
            mac47_bias => s_mac47_bias,
            mac48_bias => s_mac48_bias,
            mac49_bias => s_mac49_bias,
            mac50_bias => s_mac50_bias,
            mac51_bias => s_mac51_bias,
            mac52_bias => s_mac52_bias,
            mac53_bias => s_mac53_bias,
            mac54_bias => s_mac54_bias,
            mac55_bias => s_mac55_bias,
            mac56_bias => s_mac56_bias,
            mac57_bias => s_mac57_bias,
            mac58_bias => s_mac58_bias,
            mac59_bias => s_mac59_bias,
            mac60_bias => s_mac60_bias,
            mac61_bias => s_mac61_bias,
            mac62_bias => s_mac62_bias,
            mac63_bias => s_mac63_bias,
            q_scale => s_q_scale,
            q_zero => s_q_zero,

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

            BRAM_OUTPUT_addr => BRAM_OUTPUT_addr,
            BRAM_OUTPUT_din => BRAM_OUTPUT_din,
            BRAM_OUTPUT_dout => BRAM_OUTPUT_dout,
            BRAM_OUTPUT_en => BRAM_OUTPUT_en,
            BRAM_OUTPUT_we => BRAM_OUTPUT_we,
            BRAM_OUTPUT_rst => BRAM_OUTPUT_rst,
            BRAM_OUTPUT_clk => BRAM_OUTPUT_clk,

            TEST_s_index_gen_m_axis_tready => open,
            TEST_s_index_gen_m_axis_tdata_input_addr => open,
            TEST_s_index_gen_m_axis_tdata_filter_addr => open,
            TEST_s_index_gen_m_axis_tlast => open,
            TEST_s_index_gen_m_axis_tvalid => open,

            TEST_s_mac00_s_axis_tready => open,
            TEST_s_mac00_s_axis_tdata => open,
            TEST_s_mac00_s_axis_tlast => open,
            TEST_s_mac00_s_axis_tvalid => open,
            TEST_s_mac01_s_axis_tready => open,
            TEST_s_mac01_s_axis_tdata => open,
            TEST_s_mac01_s_axis_tlast => open,
            TEST_s_mac01_s_axis_tvalid => open,
            TEST_s_mac02_s_axis_tready => open,
            TEST_s_mac02_s_axis_tdata => open,
            TEST_s_mac02_s_axis_tlast => open,
            TEST_s_mac02_s_axis_tvalid => open,
            TEST_s_mac03_s_axis_tready => open,
            TEST_s_mac03_s_axis_tdata => open,
            TEST_s_mac03_s_axis_tlast => open,
            TEST_s_mac03_s_axis_tvalid => open,

            TEST_s_mac00_m_axis_tready => open,
            TEST_s_mac00_m_axis_tdata => open,
            TEST_s_mac00_m_axis_tlast => open,
            TEST_s_mac00_m_axis_tvalid => open,
            TEST_s_mac01_m_axis_tready => open,
            TEST_s_mac01_m_axis_tdata => open,
            TEST_s_mac01_m_axis_tlast => open,
            TEST_s_mac01_m_axis_tvalid => open,
            TEST_s_mac02_m_axis_tready => open,
            TEST_s_mac02_m_axis_tdata => open,
            TEST_s_mac02_m_axis_tlast => open,
            TEST_s_mac02_m_axis_tvalid => open,
            TEST_s_mac03_m_axis_tready => open,
            TEST_s_mac03_m_axis_tdata => open,
            TEST_s_mac03_m_axis_tlast => open,
            TEST_s_mac03_m_axis_tvalid => open,

            TEST_s_out_combiner_m_axis_tready => open,
            TEST_s_out_combiner_m_axis_tdata => open,
            TEST_s_out_combiner_m_axis_tlast => open,
            TEST_s_out_combiner_m_axis_tid => open,
            TEST_s_out_combiner_m_axis_tvalid => open,

            TEST_s_dequantization_m_axis_tready => open,
            TEST_s_dequantization_m_axis_tdata => open,
            TEST_s_dequantization_m_axis_tlast => open,
            TEST_s_dequantization_m_axis_tid => open,
            TEST_s_dequantization_m_axis_tvalid => open,

            conv_complete => s_conv_complete,
            conv_idle => s_conv_idle,
            rst => s_reset,
            clk => s_clk
        );


end Behavioral;
