----------------------------------------------------------------------------------
-- Output Storage Unit
--
-- Salah Nasriddinov
----------------------------------------------------------------------------------

library work;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity output_storage is
    generic(
        DATA_WIDTH : integer := 32;
        BRAM_DATA_WIDTH : integer := 32;
        ADDR_WIDTH : integer := 32;
        BRAM_ADDR_WIDTH : integer := 32;
        DIM_WIDTH : integer := 8;
        C_TID_WIDTH : integer := 1
    );
    port(
        S_AXIS_TREADY : out std_logic;
        S_AXIS_TDATA  : in  std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        S_AXIS_TLAST  : in  std_logic; -- always 1
        S_AXIS_TID    : in  std_logic_vector(C_TID_WIDTH-1 downto 0);
        S_AXIS_TVALID : in  std_logic;

        BRAM_addr : out std_logic_vector(32-1 downto 0); -- addres
        BRAM_din : out std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_dout : in std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
        BRAM_en : out std_logic;
        BRAM_we : out std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);
        BRAM_rst : out std_logic;
        BRAM_clk : out std_logic;

        skip_requantization : in std_logic;
        elements_per_channel : in std_logic_vector(ADDR_WIDTH-1 downto 0);
        output_w : in std_logic_vector(DIM_WIDTH-1 downto 0);
        
        conv_complete : out std_logic;
        conv_idle : in std_logic;
        clk : in std_logic;
        rst : in std_logic
    );
end output_storage;

architecture Behavioral of output_storage is

    -- initial offset is really 4 * o_h * o_w * (how_many_4pair_channels_computed)
    -- so if we already computed the first, 4 (assuming our oh and ow were both 2),
    -- our initial offset would be 4 * 2 * 2 * 1 = 16. Which means, we would start
    -- storing the output starting from index 16, since previous 4 channels are stored
    -- in indecies up to 16. But we keep track of it in software not hardware.
    -- TLDR: just add whatever you is in initial offset to address


    -- ANOTHER MD: soo when conv_idle is 1, reste the whole thing. conv_idle turn on
    -- every time we are done computing a set of output channels, (4 in this case)
    -- and each time we have to reset the registers we use to keep track of indexes


    -- Since we get TLAST each cycle, it is not useful to see if we should increment the 

    type state_type is (IDLE, READ, WRITE);
    signal current_state, next_state : state_type;

    signal s_ow : unsigned(DIM_WIDTH-1 downto 0);
    signal s_output_idx : unsigned(DIM_WIDTH-1 downto 0);

    signal s_tid  :  std_logic_vector(C_TID_WIDTH-1 downto 0); -- latched tid
    signal s_data :  std_logic_vector(DATA_WIDTH-1 downto 0);  -- latched tdata

    signal output_storage_debug_BRAM_addr : std_logic_vector(32-1 downto 0);
    -- low 2 bits of BRAM_addr are constant 0 (word aligned); synthesis would strip them and the ILA
    -- can't probe a constant. Route them through a kept flop so they show up as real nets.
    -- Same for bits 31:19: the BD only wires the lower 19 bits to the BRAM controller, so these have no load
    -- and get removed. A kept flop gives them a load and a clock domain.
    signal s_debug_addr_low  : std_logic_vector(1 downto 0)  := "11";
    signal s_debug_addr_high : std_logic_vector(31 downto 19) := (others => '1');
    attribute dont_touch : string;
    attribute dont_touch of s_debug_addr_low  : signal is "true";
    attribute dont_touch of s_debug_addr_high : signal is "true";
    signal output_storage_debug_BRAM_din  : std_logic_vector(BRAM_DATA_WIDTH-1 downto 0);
    signal output_storage_debug_BRAM_we   : std_logic_vector((BRAM_DATA_WIDTH/8)-1 downto 0);

    -- attribute mark_debug : string;
    -- attribute mark_debug of output_storage_debug_BRAM_addr : signal is "true";
    -- attribute mark_debug of output_storage_debug_BRAM_din  : signal is "true";
    -- attribute mark_debug of output_storage_debug_BRAM_we   : signal is "true";

begin
    BRAM_clk <= clk;

    -- synchronous state updates and transtion actions
    process(clk)
    begin
        if rising_edge(clk) then
            if (rst = '0' or conv_idle = '1') then

                s_ow <= (others => '0');        
                conv_complete <= '0';

                BRAM_rst <= '1'; -- BRAM RST pin is active high
                S_AXIS_TREADY <= '0';
                BRAM_en <= '0';
            else
                BRAM_rst <= '0';
                S_AXIS_TREADY <= '1'; -- we are allways ready
                BRAM_we <= "0000";
                BRAM_en <= '0';

                if (S_AXIS_TVALID = '1') then

                    BRAM_en <= '1';

                    -- so if we are skipping dequant, then store int32. Otherwise store int8
                    if (skip_requantization = '0') then

                        case s_ow(1 downto 0) is
                            when "00"   => BRAM_din <= (31 downto 8  => '0') & S_AXIS_TDATA(DATA_WIDTH-1 downto 0);
                            when "01"   => BRAM_din <= (31 downto 16 => '0') & S_AXIS_TDATA(DATA_WIDTH-1 downto 0) & (7 downto 0  => '0');
                            when "10"   => BRAM_din <= (31 downto 24 => '0') & S_AXIS_TDATA(DATA_WIDTH-1 downto 0) & (15 downto 0 => '0');
                            when others => BRAM_din <= S_AXIS_TDATA(DATA_WIDTH-1 downto 0) & (23 downto 0 => '0');
                        end case;

                        case s_ow(1 downto 0) is
                            when "00"   => BRAM_we <= "0001";
                            when "01"   => BRAM_we <= "0010";
                            when "10"   => BRAM_we <= "0100";
                            when others => BRAM_we <= "1000";
                        end case;

                        BRAM_addr <= std_logic_vector(resize(unsigned(S_AXIS_TID) * unsigned(elements_per_channel) + unsigned(s_ow), 32));

                    else
                        BRAM_we   <= "1111";
                        BRAM_din  <= S_AXIS_TDATA;
                        BRAM_addr <= std_logic_vector(resize((unsigned(S_AXIS_TID) * unsigned(elements_per_channel) + unsigned(s_ow)) * 4, 32));

                    end if;

                    -- if this is the output of the last MAC (63), then increment s_ow += 1
                    -- if this is the last output of this tile, then trigger conv_complete. 
                    -- in software then we would need to switch output buffers, filters and possibly 
                    -- inputs. But its up to the software do deside that.
                    if (S_AXIS_TID = "111111") then
                        s_ow <= s_ow + 1; -- increae s_ow after all 64 MACS written

                        if (s_ow = unsigned(output_w) - 1) then
                            s_ow <= (others => '0');
                            conv_complete <= '1';
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process;
end Behavioral;
