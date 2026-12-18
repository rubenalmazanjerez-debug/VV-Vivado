library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity REG_4_PIPO is
  Port (input: in std_logic_vector(3 downto 0);
        clk_reg: in std_logic;
        output: out std_logic_vector(3 downto 0)
  );
end REG_4_PIPO;

architecture Estructural of REG_4_PIPO is

    component D_FF is
      Port (D, clk: in std_logic; 
            Q, nQ: out std_logic);
    end component;
    
    component ila_0
    port (
        clk    : in std_logic;
        probe0 : in std_logic_vector(3 downto 0);
        probe1 : in std_logic_vector(3 downto 0)
    );
    end component;
    
    signal output_internal : std_logic_vector(3 downto 0);
    
begin
 
    biestables: for i in 0 to 3 generate
        FF: D_FF port map (
            D   => input(i),     
            clk => clk_reg,     
            Q   => output_internal(i)
        );
    end generate biestables;
    
    mi_analizador: ila_0
    port map (
        clk    => clk_reg,  
        probe0 => input,    
        probe1 => output_internal    
    );
    
    output <= output_internal;

end Estructural;