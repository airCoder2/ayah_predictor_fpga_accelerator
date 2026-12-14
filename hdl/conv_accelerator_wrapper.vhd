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
        C_AXI_ADDR_WIDTH : integer := 8; -- 2^(C_AXI_ADDR_WIDTH-2) registers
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
        swap_activations : out std_logic;
        swap_filters : out std_logic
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
    signal s_mac0_bias : std_logic_vector(31 downto 0);
    signal s_mac1_bias : std_logic_vector(31 downto 0);
    signal s_mac2_bias : std_logic_vector(31 downto 0);
    signal s_mac3_bias : std_logic_vector(31 downto 0);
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
    attribute mark_debug of s_mac0_bias: signal is "true";
    attribute mark_debug of s_mac1_bias: signal is "true";
    attribute mark_debug of s_mac2_bias: signal is "true";
    attribute mark_debug of s_mac3_bias: signal is "true";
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
            swap_activations => swap_activations,
            swap_filters => swap_filters,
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
            mac0_bias => s_mac0_bias,
            mac2_bias => s_mac2_bias,
            mac1_bias => s_mac1_bias,
            mac3_bias => s_mac3_bias,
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
            mac0_bias => s_mac0_bias,
            mac1_bias => s_mac1_bias,
            mac2_bias => s_mac2_bias,
            mac3_bias => s_mac3_bias,
            q_scale => s_q_scale,
            q_zero => s_q_zero,

            BRAM_INPUT_addr => BRAM_INPUT_addr,
            BRAM_INPUT_din => BRAM_INPUT_din,
            BRAM_INPUT_dout => BRAM_INPUT_dout,
            BRAM_INPUT_en => BRAM_INPUT_en,
            BRAM_INPUT_we => BRAM_INPUT_we,
            BRAM_INPUT_rst => BRAM_INPUT_rst,
            BRAM_INPUT_clk => BRAM_INPUT_clk,

            BRAM_FILTER0_addr => BRAM_FILTER0_addr,
            BRAM_FILTER0_din => BRAM_FILTER0_din,
            BRAM_FILTER0_dout => BRAM_FILTER0_dout,
            BRAM_FILTER0_en => BRAM_FILTER0_en,
            BRAM_FILTER0_we => BRAM_FILTER0_we,
            BRAM_FILTER0_rst => BRAM_FILTER0_rst,
            BRAM_FILTER0_clk => BRAM_FILTER0_clk,

            BRAM_FILTER1_addr => BRAM_FILTER1_addr,
            BRAM_FILTER1_din => BRAM_FILTER1_din,
            BRAM_FILTER1_dout => BRAM_FILTER1_dout,
            BRAM_FILTER1_en => BRAM_FILTER1_en,
            BRAM_FILTER1_we => BRAM_FILTER1_we,
            BRAM_FILTER1_rst => BRAM_FILTER1_rst,
            BRAM_FILTER1_clk => BRAM_FILTER1_clk,

            BRAM_FILTER2_addr => BRAM_FILTER2_addr,
            BRAM_FILTER2_din => BRAM_FILTER2_din,
            BRAM_FILTER2_dout => BRAM_FILTER2_dout,
            BRAM_FILTER2_en => BRAM_FILTER2_en,
            BRAM_FILTER2_we => BRAM_FILTER2_we,
            BRAM_FILTER2_rst => BRAM_FILTER2_rst,
            BRAM_FILTER2_clk => BRAM_FILTER2_clk,

            BRAM_FILTER3_addr => BRAM_FILTER3_addr,
            BRAM_FILTER3_din => BRAM_FILTER3_din,
            BRAM_FILTER3_dout => BRAM_FILTER3_dout,
            BRAM_FILTER3_en => BRAM_FILTER3_en,
            BRAM_FILTER3_we => BRAM_FILTER3_we,
            BRAM_FILTER3_rst => BRAM_FILTER3_rst,
            BRAM_FILTER3_clk => BRAM_FILTER3_clk,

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

            TEST_s_mac0_s_axis_tready => open,
            TEST_s_mac0_s_axis_tdata => open,
            TEST_s_mac0_s_axis_tlast => open,
            TEST_s_mac0_s_axis_tvalid => open,
            TEST_s_mac1_s_axis_tready => open,
            TEST_s_mac1_s_axis_tdata => open,
            TEST_s_mac1_s_axis_tlast => open,
            TEST_s_mac1_s_axis_tvalid => open,
            TEST_s_mac2_s_axis_tready => open,
            TEST_s_mac2_s_axis_tdata => open,
            TEST_s_mac2_s_axis_tlast => open,
            TEST_s_mac2_s_axis_tvalid => open,
            TEST_s_mac3_s_axis_tready => open,
            TEST_s_mac3_s_axis_tdata => open,
            TEST_s_mac3_s_axis_tlast => open,
            TEST_s_mac3_s_axis_tvalid => open,

            TEST_s_mac0_m_axis_tready => open,
            TEST_s_mac0_m_axis_tdata => open,
            TEST_s_mac0_m_axis_tlast => open,
            TEST_s_mac0_m_axis_tvalid => open,
            TEST_s_mac1_m_axis_tready => open,
            TEST_s_mac1_m_axis_tdata => open,
            TEST_s_mac1_m_axis_tlast => open,
            TEST_s_mac1_m_axis_tvalid => open,
            TEST_s_mac2_m_axis_tready => open,
            TEST_s_mac2_m_axis_tdata => open,
            TEST_s_mac2_m_axis_tlast => open,
            TEST_s_mac2_m_axis_tvalid => open,
            TEST_s_mac3_m_axis_tready => open,
            TEST_s_mac3_m_axis_tdata => open,
            TEST_s_mac3_m_axis_tlast => open,
            TEST_s_mac3_m_axis_tvalid => open,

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
