library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_REG_4_PIPO is
end TB_REG_4_PIPO;

architecture Behavioral of TB_REG_4_PIPO is

    component REG_4_PIPO is
      Port (input: in std_logic_vector(3 downto 0);
            clk_reg: in std_logic;
            output: out std_logic_vector(3 downto 0));
    end component;

    signal s_input   : std_logic_vector(3 downto 0);
    signal s_clk_reg : std_logic;
    signal s_output  : std_logic_vector(3 downto 0);

begin

    UUT: REG_4_PIPO 
        Port Map (
            input   => s_input,
            clk_reg => s_clk_reg,
            output  => s_output
        );

    s_clk_reg <= '0', 
                 '1' after 10ns, '0' after 20ns, 
                 '1' after 30ns, '0' after 40ns, 
                 '1' after 50ns, '0' after 60ns,
                 '1' after 70ns, '0' after 80ns;

    s_input <= "0000",           
               "1010" after 5ns,  
               "0011" after 25ns, 
               "1111" after 45ns,
               "0101" after 65ns; 

end Behavioral;