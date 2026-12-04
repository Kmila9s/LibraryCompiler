-- =============================================================================
--   IEEE.numeric_std_unsigned  —  STUB / declaration-only mirror (VHDL-2008)
-- =============================================================================
--
-- IEEE Std 1076-2008 §16.8.5: std_ulogic_vector / std_logic_vector read as
-- unsigned numbers. Kmila evaluates these operators with its numeric_std
-- implementation (the vector's arithmetic is unsigned while this package is in
-- use; to_slv / to_suv are to_unsigned of a natural). Declarations only.

library IEEE;
use IEEE.std_logic_1164.all;

package numeric_std_unsigned is

    function "+" (l, r : std_ulogic_vector) return std_ulogic_vector;
    function "+" (l : std_ulogic_vector; r : natural) return std_ulogic_vector;
    function "+" (l : natural; r : std_ulogic_vector) return std_ulogic_vector;
    function "-" (l, r : std_ulogic_vector) return std_ulogic_vector;
    function "-" (l : std_ulogic_vector; r : natural) return std_ulogic_vector;
    function "-" (l : natural; r : std_ulogic_vector) return std_ulogic_vector;
    function "*" (l, r : std_ulogic_vector) return std_ulogic_vector;
    function "/" (l, r : std_ulogic_vector) return std_ulogic_vector;
    function "rem" (l, r : std_ulogic_vector) return std_ulogic_vector;
    function "mod" (l, r : std_ulogic_vector) return std_ulogic_vector;

    function "<"  (l, r : std_ulogic_vector) return boolean;
    function ">"  (l, r : std_ulogic_vector) return boolean;
    function "<=" (l, r : std_ulogic_vector) return boolean;
    function ">=" (l, r : std_ulogic_vector) return boolean;

    function to_integer (arg : std_ulogic_vector) return natural;
    function to_slv (arg, size : natural) return std_logic_vector;
    function to_suv (arg, size : natural) return std_ulogic_vector;
    function resize (arg : std_ulogic_vector; new_size : natural) return std_ulogic_vector;
    function shift_left  (arg : std_ulogic_vector; count : natural) return std_ulogic_vector;
    function shift_right (arg : std_ulogic_vector; count : natural) return std_ulogic_vector;
    function rotate_left  (arg : std_ulogic_vector; count : natural) return std_ulogic_vector;
    function rotate_right (arg : std_ulogic_vector; count : natural) return std_ulogic_vector;

end package numeric_std_unsigned;
