----------------------------------------------------------------------------------
-- MAC Stream Provideer
--
-- Gregory Ling, 2024
----------------------------------------------------------------------------------

library work;
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mac_stream_provider is
    generic(
        INPUT_ADDR_WIDTH : integer := 32;
        FILTER_ADDR_WIDTH : integer := 32;
        INPUT_BRAM_ADDR_WIDTH : integer := 32;
        FILTER_BRAM_ADDR_WIDTH : integer := 32;
        BRAM_DATA_WIDTH : integer := 32;
        MAC_DATA_WIDTH : integer := 32
    );
    port(
        S_AXIS_TREADY : out std_logic; -- ME: this drives index_generator's TREADY
        S_AXIS_TDATA_input_addr : in std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
        S_AXIS_TDATA_filter_addr : in std_logic_vector(FILTER_ADDR_WIDTH-1 downto 0);
        S_AXIS_TLAST : in std_logic;
        S_AXIS_TVALID : in std_logic;
        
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

        M_AXIS_MAC00_TREADY : in  std_logic;
        M_AXIS_MAC00_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC00_TLAST  : out std_logic;
        M_AXIS_MAC00_TVALID : out std_logic;

        M_AXIS_MAC01_TREADY : in  std_logic;
        M_AXIS_MAC01_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC01_TLAST  : out std_logic;
        M_AXIS_MAC01_TVALID : out std_logic;

        M_AXIS_MAC02_TREADY : in  std_logic;
        M_AXIS_MAC02_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC02_TLAST  : out std_logic;
        M_AXIS_MAC02_TVALID : out std_logic;

        M_AXIS_MAC03_TREADY : in  std_logic;
        M_AXIS_MAC03_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC03_TLAST  : out std_logic;
        M_AXIS_MAC03_TVALID : out std_logic;

        M_AXIS_MAC04_TREADY : in  std_logic;
        M_AXIS_MAC04_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC04_TLAST  : out std_logic;
        M_AXIS_MAC04_TVALID : out std_logic;

        M_AXIS_MAC05_TREADY : in  std_logic;
        M_AXIS_MAC05_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC05_TLAST  : out std_logic;
        M_AXIS_MAC05_TVALID : out std_logic;

        M_AXIS_MAC06_TREADY : in  std_logic;
        M_AXIS_MAC06_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC06_TLAST  : out std_logic;
        M_AXIS_MAC06_TVALID : out std_logic;

        M_AXIS_MAC07_TREADY : in  std_logic;
        M_AXIS_MAC07_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC07_TLAST  : out std_logic;
        M_AXIS_MAC07_TVALID : out std_logic;

        M_AXIS_MAC08_TREADY : in  std_logic;
        M_AXIS_MAC08_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC08_TLAST  : out std_logic;
        M_AXIS_MAC08_TVALID : out std_logic;

        M_AXIS_MAC09_TREADY : in  std_logic;
        M_AXIS_MAC09_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC09_TLAST  : out std_logic;
        M_AXIS_MAC09_TVALID : out std_logic;

        M_AXIS_MAC10_TREADY : in  std_logic;
        M_AXIS_MAC10_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC10_TLAST  : out std_logic;
        M_AXIS_MAC10_TVALID : out std_logic;

        M_AXIS_MAC11_TREADY : in  std_logic;
        M_AXIS_MAC11_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC11_TLAST  : out std_logic;
        M_AXIS_MAC11_TVALID : out std_logic;

        M_AXIS_MAC12_TREADY : in  std_logic;
        M_AXIS_MAC12_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC12_TLAST  : out std_logic;
        M_AXIS_MAC12_TVALID : out std_logic;

        M_AXIS_MAC13_TREADY : in  std_logic;
        M_AXIS_MAC13_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC13_TLAST  : out std_logic;
        M_AXIS_MAC13_TVALID : out std_logic;

        M_AXIS_MAC14_TREADY : in  std_logic;
        M_AXIS_MAC14_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC14_TLAST  : out std_logic;
        M_AXIS_MAC14_TVALID : out std_logic;

        M_AXIS_MAC15_TREADY : in  std_logic;
        M_AXIS_MAC15_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC15_TLAST  : out std_logic;
        M_AXIS_MAC15_TVALID : out std_logic;

        M_AXIS_MAC16_TREADY : in  std_logic;
        M_AXIS_MAC16_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC16_TLAST  : out std_logic;
        M_AXIS_MAC16_TVALID : out std_logic;

        M_AXIS_MAC17_TREADY : in  std_logic;
        M_AXIS_MAC17_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC17_TLAST  : out std_logic;
        M_AXIS_MAC17_TVALID : out std_logic;

        M_AXIS_MAC18_TREADY : in  std_logic;
        M_AXIS_MAC18_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC18_TLAST  : out std_logic;
        M_AXIS_MAC18_TVALID : out std_logic;

        M_AXIS_MAC19_TREADY : in  std_logic;
        M_AXIS_MAC19_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC19_TLAST  : out std_logic;
        M_AXIS_MAC19_TVALID : out std_logic;

        M_AXIS_MAC20_TREADY : in  std_logic;
        M_AXIS_MAC20_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC20_TLAST  : out std_logic;
        M_AXIS_MAC20_TVALID : out std_logic;

        M_AXIS_MAC21_TREADY : in  std_logic;
        M_AXIS_MAC21_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC21_TLAST  : out std_logic;
        M_AXIS_MAC21_TVALID : out std_logic;

        M_AXIS_MAC22_TREADY : in  std_logic;
        M_AXIS_MAC22_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC22_TLAST  : out std_logic;
        M_AXIS_MAC22_TVALID : out std_logic;

        M_AXIS_MAC23_TREADY : in  std_logic;
        M_AXIS_MAC23_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC23_TLAST  : out std_logic;
        M_AXIS_MAC23_TVALID : out std_logic;

        M_AXIS_MAC24_TREADY : in  std_logic;
        M_AXIS_MAC24_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC24_TLAST  : out std_logic;
        M_AXIS_MAC24_TVALID : out std_logic;

        M_AXIS_MAC25_TREADY : in  std_logic;
        M_AXIS_MAC25_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC25_TLAST  : out std_logic;
        M_AXIS_MAC25_TVALID : out std_logic;

        M_AXIS_MAC26_TREADY : in  std_logic;
        M_AXIS_MAC26_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC26_TLAST  : out std_logic;
        M_AXIS_MAC26_TVALID : out std_logic;

        M_AXIS_MAC27_TREADY : in  std_logic;
        M_AXIS_MAC27_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC27_TLAST  : out std_logic;
        M_AXIS_MAC27_TVALID : out std_logic;

        M_AXIS_MAC28_TREADY : in  std_logic;
        M_AXIS_MAC28_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC28_TLAST  : out std_logic;
        M_AXIS_MAC28_TVALID : out std_logic;

        M_AXIS_MAC29_TREADY : in  std_logic;
        M_AXIS_MAC29_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC29_TLAST  : out std_logic;
        M_AXIS_MAC29_TVALID : out std_logic;

        M_AXIS_MAC30_TREADY : in  std_logic;
        M_AXIS_MAC30_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC30_TLAST  : out std_logic;
        M_AXIS_MAC30_TVALID : out std_logic;

        M_AXIS_MAC31_TREADY : in  std_logic;
        M_AXIS_MAC31_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC31_TLAST  : out std_logic;
        M_AXIS_MAC31_TVALID : out std_logic;

        M_AXIS_MAC32_TREADY : in  std_logic;
        M_AXIS_MAC32_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC32_TLAST  : out std_logic;
        M_AXIS_MAC32_TVALID : out std_logic;

        M_AXIS_MAC33_TREADY : in  std_logic;
        M_AXIS_MAC33_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC33_TLAST  : out std_logic;
        M_AXIS_MAC33_TVALID : out std_logic;

        M_AXIS_MAC34_TREADY : in  std_logic;
        M_AXIS_MAC34_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC34_TLAST  : out std_logic;
        M_AXIS_MAC34_TVALID : out std_logic;

        M_AXIS_MAC35_TREADY : in  std_logic;
        M_AXIS_MAC35_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC35_TLAST  : out std_logic;
        M_AXIS_MAC35_TVALID : out std_logic;

        M_AXIS_MAC36_TREADY : in  std_logic;
        M_AXIS_MAC36_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC36_TLAST  : out std_logic;
        M_AXIS_MAC36_TVALID : out std_logic;

        M_AXIS_MAC37_TREADY : in  std_logic;
        M_AXIS_MAC37_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC37_TLAST  : out std_logic;
        M_AXIS_MAC37_TVALID : out std_logic;

        M_AXIS_MAC38_TREADY : in  std_logic;
        M_AXIS_MAC38_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC38_TLAST  : out std_logic;
        M_AXIS_MAC38_TVALID : out std_logic;

        M_AXIS_MAC39_TREADY : in  std_logic;
        M_AXIS_MAC39_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC39_TLAST  : out std_logic;
        M_AXIS_MAC39_TVALID : out std_logic;

        M_AXIS_MAC40_TREADY : in  std_logic;
        M_AXIS_MAC40_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC40_TLAST  : out std_logic;
        M_AXIS_MAC40_TVALID : out std_logic;

        M_AXIS_MAC41_TREADY : in  std_logic;
        M_AXIS_MAC41_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC41_TLAST  : out std_logic;
        M_AXIS_MAC41_TVALID : out std_logic;

        M_AXIS_MAC42_TREADY : in  std_logic;
        M_AXIS_MAC42_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC42_TLAST  : out std_logic;
        M_AXIS_MAC42_TVALID : out std_logic;

        M_AXIS_MAC43_TREADY : in  std_logic;
        M_AXIS_MAC43_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC43_TLAST  : out std_logic;
        M_AXIS_MAC43_TVALID : out std_logic;

        M_AXIS_MAC44_TREADY : in  std_logic;
        M_AXIS_MAC44_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC44_TLAST  : out std_logic;
        M_AXIS_MAC44_TVALID : out std_logic;

        M_AXIS_MAC45_TREADY : in  std_logic;
        M_AXIS_MAC45_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC45_TLAST  : out std_logic;
        M_AXIS_MAC45_TVALID : out std_logic;

        M_AXIS_MAC46_TREADY : in  std_logic;
        M_AXIS_MAC46_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC46_TLAST  : out std_logic;
        M_AXIS_MAC46_TVALID : out std_logic;

        M_AXIS_MAC47_TREADY : in  std_logic;
        M_AXIS_MAC47_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC47_TLAST  : out std_logic;
        M_AXIS_MAC47_TVALID : out std_logic;

        M_AXIS_MAC48_TREADY : in  std_logic;
        M_AXIS_MAC48_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC48_TLAST  : out std_logic;
        M_AXIS_MAC48_TVALID : out std_logic;

        M_AXIS_MAC49_TREADY : in  std_logic;
        M_AXIS_MAC49_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC49_TLAST  : out std_logic;
        M_AXIS_MAC49_TVALID : out std_logic;

        M_AXIS_MAC50_TREADY : in  std_logic;
        M_AXIS_MAC50_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC50_TLAST  : out std_logic;
        M_AXIS_MAC50_TVALID : out std_logic;

        M_AXIS_MAC51_TREADY : in  std_logic;
        M_AXIS_MAC51_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC51_TLAST  : out std_logic;
        M_AXIS_MAC51_TVALID : out std_logic;

        M_AXIS_MAC52_TREADY : in  std_logic;
        M_AXIS_MAC52_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC52_TLAST  : out std_logic;
        M_AXIS_MAC52_TVALID : out std_logic;

        M_AXIS_MAC53_TREADY : in  std_logic;
        M_AXIS_MAC53_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC53_TLAST  : out std_logic;
        M_AXIS_MAC53_TVALID : out std_logic;

        M_AXIS_MAC54_TREADY : in  std_logic;
        M_AXIS_MAC54_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC54_TLAST  : out std_logic;
        M_AXIS_MAC54_TVALID : out std_logic;

        M_AXIS_MAC55_TREADY : in  std_logic;
        M_AXIS_MAC55_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC55_TLAST  : out std_logic;
        M_AXIS_MAC55_TVALID : out std_logic;

        M_AXIS_MAC56_TREADY : in  std_logic;
        M_AXIS_MAC56_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC56_TLAST  : out std_logic;
        M_AXIS_MAC56_TVALID : out std_logic;

        M_AXIS_MAC57_TREADY : in  std_logic;
        M_AXIS_MAC57_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC57_TLAST  : out std_logic;
        M_AXIS_MAC57_TVALID : out std_logic;

        M_AXIS_MAC58_TREADY : in  std_logic;
        M_AXIS_MAC58_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC58_TLAST  : out std_logic;
        M_AXIS_MAC58_TVALID : out std_logic;

        M_AXIS_MAC59_TREADY : in  std_logic;
        M_AXIS_MAC59_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC59_TLAST  : out std_logic;
        M_AXIS_MAC59_TVALID : out std_logic;

        M_AXIS_MAC60_TREADY : in  std_logic;
        M_AXIS_MAC60_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC60_TLAST  : out std_logic;
        M_AXIS_MAC60_TVALID : out std_logic;

        M_AXIS_MAC61_TREADY : in  std_logic;
        M_AXIS_MAC61_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC61_TLAST  : out std_logic;
        M_AXIS_MAC61_TVALID : out std_logic;

        M_AXIS_MAC62_TREADY : in  std_logic;
        M_AXIS_MAC62_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC62_TLAST  : out std_logic;
        M_AXIS_MAC62_TVALID : out std_logic;

        M_AXIS_MAC63_TREADY : in  std_logic;
        M_AXIS_MAC63_TDATA  : out std_logic_vector(MAC_DATA_WIDTH*2-1 downto 0);
        M_AXIS_MAC63_TLAST  : out std_logic;
        M_AXIS_MAC63_TVALID : out std_logic;

        clk : in std_logic;
        rst : in std_logic
    );
end mac_stream_provider;


architecture behavioral of mac_stream_provider is

    signal s_reg0_s_axis_tready : std_logic;
    signal s_reg0_s_axis_tdata : std_logic_vector(INPUT_ADDR_WIDTH+FILTER_ADDR_WIDTH-1 downto 0);
    signal s_reg0_m_axis_tdata : std_logic_vector(INPUT_ADDR_WIDTH+FILTER_ADDR_WIDTH-1 downto 0);
    signal s_reg0_m_axis_tdata_input : std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
    signal s_reg0_m_axis_tdata_filter : std_logic_vector(FILTER_ADDR_WIDTH-1 downto 0);
    signal s_reg0_m_axis_tready : std_logic;
    signal s_reg0_m_axis_tvalid : std_logic;

    signal s_reg1_s_axis_tready : std_logic;
    signal s_reg1_s_axis_input_data : std_logic_vector(MAC_DATA_WIDTH-1 downto 0);
    type t_filter_data is array (0 to 63) of std_logic_vector(MAC_DATA_WIDTH-1 downto 0);
    signal s_reg1_s_axis_filter_data : t_filter_data;
    signal s_reg1_s_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*65-1 downto 0);
    signal s_reg1_s_axis_tlast : std_logic;
    signal s_reg1_s_axis_tvalid : std_logic;

    signal s_reg1_m_axis_tready : std_logic;
    signal s_reg1_m_axis_input_data : std_logic_vector(MAC_DATA_WIDTH-1 downto 0);
    signal s_reg1_m_axis_filter_data : t_filter_data;
    signal s_reg1_m_axis_tdata : std_logic_vector(MAC_DATA_WIDTH*65-1 downto 0);

    signal s_reg1_m_axis_tlast : std_logic;
    signal s_reg1_m_axis_tvalid : std_logic;

    -- Buffer data coming from BRAM units to help meet timing constraints

    signal s_bram_en : std_logic;
    signal s_bram_input_addr : std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
    signal s_bram_filter_addr : std_logic_vector(FILTER_ADDR_WIDTH-1 downto 0);
    signal s_backlogged : std_logic;

begin

    S_AXIS_TREADY <= s_reg0_s_axis_tready;

    process(clk) begin
        if rising_edge(clk) then
            s_backlogged <= s_reg1_s_axis_tvalid and not s_reg1_s_axis_tready;
        end if;
    end process;

    s_reg0_s_axis_tdata(INPUT_ADDR_WIDTH+FILTER_ADDR_WIDTH-1 downto FILTER_ADDR_WIDTH) <= S_AXIS_TDATA_input_addr;
    s_reg0_s_axis_tdata(FILTER_ADDR_WIDTH-1 downto 0) <= S_AXIS_TDATA_filter_addr;
    -- BRAM units read on the clock edge, this delays the stream control signals appropriately
    g_register0: entity work.axis_register_slice
        generic map(
            C_DATA_WIDTH => INPUT_ADDR_WIDTH+FILTER_ADDR_WIDTH,
            C_TID_WIDTH => 1
        )
        port map(
            S_AXIS_TREADY => s_reg0_s_axis_tready, -- ME: this drives index generator's tready
            S_AXIS_TDATA => s_reg0_s_axis_tdata,
            S_AXIS_TLAST => S_AXIS_TLAST,
            S_AXIS_TID => (others => '0'),
            S_AXIS_TVALID => S_AXIS_TVALID, -- ME: index generator set't this TVALID

            M_AXIS_TREADY => s_reg0_m_axis_tready,
            M_AXIS_TDATA => s_reg0_m_axis_tdata,
            M_AXIS_TLAST => s_reg1_s_axis_tlast,
            M_AXIS_TID => open,
            M_AXIS_TVALID => s_reg0_m_axis_tvalid,
            
            rst => rst,
            clk => clk
        );
    s_reg0_m_axis_tdata_input <= s_reg0_m_axis_tdata(INPUT_ADDR_WIDTH+FILTER_ADDR_WIDTH-1 downto FILTER_ADDR_WIDTH);
    s_reg0_m_axis_tdata_filter <= s_reg0_m_axis_tdata(FILTER_ADDR_WIDTH-1 downto 0);

    s_reg1_s_axis_tvalid <= s_reg0_m_axis_tvalid and not s_backlogged;
    s_reg0_m_axis_tready <= s_reg1_s_axis_tready and not s_backlogged;

    -- BRAM units should be enabled when reg0 latches
    s_bram_en <= S_AXIS_TVALID and s_reg0_s_axis_tready;

    -- Be careful of becoming backlogged
    s_bram_input_addr <= s_reg0_m_axis_tdata_input when s_backlogged = '1' else S_AXIS_TDATA_input_addr;
    s_bram_filter_addr <= s_reg0_m_axis_tdata_filter when s_backlogged = '1' else S_AXIS_TDATA_filter_addr;

    g_input_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => INPUT_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => INPUT_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_INPUT_addr,
            BRAM_din => BRAM_INPUT_din,
            BRAM_dout => BRAM_INPUT_dout,
            BRAM_en => BRAM_INPUT_en,
            BRAM_we => BRAM_INPUT_we,
            BRAM_rst => BRAM_INPUT_rst,
            BRAM_clk => BRAM_INPUT_clk,

            addr => s_bram_input_addr,
            data => s_reg1_s_axis_input_data,

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    -- All 64 filter banks are read in lockstep at the same address, one bank per MAC.
    g_filter00_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER00_addr,
            BRAM_din => BRAM_FILTER00_din,
            BRAM_dout => BRAM_FILTER00_dout,
            BRAM_en => BRAM_FILTER00_en,
            BRAM_we => BRAM_FILTER00_we,
            BRAM_rst => BRAM_FILTER00_rst,
            BRAM_clk => BRAM_FILTER00_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(0),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter01_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER01_addr,
            BRAM_din => BRAM_FILTER01_din,
            BRAM_dout => BRAM_FILTER01_dout,
            BRAM_en => BRAM_FILTER01_en,
            BRAM_we => BRAM_FILTER01_we,
            BRAM_rst => BRAM_FILTER01_rst,
            BRAM_clk => BRAM_FILTER01_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(1),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter02_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER02_addr,
            BRAM_din => BRAM_FILTER02_din,
            BRAM_dout => BRAM_FILTER02_dout,
            BRAM_en => BRAM_FILTER02_en,
            BRAM_we => BRAM_FILTER02_we,
            BRAM_rst => BRAM_FILTER02_rst,
            BRAM_clk => BRAM_FILTER02_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(2),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter03_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER03_addr,
            BRAM_din => BRAM_FILTER03_din,
            BRAM_dout => BRAM_FILTER03_dout,
            BRAM_en => BRAM_FILTER03_en,
            BRAM_we => BRAM_FILTER03_we,
            BRAM_rst => BRAM_FILTER03_rst,
            BRAM_clk => BRAM_FILTER03_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(3),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter04_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER04_addr,
            BRAM_din => BRAM_FILTER04_din,
            BRAM_dout => BRAM_FILTER04_dout,
            BRAM_en => BRAM_FILTER04_en,
            BRAM_we => BRAM_FILTER04_we,
            BRAM_rst => BRAM_FILTER04_rst,
            BRAM_clk => BRAM_FILTER04_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(4),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter05_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER05_addr,
            BRAM_din => BRAM_FILTER05_din,
            BRAM_dout => BRAM_FILTER05_dout,
            BRAM_en => BRAM_FILTER05_en,
            BRAM_we => BRAM_FILTER05_we,
            BRAM_rst => BRAM_FILTER05_rst,
            BRAM_clk => BRAM_FILTER05_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(5),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter06_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER06_addr,
            BRAM_din => BRAM_FILTER06_din,
            BRAM_dout => BRAM_FILTER06_dout,
            BRAM_en => BRAM_FILTER06_en,
            BRAM_we => BRAM_FILTER06_we,
            BRAM_rst => BRAM_FILTER06_rst,
            BRAM_clk => BRAM_FILTER06_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(6),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter07_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER07_addr,
            BRAM_din => BRAM_FILTER07_din,
            BRAM_dout => BRAM_FILTER07_dout,
            BRAM_en => BRAM_FILTER07_en,
            BRAM_we => BRAM_FILTER07_we,
            BRAM_rst => BRAM_FILTER07_rst,
            BRAM_clk => BRAM_FILTER07_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(7),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter08_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER08_addr,
            BRAM_din => BRAM_FILTER08_din,
            BRAM_dout => BRAM_FILTER08_dout,
            BRAM_en => BRAM_FILTER08_en,
            BRAM_we => BRAM_FILTER08_we,
            BRAM_rst => BRAM_FILTER08_rst,
            BRAM_clk => BRAM_FILTER08_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(8),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter09_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER09_addr,
            BRAM_din => BRAM_FILTER09_din,
            BRAM_dout => BRAM_FILTER09_dout,
            BRAM_en => BRAM_FILTER09_en,
            BRAM_we => BRAM_FILTER09_we,
            BRAM_rst => BRAM_FILTER09_rst,
            BRAM_clk => BRAM_FILTER09_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(9),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter10_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER10_addr,
            BRAM_din => BRAM_FILTER10_din,
            BRAM_dout => BRAM_FILTER10_dout,
            BRAM_en => BRAM_FILTER10_en,
            BRAM_we => BRAM_FILTER10_we,
            BRAM_rst => BRAM_FILTER10_rst,
            BRAM_clk => BRAM_FILTER10_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(10),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter11_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER11_addr,
            BRAM_din => BRAM_FILTER11_din,
            BRAM_dout => BRAM_FILTER11_dout,
            BRAM_en => BRAM_FILTER11_en,
            BRAM_we => BRAM_FILTER11_we,
            BRAM_rst => BRAM_FILTER11_rst,
            BRAM_clk => BRAM_FILTER11_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(11),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter12_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER12_addr,
            BRAM_din => BRAM_FILTER12_din,
            BRAM_dout => BRAM_FILTER12_dout,
            BRAM_en => BRAM_FILTER12_en,
            BRAM_we => BRAM_FILTER12_we,
            BRAM_rst => BRAM_FILTER12_rst,
            BRAM_clk => BRAM_FILTER12_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(12),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter13_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER13_addr,
            BRAM_din => BRAM_FILTER13_din,
            BRAM_dout => BRAM_FILTER13_dout,
            BRAM_en => BRAM_FILTER13_en,
            BRAM_we => BRAM_FILTER13_we,
            BRAM_rst => BRAM_FILTER13_rst,
            BRAM_clk => BRAM_FILTER13_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(13),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter14_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER14_addr,
            BRAM_din => BRAM_FILTER14_din,
            BRAM_dout => BRAM_FILTER14_dout,
            BRAM_en => BRAM_FILTER14_en,
            BRAM_we => BRAM_FILTER14_we,
            BRAM_rst => BRAM_FILTER14_rst,
            BRAM_clk => BRAM_FILTER14_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(14),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter15_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER15_addr,
            BRAM_din => BRAM_FILTER15_din,
            BRAM_dout => BRAM_FILTER15_dout,
            BRAM_en => BRAM_FILTER15_en,
            BRAM_we => BRAM_FILTER15_we,
            BRAM_rst => BRAM_FILTER15_rst,
            BRAM_clk => BRAM_FILTER15_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(15),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter16_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER16_addr,
            BRAM_din => BRAM_FILTER16_din,
            BRAM_dout => BRAM_FILTER16_dout,
            BRAM_en => BRAM_FILTER16_en,
            BRAM_we => BRAM_FILTER16_we,
            BRAM_rst => BRAM_FILTER16_rst,
            BRAM_clk => BRAM_FILTER16_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(16),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter17_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER17_addr,
            BRAM_din => BRAM_FILTER17_din,
            BRAM_dout => BRAM_FILTER17_dout,
            BRAM_en => BRAM_FILTER17_en,
            BRAM_we => BRAM_FILTER17_we,
            BRAM_rst => BRAM_FILTER17_rst,
            BRAM_clk => BRAM_FILTER17_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(17),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter18_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER18_addr,
            BRAM_din => BRAM_FILTER18_din,
            BRAM_dout => BRAM_FILTER18_dout,
            BRAM_en => BRAM_FILTER18_en,
            BRAM_we => BRAM_FILTER18_we,
            BRAM_rst => BRAM_FILTER18_rst,
            BRAM_clk => BRAM_FILTER18_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(18),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter19_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER19_addr,
            BRAM_din => BRAM_FILTER19_din,
            BRAM_dout => BRAM_FILTER19_dout,
            BRAM_en => BRAM_FILTER19_en,
            BRAM_we => BRAM_FILTER19_we,
            BRAM_rst => BRAM_FILTER19_rst,
            BRAM_clk => BRAM_FILTER19_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(19),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter20_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER20_addr,
            BRAM_din => BRAM_FILTER20_din,
            BRAM_dout => BRAM_FILTER20_dout,
            BRAM_en => BRAM_FILTER20_en,
            BRAM_we => BRAM_FILTER20_we,
            BRAM_rst => BRAM_FILTER20_rst,
            BRAM_clk => BRAM_FILTER20_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(20),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter21_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER21_addr,
            BRAM_din => BRAM_FILTER21_din,
            BRAM_dout => BRAM_FILTER21_dout,
            BRAM_en => BRAM_FILTER21_en,
            BRAM_we => BRAM_FILTER21_we,
            BRAM_rst => BRAM_FILTER21_rst,
            BRAM_clk => BRAM_FILTER21_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(21),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter22_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER22_addr,
            BRAM_din => BRAM_FILTER22_din,
            BRAM_dout => BRAM_FILTER22_dout,
            BRAM_en => BRAM_FILTER22_en,
            BRAM_we => BRAM_FILTER22_we,
            BRAM_rst => BRAM_FILTER22_rst,
            BRAM_clk => BRAM_FILTER22_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(22),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter23_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER23_addr,
            BRAM_din => BRAM_FILTER23_din,
            BRAM_dout => BRAM_FILTER23_dout,
            BRAM_en => BRAM_FILTER23_en,
            BRAM_we => BRAM_FILTER23_we,
            BRAM_rst => BRAM_FILTER23_rst,
            BRAM_clk => BRAM_FILTER23_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(23),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter24_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER24_addr,
            BRAM_din => BRAM_FILTER24_din,
            BRAM_dout => BRAM_FILTER24_dout,
            BRAM_en => BRAM_FILTER24_en,
            BRAM_we => BRAM_FILTER24_we,
            BRAM_rst => BRAM_FILTER24_rst,
            BRAM_clk => BRAM_FILTER24_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(24),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter25_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER25_addr,
            BRAM_din => BRAM_FILTER25_din,
            BRAM_dout => BRAM_FILTER25_dout,
            BRAM_en => BRAM_FILTER25_en,
            BRAM_we => BRAM_FILTER25_we,
            BRAM_rst => BRAM_FILTER25_rst,
            BRAM_clk => BRAM_FILTER25_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(25),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter26_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER26_addr,
            BRAM_din => BRAM_FILTER26_din,
            BRAM_dout => BRAM_FILTER26_dout,
            BRAM_en => BRAM_FILTER26_en,
            BRAM_we => BRAM_FILTER26_we,
            BRAM_rst => BRAM_FILTER26_rst,
            BRAM_clk => BRAM_FILTER26_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(26),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter27_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER27_addr,
            BRAM_din => BRAM_FILTER27_din,
            BRAM_dout => BRAM_FILTER27_dout,
            BRAM_en => BRAM_FILTER27_en,
            BRAM_we => BRAM_FILTER27_we,
            BRAM_rst => BRAM_FILTER27_rst,
            BRAM_clk => BRAM_FILTER27_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(27),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter28_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER28_addr,
            BRAM_din => BRAM_FILTER28_din,
            BRAM_dout => BRAM_FILTER28_dout,
            BRAM_en => BRAM_FILTER28_en,
            BRAM_we => BRAM_FILTER28_we,
            BRAM_rst => BRAM_FILTER28_rst,
            BRAM_clk => BRAM_FILTER28_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(28),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter29_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER29_addr,
            BRAM_din => BRAM_FILTER29_din,
            BRAM_dout => BRAM_FILTER29_dout,
            BRAM_en => BRAM_FILTER29_en,
            BRAM_we => BRAM_FILTER29_we,
            BRAM_rst => BRAM_FILTER29_rst,
            BRAM_clk => BRAM_FILTER29_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(29),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter30_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER30_addr,
            BRAM_din => BRAM_FILTER30_din,
            BRAM_dout => BRAM_FILTER30_dout,
            BRAM_en => BRAM_FILTER30_en,
            BRAM_we => BRAM_FILTER30_we,
            BRAM_rst => BRAM_FILTER30_rst,
            BRAM_clk => BRAM_FILTER30_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(30),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter31_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER31_addr,
            BRAM_din => BRAM_FILTER31_din,
            BRAM_dout => BRAM_FILTER31_dout,
            BRAM_en => BRAM_FILTER31_en,
            BRAM_we => BRAM_FILTER31_we,
            BRAM_rst => BRAM_FILTER31_rst,
            BRAM_clk => BRAM_FILTER31_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(31),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter32_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER32_addr,
            BRAM_din => BRAM_FILTER32_din,
            BRAM_dout => BRAM_FILTER32_dout,
            BRAM_en => BRAM_FILTER32_en,
            BRAM_we => BRAM_FILTER32_we,
            BRAM_rst => BRAM_FILTER32_rst,
            BRAM_clk => BRAM_FILTER32_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(32),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter33_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER33_addr,
            BRAM_din => BRAM_FILTER33_din,
            BRAM_dout => BRAM_FILTER33_dout,
            BRAM_en => BRAM_FILTER33_en,
            BRAM_we => BRAM_FILTER33_we,
            BRAM_rst => BRAM_FILTER33_rst,
            BRAM_clk => BRAM_FILTER33_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(33),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter34_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER34_addr,
            BRAM_din => BRAM_FILTER34_din,
            BRAM_dout => BRAM_FILTER34_dout,
            BRAM_en => BRAM_FILTER34_en,
            BRAM_we => BRAM_FILTER34_we,
            BRAM_rst => BRAM_FILTER34_rst,
            BRAM_clk => BRAM_FILTER34_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(34),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter35_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER35_addr,
            BRAM_din => BRAM_FILTER35_din,
            BRAM_dout => BRAM_FILTER35_dout,
            BRAM_en => BRAM_FILTER35_en,
            BRAM_we => BRAM_FILTER35_we,
            BRAM_rst => BRAM_FILTER35_rst,
            BRAM_clk => BRAM_FILTER35_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(35),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter36_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER36_addr,
            BRAM_din => BRAM_FILTER36_din,
            BRAM_dout => BRAM_FILTER36_dout,
            BRAM_en => BRAM_FILTER36_en,
            BRAM_we => BRAM_FILTER36_we,
            BRAM_rst => BRAM_FILTER36_rst,
            BRAM_clk => BRAM_FILTER36_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(36),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter37_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER37_addr,
            BRAM_din => BRAM_FILTER37_din,
            BRAM_dout => BRAM_FILTER37_dout,
            BRAM_en => BRAM_FILTER37_en,
            BRAM_we => BRAM_FILTER37_we,
            BRAM_rst => BRAM_FILTER37_rst,
            BRAM_clk => BRAM_FILTER37_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(37),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter38_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER38_addr,
            BRAM_din => BRAM_FILTER38_din,
            BRAM_dout => BRAM_FILTER38_dout,
            BRAM_en => BRAM_FILTER38_en,
            BRAM_we => BRAM_FILTER38_we,
            BRAM_rst => BRAM_FILTER38_rst,
            BRAM_clk => BRAM_FILTER38_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(38),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter39_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER39_addr,
            BRAM_din => BRAM_FILTER39_din,
            BRAM_dout => BRAM_FILTER39_dout,
            BRAM_en => BRAM_FILTER39_en,
            BRAM_we => BRAM_FILTER39_we,
            BRAM_rst => BRAM_FILTER39_rst,
            BRAM_clk => BRAM_FILTER39_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(39),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter40_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER40_addr,
            BRAM_din => BRAM_FILTER40_din,
            BRAM_dout => BRAM_FILTER40_dout,
            BRAM_en => BRAM_FILTER40_en,
            BRAM_we => BRAM_FILTER40_we,
            BRAM_rst => BRAM_FILTER40_rst,
            BRAM_clk => BRAM_FILTER40_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(40),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter41_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER41_addr,
            BRAM_din => BRAM_FILTER41_din,
            BRAM_dout => BRAM_FILTER41_dout,
            BRAM_en => BRAM_FILTER41_en,
            BRAM_we => BRAM_FILTER41_we,
            BRAM_rst => BRAM_FILTER41_rst,
            BRAM_clk => BRAM_FILTER41_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(41),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter42_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER42_addr,
            BRAM_din => BRAM_FILTER42_din,
            BRAM_dout => BRAM_FILTER42_dout,
            BRAM_en => BRAM_FILTER42_en,
            BRAM_we => BRAM_FILTER42_we,
            BRAM_rst => BRAM_FILTER42_rst,
            BRAM_clk => BRAM_FILTER42_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(42),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter43_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER43_addr,
            BRAM_din => BRAM_FILTER43_din,
            BRAM_dout => BRAM_FILTER43_dout,
            BRAM_en => BRAM_FILTER43_en,
            BRAM_we => BRAM_FILTER43_we,
            BRAM_rst => BRAM_FILTER43_rst,
            BRAM_clk => BRAM_FILTER43_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(43),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter44_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER44_addr,
            BRAM_din => BRAM_FILTER44_din,
            BRAM_dout => BRAM_FILTER44_dout,
            BRAM_en => BRAM_FILTER44_en,
            BRAM_we => BRAM_FILTER44_we,
            BRAM_rst => BRAM_FILTER44_rst,
            BRAM_clk => BRAM_FILTER44_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(44),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter45_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER45_addr,
            BRAM_din => BRAM_FILTER45_din,
            BRAM_dout => BRAM_FILTER45_dout,
            BRAM_en => BRAM_FILTER45_en,
            BRAM_we => BRAM_FILTER45_we,
            BRAM_rst => BRAM_FILTER45_rst,
            BRAM_clk => BRAM_FILTER45_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(45),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter46_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER46_addr,
            BRAM_din => BRAM_FILTER46_din,
            BRAM_dout => BRAM_FILTER46_dout,
            BRAM_en => BRAM_FILTER46_en,
            BRAM_we => BRAM_FILTER46_we,
            BRAM_rst => BRAM_FILTER46_rst,
            BRAM_clk => BRAM_FILTER46_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(46),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter47_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER47_addr,
            BRAM_din => BRAM_FILTER47_din,
            BRAM_dout => BRAM_FILTER47_dout,
            BRAM_en => BRAM_FILTER47_en,
            BRAM_we => BRAM_FILTER47_we,
            BRAM_rst => BRAM_FILTER47_rst,
            BRAM_clk => BRAM_FILTER47_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(47),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter48_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER48_addr,
            BRAM_din => BRAM_FILTER48_din,
            BRAM_dout => BRAM_FILTER48_dout,
            BRAM_en => BRAM_FILTER48_en,
            BRAM_we => BRAM_FILTER48_we,
            BRAM_rst => BRAM_FILTER48_rst,
            BRAM_clk => BRAM_FILTER48_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(48),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter49_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER49_addr,
            BRAM_din => BRAM_FILTER49_din,
            BRAM_dout => BRAM_FILTER49_dout,
            BRAM_en => BRAM_FILTER49_en,
            BRAM_we => BRAM_FILTER49_we,
            BRAM_rst => BRAM_FILTER49_rst,
            BRAM_clk => BRAM_FILTER49_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(49),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter50_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER50_addr,
            BRAM_din => BRAM_FILTER50_din,
            BRAM_dout => BRAM_FILTER50_dout,
            BRAM_en => BRAM_FILTER50_en,
            BRAM_we => BRAM_FILTER50_we,
            BRAM_rst => BRAM_FILTER50_rst,
            BRAM_clk => BRAM_FILTER50_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(50),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter51_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER51_addr,
            BRAM_din => BRAM_FILTER51_din,
            BRAM_dout => BRAM_FILTER51_dout,
            BRAM_en => BRAM_FILTER51_en,
            BRAM_we => BRAM_FILTER51_we,
            BRAM_rst => BRAM_FILTER51_rst,
            BRAM_clk => BRAM_FILTER51_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(51),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter52_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER52_addr,
            BRAM_din => BRAM_FILTER52_din,
            BRAM_dout => BRAM_FILTER52_dout,
            BRAM_en => BRAM_FILTER52_en,
            BRAM_we => BRAM_FILTER52_we,
            BRAM_rst => BRAM_FILTER52_rst,
            BRAM_clk => BRAM_FILTER52_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(52),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter53_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER53_addr,
            BRAM_din => BRAM_FILTER53_din,
            BRAM_dout => BRAM_FILTER53_dout,
            BRAM_en => BRAM_FILTER53_en,
            BRAM_we => BRAM_FILTER53_we,
            BRAM_rst => BRAM_FILTER53_rst,
            BRAM_clk => BRAM_FILTER53_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(53),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter54_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER54_addr,
            BRAM_din => BRAM_FILTER54_din,
            BRAM_dout => BRAM_FILTER54_dout,
            BRAM_en => BRAM_FILTER54_en,
            BRAM_we => BRAM_FILTER54_we,
            BRAM_rst => BRAM_FILTER54_rst,
            BRAM_clk => BRAM_FILTER54_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(54),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter55_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER55_addr,
            BRAM_din => BRAM_FILTER55_din,
            BRAM_dout => BRAM_FILTER55_dout,
            BRAM_en => BRAM_FILTER55_en,
            BRAM_we => BRAM_FILTER55_we,
            BRAM_rst => BRAM_FILTER55_rst,
            BRAM_clk => BRAM_FILTER55_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(55),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter56_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER56_addr,
            BRAM_din => BRAM_FILTER56_din,
            BRAM_dout => BRAM_FILTER56_dout,
            BRAM_en => BRAM_FILTER56_en,
            BRAM_we => BRAM_FILTER56_we,
            BRAM_rst => BRAM_FILTER56_rst,
            BRAM_clk => BRAM_FILTER56_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(56),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter57_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER57_addr,
            BRAM_din => BRAM_FILTER57_din,
            BRAM_dout => BRAM_FILTER57_dout,
            BRAM_en => BRAM_FILTER57_en,
            BRAM_we => BRAM_FILTER57_we,
            BRAM_rst => BRAM_FILTER57_rst,
            BRAM_clk => BRAM_FILTER57_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(57),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter58_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER58_addr,
            BRAM_din => BRAM_FILTER58_din,
            BRAM_dout => BRAM_FILTER58_dout,
            BRAM_en => BRAM_FILTER58_en,
            BRAM_we => BRAM_FILTER58_we,
            BRAM_rst => BRAM_FILTER58_rst,
            BRAM_clk => BRAM_FILTER58_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(58),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter59_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER59_addr,
            BRAM_din => BRAM_FILTER59_din,
            BRAM_dout => BRAM_FILTER59_dout,
            BRAM_en => BRAM_FILTER59_en,
            BRAM_we => BRAM_FILTER59_we,
            BRAM_rst => BRAM_FILTER59_rst,
            BRAM_clk => BRAM_FILTER59_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(59),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter60_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER60_addr,
            BRAM_din => BRAM_FILTER60_din,
            BRAM_dout => BRAM_FILTER60_dout,
            BRAM_en => BRAM_FILTER60_en,
            BRAM_we => BRAM_FILTER60_we,
            BRAM_rst => BRAM_FILTER60_rst,
            BRAM_clk => BRAM_FILTER60_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(60),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter61_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER61_addr,
            BRAM_din => BRAM_FILTER61_din,
            BRAM_dout => BRAM_FILTER61_dout,
            BRAM_en => BRAM_FILTER61_en,
            BRAM_we => BRAM_FILTER61_we,
            BRAM_rst => BRAM_FILTER61_rst,
            BRAM_clk => BRAM_FILTER61_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(61),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter62_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER62_addr,
            BRAM_din => BRAM_FILTER62_din,
            BRAM_dout => BRAM_FILTER62_dout,
            BRAM_en => BRAM_FILTER62_en,
            BRAM_we => BRAM_FILTER62_we,
            BRAM_rst => BRAM_FILTER62_rst,
            BRAM_clk => BRAM_FILTER62_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(62),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    g_filter63_fetcher: entity work.bram_slice_fetcher
        generic map(
            ADDR_WIDTH => FILTER_ADDR_WIDTH,
            BRAM_DATA_WIDTH => BRAM_DATA_WIDTH,
            BRAM_ADDR_WIDTH => FILTER_BRAM_ADDR_WIDTH,
            OUT_DATA_WIDTH => MAC_DATA_WIDTH
        )
        port map(
            BRAM_addr => BRAM_FILTER63_addr,
            BRAM_din => BRAM_FILTER63_din,
            BRAM_dout => BRAM_FILTER63_dout,
            BRAM_en => BRAM_FILTER63_en,
            BRAM_we => BRAM_FILTER63_we,
            BRAM_rst => BRAM_FILTER63_rst,
            BRAM_clk => BRAM_FILTER63_clk,

            addr => s_bram_filter_addr,
            data => s_reg1_s_axis_filter_data(63),

            en => s_bram_en,
            rst => rst,
            clk => clk
        );

    -- And buffer the data once coming out of the BRAM blocks to help with the critical timing path
    -- Packed as input data on top, followed by filter 0 down to filter 63
    s_reg1_s_axis_tdata(MAC_DATA_WIDTH*65-1 downto MAC_DATA_WIDTH*64) <= s_reg1_s_axis_input_data;
    g_pack_filters: for i in 0 to 63 generate
        s_reg1_s_axis_tdata(MAC_DATA_WIDTH*(64-i)-1 downto MAC_DATA_WIDTH*(63-i)) <= s_reg1_s_axis_filter_data(i);
    end generate;
    g_register1: entity work.axis_register_slice
        generic map(
            C_DATA_WIDTH => MAC_DATA_WIDTH*65,
            C_TID_WIDTH => 1
        )
        port map(
            S_AXIS_TREADY => s_reg1_s_axis_tready,
            S_AXIS_TDATA => s_reg1_s_axis_tdata,
            S_AXIS_TLAST => s_reg1_s_axis_tlast,
            S_AXIS_TID => (others => '0'),
            S_AXIS_TVALID => s_reg1_s_axis_tvalid,

            M_AXIS_TREADY => s_reg1_m_axis_tready,
            M_AXIS_TDATA => s_reg1_m_axis_tdata,
            M_AXIS_TLAST => s_reg1_m_axis_tlast,
            M_AXIS_TID => open,
            M_AXIS_TVALID => s_reg1_m_axis_tvalid,

            rst => rst,
            clk => clk
        );
    s_reg1_m_axis_input_data <= s_reg1_m_axis_tdata(MAC_DATA_WIDTH*65-1 downto MAC_DATA_WIDTH*64);
    g_unpack_filters: for i in 0 to 63 generate
        s_reg1_m_axis_filter_data(i) <= s_reg1_m_axis_tdata(MAC_DATA_WIDTH*(64-i)-1 downto MAC_DATA_WIDTH*(63-i));
    end generate;

    s_reg1_m_axis_tready <= M_AXIS_MAC00_TREADY and M_AXIS_MAC01_TREADY and M_AXIS_MAC02_TREADY and M_AXIS_MAC03_TREADY and
        M_AXIS_MAC04_TREADY and M_AXIS_MAC05_TREADY and M_AXIS_MAC06_TREADY and M_AXIS_MAC07_TREADY and
        M_AXIS_MAC08_TREADY and M_AXIS_MAC09_TREADY and M_AXIS_MAC10_TREADY and M_AXIS_MAC11_TREADY and
        M_AXIS_MAC12_TREADY and M_AXIS_MAC13_TREADY and M_AXIS_MAC14_TREADY and M_AXIS_MAC15_TREADY and
        M_AXIS_MAC16_TREADY and M_AXIS_MAC17_TREADY and M_AXIS_MAC18_TREADY and M_AXIS_MAC19_TREADY and
        M_AXIS_MAC20_TREADY and M_AXIS_MAC21_TREADY and M_AXIS_MAC22_TREADY and M_AXIS_MAC23_TREADY and
        M_AXIS_MAC24_TREADY and M_AXIS_MAC25_TREADY and M_AXIS_MAC26_TREADY and M_AXIS_MAC27_TREADY and
        M_AXIS_MAC28_TREADY and M_AXIS_MAC29_TREADY and M_AXIS_MAC30_TREADY and M_AXIS_MAC31_TREADY and
        M_AXIS_MAC32_TREADY and M_AXIS_MAC33_TREADY and M_AXIS_MAC34_TREADY and M_AXIS_MAC35_TREADY and
        M_AXIS_MAC36_TREADY and M_AXIS_MAC37_TREADY and M_AXIS_MAC38_TREADY and M_AXIS_MAC39_TREADY and
        M_AXIS_MAC40_TREADY and M_AXIS_MAC41_TREADY and M_AXIS_MAC42_TREADY and M_AXIS_MAC43_TREADY and
        M_AXIS_MAC44_TREADY and M_AXIS_MAC45_TREADY and M_AXIS_MAC46_TREADY and M_AXIS_MAC47_TREADY and
        M_AXIS_MAC48_TREADY and M_AXIS_MAC49_TREADY and M_AXIS_MAC50_TREADY and M_AXIS_MAC51_TREADY and
        M_AXIS_MAC52_TREADY and M_AXIS_MAC53_TREADY and M_AXIS_MAC54_TREADY and M_AXIS_MAC55_TREADY and
        M_AXIS_MAC56_TREADY and M_AXIS_MAC57_TREADY and M_AXIS_MAC58_TREADY and M_AXIS_MAC59_TREADY and
        M_AXIS_MAC60_TREADY and M_AXIS_MAC61_TREADY and M_AXIS_MAC62_TREADY and M_AXIS_MAC63_TREADY;

    -- Only transfer when all macs are ready at the same time
    M_AXIS_MAC00_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC01_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC02_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC03_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC04_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC05_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC06_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC07_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC08_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC09_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC10_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC11_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC12_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC13_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC14_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC15_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC16_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC17_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC18_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC19_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC20_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC21_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC22_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC23_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC24_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC25_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC26_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC27_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC28_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC29_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC30_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC31_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC32_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC33_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC34_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC35_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC36_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC37_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC38_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC39_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC40_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC41_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC42_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC43_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC44_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC45_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC46_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC47_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC48_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC49_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC50_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC51_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC52_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC53_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC54_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC55_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC56_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC57_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC58_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC59_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC60_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC61_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC62_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;
    M_AXIS_MAC63_TVALID <= s_reg1_m_axis_tvalid and s_reg1_m_axis_tready;

    M_AXIS_MAC00_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(0);
    M_AXIS_MAC01_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(1);
    M_AXIS_MAC02_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(2);
    M_AXIS_MAC03_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(3);
    M_AXIS_MAC04_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(4);
    M_AXIS_MAC05_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(5);
    M_AXIS_MAC06_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(6);
    M_AXIS_MAC07_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(7);
    M_AXIS_MAC08_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(8);
    M_AXIS_MAC09_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(9);
    M_AXIS_MAC10_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(10);
    M_AXIS_MAC11_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(11);
    M_AXIS_MAC12_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(12);
    M_AXIS_MAC13_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(13);
    M_AXIS_MAC14_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(14);
    M_AXIS_MAC15_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(15);
    M_AXIS_MAC16_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(16);
    M_AXIS_MAC17_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(17);
    M_AXIS_MAC18_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(18);
    M_AXIS_MAC19_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(19);
    M_AXIS_MAC20_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(20);
    M_AXIS_MAC21_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(21);
    M_AXIS_MAC22_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(22);
    M_AXIS_MAC23_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(23);
    M_AXIS_MAC24_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(24);
    M_AXIS_MAC25_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(25);
    M_AXIS_MAC26_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(26);
    M_AXIS_MAC27_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(27);
    M_AXIS_MAC28_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(28);
    M_AXIS_MAC29_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(29);
    M_AXIS_MAC30_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(30);
    M_AXIS_MAC31_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(31);
    M_AXIS_MAC32_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(32);
    M_AXIS_MAC33_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(33);
    M_AXIS_MAC34_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(34);
    M_AXIS_MAC35_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(35);
    M_AXIS_MAC36_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(36);
    M_AXIS_MAC37_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(37);
    M_AXIS_MAC38_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(38);
    M_AXIS_MAC39_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(39);
    M_AXIS_MAC40_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(40);
    M_AXIS_MAC41_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(41);
    M_AXIS_MAC42_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(42);
    M_AXIS_MAC43_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(43);
    M_AXIS_MAC44_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(44);
    M_AXIS_MAC45_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(45);
    M_AXIS_MAC46_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(46);
    M_AXIS_MAC47_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(47);
    M_AXIS_MAC48_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(48);
    M_AXIS_MAC49_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(49);
    M_AXIS_MAC50_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(50);
    M_AXIS_MAC51_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(51);
    M_AXIS_MAC52_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(52);
    M_AXIS_MAC53_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(53);
    M_AXIS_MAC54_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(54);
    M_AXIS_MAC55_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(55);
    M_AXIS_MAC56_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(56);
    M_AXIS_MAC57_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(57);
    M_AXIS_MAC58_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(58);
    M_AXIS_MAC59_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(59);
    M_AXIS_MAC60_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(60);
    M_AXIS_MAC61_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(61);
    M_AXIS_MAC62_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(62);
    M_AXIS_MAC63_TDATA <= s_reg1_m_axis_input_data & s_reg1_m_axis_filter_data(63);

    M_AXIS_MAC00_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC01_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC02_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC03_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC04_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC05_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC06_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC07_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC08_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC09_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC10_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC11_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC12_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC13_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC14_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC15_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC16_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC17_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC18_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC19_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC20_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC21_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC22_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC23_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC24_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC25_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC26_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC27_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC28_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC29_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC30_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC31_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC32_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC33_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC34_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC35_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC36_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC37_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC38_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC39_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC40_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC41_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC42_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC43_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC44_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC45_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC46_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC47_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC48_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC49_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC50_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC51_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC52_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC53_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC54_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC55_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC56_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC57_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC58_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC59_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC60_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC61_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC62_TLAST <= s_reg1_m_axis_tlast;
    M_AXIS_MAC63_TLAST <= s_reg1_m_axis_tlast;

end architecture behavioral;
