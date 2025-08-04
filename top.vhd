library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top is
    Port (leds : out STD_LOGIC_VECTOR(5 downto 0);
          input1 : in STD_LOGIC_VECTOR(5 downto 0);
          input2 : in STD_LOGIC_VECTOR(5 downto 0);
          clk : in STD_LOGIC);
end top;

architecture Behavioral of top is

    component full_adder 
        Port (a : in STD_LOGIC;
              b : in STD_LOGIC;
              carry_in : in STD_LOGIC;
              carry_out : out STD_LOGIC;
              sum_out : out STD_LOGIC; 
              clk : in STD_LOGIC);
    end component;

    signal carry : STD_LOGIC_VECTOR(5 downto 0);


    begin
        six_bit_adder: for i in 0 to 5 generate
            first_step: if (i=0) generate
                BIT0: full_adder port map(input1(i), input2(i), '0', carry(i), leds(i), clk);
            end generate;
            other_steps: if (i/=0) generate
                BIT1TO5: full_adder port map(input1(i), input2(i), carry(i-1), carry(i), leds(i), clk);
            end generate;
        end generate;
        
        
end Behavioral;
