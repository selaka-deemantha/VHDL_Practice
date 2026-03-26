library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity up_down_counter is
    Port (
        clk    : in  std_logic;
        reset  : in  std_logic;  -- synchronous reset
        enable : in  std_logic;
        up_down: in  std_logic;  -- '1' = up, '0' = down
        count  : out std_logic_vector(3 downto 0)
    );
end up_down_counter;

architecture Behavioral of up_down_counter is
    signal cnt : unsigned(3 downto 0) := (others => '0');
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                cnt <= (others => '0');
            elsif enable = '1' then
                if up_down = '1' then
                    cnt <= cnt + 1;  -- up count
                else
                    cnt <= cnt - 1;  -- down count
                end if;
            end if;
        end if;
    end process;

    count <= std_logic_vector(cnt);

end Behavioral;

