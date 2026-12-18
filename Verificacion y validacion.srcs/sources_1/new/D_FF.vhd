library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity D_FF is
  Port (D, clk: in std_logic; 
        Q, nQ: out std_logic);
end D_FF;

architecture Behavioral of D_FF is

begin
    process(clk)
    begin
        if rising_edge(clk) then
            Q <= D;
            nQ  <= not D;
        end if;
    end process;
end Behavioral;