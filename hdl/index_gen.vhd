----------------------------------------------------------------------------------
-- Input & Filter Index Generator
--
-- Gregory Ling, 2024
----------------------------------------------------------------------------------

library work;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity index_gen is
    generic(
        DIM_WIDTH : integer := 32;
        INPUT_ADDR_WIDTH : integer := 32;
        FILTER_ADDR_WIDTH : integer := 32;
        OUTPUT_ADDR_WIDTH : integer := 32
    );
    port(
        filter_w : in std_logic_vector(DIM_WIDTH-1 downto 0); -- Filter dimension width (Filter width)
        filter_h : in std_logic_vector(DIM_WIDTH-1 downto 0); -- Filter dimension height (Filter height)
        output_w : in std_logic_vector(DIM_WIDTH-1 downto 0); -- Output dimension width (Output width)
        -- ME: THESE ARE AMOUNT TO ADDS TO INPUTS
        input_end_diff_fw : in std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0); -- Amount to add to addr when completing a filter row     (2)
        input_end_diff_fh : in std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0); -- Amount to add to addr when completing a filter column  (6)
        initial_input_offset : in std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0); -- Starting input address
        
        M_AXIS_TREADY : in std_logic;
        M_AXIS_TDATA_input_addr : out std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
        M_AXIS_TDATA_filter_addr : out std_logic_vector(FILTER_ADDR_WIDTH-1 downto 0);
        M_AXIS_TLAST : out std_logic;
        M_AXIS_TVALID : out std_logic;

        conv_idle : in std_logic; -- When the convolution is idle, reset the index generator. Starts counting on falling edge
        rst : in std_logic;
        clk : in std_logic
    );
end index_gen;

architecture Behavioral of index_gen is

    -- BISMILLAH
    signal s_fw : unsigned(DIM_WIDTH-1 downto 0); -- index for keeping track of filter width
    signal s_fh : unsigned(DIM_WIDTH-1 downto 0); -- index for keeping track of filter height
    signal s_ow : unsigned(DIM_WIDTH-1 downto 0); -- index for keeping track of output width

    signal s_input_addr  : signed(INPUT_ADDR_WIDTH-1 downto 0);
    signal s_filter_addr : signed(FILTER_ADDR_WIDTH-1 downto 0);


    signal s_conv_done : std_logic; -- single bit to indicate one convolution should be done
    signal s_tlast     : std_logic; -- so we can assign to TLAST
    
    signal debug_M_AXIS_TDATA_input_addr  : std_logic_vector(INPUT_ADDR_WIDTH-1 downto 0);
    signal debug_M_AXIS_TDATA_filter_addr : std_logic_vector(FILTER_ADDR_WIDTH-1 downto 0);
    signal debug_M_AXIS_TLAST             : std_logic;
    signal debug_M_AXIS_TVALID            : std_logic;

    -- attribute mark_debug : string;
    -- attribute mark_debug of debug_M_AXIS_TDATA_input_addr   : signal is "true"; 
    -- attribute mark_debug of debug_M_AXIS_TDATA_filter_addr  : signal is "true"; 
    -- attribute mark_debug of debug_M_AXIS_TLAST              : signal is "true"; 
    -- attribute mark_debug of debug_M_AXIS_TVALID             : signal is "true"; 

begin
    M_AXIS_TDATA_input_addr  <= std_logic_vector(s_input_addr);
    M_AXIS_TDATA_filter_addr <= std_logic_vector(s_filter_addr);
    M_AXIS_TLAST <= s_tlast;

    -- index gen output is allways valid (except for when being reset and after a convolution is done for one layer. Because we should be expecting conv_idle and a reset)
    M_AXIS_TVALID <= '1' when s_conv_done = '0' and conv_idle  = '0' and rst = '1' else '0';

    -- FOR DEBUGGING
    debug_M_AXIS_TDATA_input_addr  <= std_logic_vector(s_input_addr); 
    debug_M_AXIS_TDATA_filter_addr <= std_logic_vector(s_filter_addr);
    debug_M_AXIS_TVALID <= '1' when s_conv_done = '0' and conv_idle  = '0' and rst = '1' else '0';          
    debug_M_AXIS_TLAST <= s_tlast;

    process(clk)
    begin
        if rising_edge(clk) then
            if (rst = '0' or conv_idle = '1') then
                s_fw <= (others => '0');        
                s_fh <= (others => '0');        
                s_ow <= (others => '0');        

                -- load initial offset. We need this when we are doing the next tile for the same filters
                -- after conv_idle has been triggered
                s_input_addr  <= signed(initial_input_offset);
                s_filter_addr <= (others => '0');

                s_tlast <= '0';
                s_conv_done <= '0';

            elsif (M_AXIS_TREADY = '1') then

                s_fw <= s_fw + 1; -- increment width by one

                s_filter_addr <= s_filter_addr + 1; -- filter is always incremented by one
                s_input_addr  <= s_input_addr  + 1; -- input is incremented by one only when none of the condtions below is true
                s_tlast <= '0';

                -- so when we are doing matrix mul, f_h is 1, and f_w is whatever the length is

                -- when these conditions are met, next cycle should be the end of convolution for a single pixel of a feature map (so I can output tlast)
                if(s_fh = unsigned(filter_h) - 1) then
                    if (s_fw = unsigned(filter_w) - 2) then -- notice how it is - 2
                        -- CONVOLUTION FOR ONE PIXEL IS COMPLE (NEXT CYCLE)
                        s_tlast <= '1';
                    end if;
                end if;

                -- when these conditions are met, next cycle should be the end of convolution for a complete feature map
                if(s_ow = unsigned(output_w) - 1) then
                    if(s_fh = unsigned(filter_h) - 1) then
                        if (s_fw = unsigned(filter_w) - 1) then
                            -- CONVOLUTION IS COMPLETE this cycle, so make sure next cycle's index is not valid
                            s_conv_done <= '1';
                        end if;
                    end if;
                end if;

                -- OKAY I THINK THIS WORKS REALLY NICE for mat mul as well
                -- just set input_end_diff_fw = 1 & input_end_diff_fh = 1 
                -- set o_w to tile's output width

                -- Very weird, but I think stride of two works fine as well. Just chane the formula in software
                -- so it is -[(input_w*(kernel_h-1))] 
                
                if (s_fw = unsigned(filter_w) - 1) then
                    s_fw <= (others => '0');
                    s_fh <= s_fh + 1;
                    s_input_addr <= s_input_addr + signed(input_end_diff_fw);

                    -- when this is true, that means one overllap has fully been computed. 
                    -- SLIDE filter over and continue
                    -- stride = 2 shouldn't really be an issue. we just should input different
                    -- input_end_diff_fh and that's it
                    if(s_fh = unsigned(filter_h) - 1) then
                        s_fh <= (others => '0');
                        s_ow <= s_ow + 1;
                        s_input_addr <= s_input_addr + signed(input_end_diff_fh);
                        s_filter_addr <= (others => '0'); -- reset filter address

                            if(s_ow = unsigned(output_w) - 1) then
                                s_ow <= (others => '0');
                            end if;
                        end if;
                    end if;
                end if;
            end if;
    end process;
end Behavioral;
