----------------------------------------------------------------------------------
-- AXI Stream Utilities
--
-- Gregory Ling, 2024
----------------------------------------------------------------------------------

library work;
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity axis_register_slice is
    generic(
        C_DATA_WIDTH : integer := 32;
        C_TID_WIDTH : integer := 1
    );
    port(
        S_AXIS_TREADY : out std_logic;
        S_AXIS_TDATA  : in  std_logic_vector(C_DATA_WIDTH-1 downto 0);
        S_AXIS_TLAST  : in  std_logic;
        S_AXIS_TID    : in  std_logic_vector(C_TID_WIDTH-1 downto 0);
        S_AXIS_TVALID : in  std_logic;

        M_AXIS_TREADY : in  std_logic;
        M_AXIS_TDATA  : out std_logic_vector(C_DATA_WIDTH-1 downto 0);
        M_AXIS_TLAST  : out std_logic;
        M_AXIS_TID    : out std_logic_vector(C_TID_WIDTH-1 downto 0);
        M_AXIS_TVALID : out std_logic;

        rst : in std_logic;
        clk : in std_logic
    );
end axis_register_slice;

architecture behavioral of axis_register_slice is

    signal s_pipe_tlast : std_logic;
    signal s_pipe_tvalid : std_logic;
    signal s_pipe_tready : std_logic;
    signal s_pipe_tid : std_logic_vector(C_TID_WIDTH-1 downto 0);
    signal s_pipe_data : std_logic_vector(C_DATA_WIDTH-1 downto 0);

begin

    S_AXIS_TREADY <= s_pipe_tready;

    -- The register is capable of accepting data when it has no data or if devices are ready to accept what's currently stored
    s_pipe_tready <= not s_pipe_tvalid or M_AXIS_TREADY;

    process(clk)
    begin
        if rising_edge(clk) then
            if (rst = '0') then
                s_pipe_tlast <= '0';
                s_pipe_tvalid <= '0';
                s_pipe_tid <= (others => '0');
                s_pipe_data <= (others => '0');
            elsif (S_AXIS_TVALID = '1' and s_pipe_tready = '1') then -- ME: if index generator has a valid index, and our pipe is ready, then mark this data as valid
                s_pipe_tlast <= S_AXIS_TLAST;
                s_pipe_tvalid <= S_AXIS_TVALID;
                s_pipe_tid <= S_AXIS_TID;
                s_pipe_data <= S_AXIS_TDATA;
            elsif (s_pipe_tvalid = '1' and M_AXIS_TREADY = '1') then -- ME: if data was valid, and macs are ready to consume it, then mark the data as no longer valid
                s_pipe_tvalid <= '0';
            end if;
        end if;
    end process;

    M_AXIS_TVALID <= s_pipe_tvalid;
    M_AXIS_TDATA <= s_pipe_data;
    M_AXIS_TLAST <= s_pipe_tlast;
    M_AXIS_TID <= s_pipe_tid;

end architecture behavioral;


library work;
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity axis_round_robin_combiner is
    generic(
        C_DATA_WIDTH : integer := 32;
        C_NUM_INPUTS : integer := 64;
        C_TID_WIDTH : integer := 6 -- must satisfy 2**C_TID_WIDTH >= C_NUM_INPUTS
    );
    port(
        -- Input stream i uses bit i of the control vectors and
        -- S_AXIS_TDATA((i+1)*C_DATA_WIDTH-1 downto i*C_DATA_WIDTH)
        S_AXIS_TREADY : out std_logic_vector(C_NUM_INPUTS-1 downto 0);
        S_AXIS_TDATA  : in  std_logic_vector(C_NUM_INPUTS*C_DATA_WIDTH-1 downto 0);
        S_AXIS_TLAST  : in  std_logic_vector(C_NUM_INPUTS-1 downto 0);
        S_AXIS_TVALID : in  std_logic_vector(C_NUM_INPUTS-1 downto 0);

        M_AXIS_TREADY : in  std_logic;
        M_AXIS_TDATA  : out std_logic_vector(C_DATA_WIDTH-1 downto 0);
        M_AXIS_TLAST  : out std_logic;
        M_AXIS_TID    : out std_logic_vector(C_TID_WIDTH-1 downto 0);
        M_AXIS_TVALID : out std_logic;

        rst : in std_logic;
        clk : in std_logic
    );
end axis_round_robin_combiner;

architecture behavioral of axis_round_robin_combiner is

    signal s_index : unsigned(C_TID_WIDTH-1 downto 0);
    signal s_m_axis_tvalid : std_logic;

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if (rst = '0') then
                s_index <= (others => '0');
            elsif (M_AXIS_TREADY = '1' and s_m_axis_tvalid = '1') then
                if s_index = C_NUM_INPUTS-1 then
                    s_index <= (others => '0');
                else
                    s_index <= s_index + 1;
                end if;
            end if;
        end if;
    end process;

    -- Select the stream that s_index points to
    process(s_index, S_AXIS_TDATA, S_AXIS_TVALID, S_AXIS_TLAST, M_AXIS_TREADY)
    begin
        M_AXIS_TDATA <= (others => '0');
        M_AXIS_TLAST <= '0';
        s_m_axis_tvalid <= '0';
        S_AXIS_TREADY <= (others => '0');

        for i in 0 to C_NUM_INPUTS-1 loop
            if s_index = i then
                M_AXIS_TDATA <= S_AXIS_TDATA((i+1)*C_DATA_WIDTH-1 downto i*C_DATA_WIDTH);
                M_AXIS_TLAST <= S_AXIS_TLAST(i);
                s_m_axis_tvalid <= S_AXIS_TVALID(i);
                S_AXIS_TREADY(i) <= M_AXIS_TREADY;
            end if;
        end loop;
    end process;

    M_AXIS_TVALID <= s_m_axis_tvalid;
    M_AXIS_TID <= std_logic_vector(s_index);

end architecture behavioral;


library work;
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity axis_buffered_round_robin_combiner is
    generic(
        C_DATA_WIDTH : integer := 32;
        C_NUM_INPUTS : integer := 64;
        C_TID_WIDTH : integer := 6 -- must satisfy 2**C_TID_WIDTH >= C_NUM_INPUTS
    );
    port(
        -- Input stream i uses bit i of the control vectors and
        -- S_AXIS_TDATA((i+1)*C_DATA_WIDTH-1 downto i*C_DATA_WIDTH)
        S_AXIS_TREADY : out std_logic_vector(C_NUM_INPUTS-1 downto 0);
        S_AXIS_TDATA  : in  std_logic_vector(C_NUM_INPUTS*C_DATA_WIDTH-1 downto 0);
        S_AXIS_TLAST  : in  std_logic_vector(C_NUM_INPUTS-1 downto 0);
        S_AXIS_TVALID : in  std_logic_vector(C_NUM_INPUTS-1 downto 0);

        M_AXIS_TREADY : in  std_logic;
        M_AXIS_TDATA  : out std_logic_vector(C_DATA_WIDTH-1 downto 0);
        M_AXIS_TLAST  : out std_logic;
        M_AXIS_TID    : out std_logic_vector(C_TID_WIDTH-1 downto 0);
        M_AXIS_TVALID : out std_logic;

        rst : in std_logic;
        clk : in std_logic
    );
end axis_buffered_round_robin_combiner;

architecture behavioral of axis_buffered_round_robin_combiner is

    signal s_reg_tready : std_logic_vector(C_NUM_INPUTS-1 downto 0);
    signal s_reg_tdata : std_logic_vector(C_NUM_INPUTS*C_DATA_WIDTH-1 downto 0);
    signal s_reg_tlast : std_logic_vector(C_NUM_INPUTS-1 downto 0);
    signal s_reg_tvalid : std_logic_vector(C_NUM_INPUTS-1 downto 0);

begin

    -- One register slice per input stream
    g_registers: for i in 0 to C_NUM_INPUTS-1 generate
        g_register: entity work.axis_register_slice
            generic map(
                C_DATA_WIDTH => C_DATA_WIDTH,
                C_TID_WIDTH => 1
            )
            port map(
                S_AXIS_TREADY => S_AXIS_TREADY(i),
                S_AXIS_TDATA => S_AXIS_TDATA((i+1)*C_DATA_WIDTH-1 downto i*C_DATA_WIDTH),
                S_AXIS_TLAST => S_AXIS_TLAST(i),
                S_AXIS_TID => (others => '0'),
                S_AXIS_TVALID => S_AXIS_TVALID(i),

                M_AXIS_TREADY => s_reg_tready(i),
                M_AXIS_TDATA => s_reg_tdata((i+1)*C_DATA_WIDTH-1 downto i*C_DATA_WIDTH),
                M_AXIS_TLAST => s_reg_tlast(i),
                M_AXIS_TID => open,
                M_AXIS_TVALID => s_reg_tvalid(i),

                rst => rst,
                clk => clk
            );
    end generate;

    g_round_robin_combiner: entity work.axis_round_robin_combiner
        generic map(
            C_DATA_WIDTH => C_DATA_WIDTH,
            C_NUM_INPUTS => C_NUM_INPUTS,
            C_TID_WIDTH => C_TID_WIDTH
        )
        port map(
            S_AXIS_TREADY => s_reg_tready,
            S_AXIS_TDATA => s_reg_tdata,
            S_AXIS_TLAST => s_reg_tlast,
            S_AXIS_TVALID => s_reg_tvalid,

            M_AXIS_TREADY => M_AXIS_TREADY,
            M_AXIS_TDATA => M_AXIS_TDATA,
            M_AXIS_TLAST => M_AXIS_TLAST,
            M_AXIS_TID => M_AXIS_TID,
            M_AXIS_TVALID => M_AXIS_TVALID,

            clk => clk,
            rst => rst
        );

end architecture behavioral;
