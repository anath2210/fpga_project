library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.digger_pkg.all;

package demo_pkg is
	function make_demo return game_state_t;
end package;

package body demo_pkg is

	function make_demo return game_state_t is
		variable s : game_state_t;
	begin
		-- set all rows to dirt except row 0 (sky)
		s.dirt := (others => '1');
		for x in 0 to COLS-1 loop
			s.dirt(x) := '0';
		end loop;

		-- horizontal tunnel on row 3, vertical shaft tunnel on column 10
		for x in 2 to 17 loop
			s.dirt(3*COLS + x) := '0';
		end loop;
		for y in 1 to 10 loop
			s.dirt(y*COLS + 10) := '0';
		end loop;

		s.gstate := 0;
		s.gtimer := 0;
		s.lives  := 3;

		s.px     := 5;  						-- player position and direction
		s.py     := 3;  
		s.pdir   := 3;      
		s.pcnt   := 0;  
		s.pcool  := 0;							-- pump length
		s.hlen   := 2;                             

		s.ex     := (8, 12, 10);
		s.ey     := (3, 3, 8);
		s.einfl  := (0, 1, 0);                  -- enemy 1 - slightly inflated
		s.eghost := (0, 0, 10);                 -- enemy 2 - ghost
		s.ecnt   := (others => 0);
		s.ealive := (others => '1');

		s.rx     := (14, 4);
		s.ry     := (3, 6);
		s.rstate := (0, 1);                     -- rock 1 wobbling
		s.rtimer := (0, 4);

		s.lfsr   := x"ACE1";
		return s;
	end function;

end package body;
