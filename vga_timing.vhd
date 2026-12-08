library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity vga_timing is
	port(
		clk : in  std_logic;
		hs : out std_logic;
		vs : out std_logic;
		active : out std_logic;
		tick : out std_logic;
		px : out unsigned(9 downto 0);
		py : out unsigned(9 downto 0)
	);
end vga_timing;

architecture arch of vga_timing is
	signal h : unsigned(9 downto 0) := (others => '0');
	signal v : unsigned(9 downto 0) := (others => '0');
begin
	process(clk)
	begin
		if rising_edge(clk) then
			if h = to_unsigned(799, 10) then
				h <= (others => '0');
				if v = to_unsigned(524, 10) then
					v <= (others => '0');
				else
					v <= v + 1;
				end if;
			else
				h <= h + 1;
			end if;
		end if;
	end process;

	hs <= '0' when (h >= to_unsigned(656, 10) and h < to_unsigned(752, 10)) else '1';
	vs <= '0' when (v >= to_unsigned(490, 10) and v < to_unsigned(492, 10)) else '1';
	active <= '1' when (h < to_unsigned(640, 10) and v < to_unsigned(480, 10)) else '0';
	tick <= '1' when (h = to_unsigned(0, 10) and v = to_unsigned(480, 10)) else '0';
	px <= h;
	py <= v;
end arch;