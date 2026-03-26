library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity up_down_counter_tb is 
end up_down_counter_tb;

architecture Behavioral of up_down_counter_tb is
    -- Signal connect to DUT
    signal clk_tb       : std_logic := '0';
    signal reset_tb     : std_logic := '0';
    signal enable_tb    : std_logic := '0';
    signal up_down_tb   : std_logic := '0';
    signal count_tb     : std_logic_vector(3 downto 0);

    -- Clock period
    constant clk_period : time := 10ns;
begin

    -- Instantiate the DUT 
    dut: entity work.up_down_counter 
        port map (
            clk         => clk_tb,
            reset       => reset_tb,
            enable      => enable_tb,
            up_down     => up_down_tb,
            count       => count_tb
        );

    -- Clock generation process
    clk_gen_process: process
    begin
        while true loop
            clk_tb <= '0';
            wait for clk_period / 2;
            clk_tb <= '1';
            wait for clk_period / 2;
        end loop;
    end process;

        -- Stimulus process
    stim_proc: process
    begin
        -- Initial reset
        reset_tb <= '1';
        enable_tb <= '0';
        wait for 20 ns;
        reset_tb <= '0';
        wait for 20 ns;

        -- Enable counting up
        enable_tb <= '1';
        up_down_tb <= '1';
        wait for 80 ns;

        -- Count down
        up_down_tb <= '0';
        wait for 80 ns;

        -- Disable counting
        enable_tb <= '0';
        wait for 40 ns;

        -- Apply reset again
        reset_tb <= '1';
        wait for 20 ns;
        reset_tb <= '0';
        wait for 40 ns;

        -- Finish simulation
        wait;
    end process;


end Behavioral;
