library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity full_adder is
    Port (a : in STD_LOGIC;
          b : in STD_LOGIC;
          carry_in : in STD_LOGIC;
          carry_out : out STD_LOGIC;
          sum_out : out STD_LOGIC; 
          clk : in STD_LOGIC);
end full_adder;

architecture Behavioral of full_adder is
    begin
        adding: process(a, b, carry_in, clk)
        begin
            if rising_edge(clk) then
                sum_out <= not(carry_in xor a xor b);
                carry_out <=  (a and b) or (carry_in and a) or (carry_in and b); 
            end if;
        end process;

        
end Behavioral;
