-- =============================================================================
--   IEEE.numeric_bit_unsigned  —  STUB / declaration-only mirror (VHDL-2008)
-- =============================================================================
--
-- IEEE Std 1076-2008 §16.8.5: bit_vector read as an unsigned number. Kmila
-- evaluates these with its numeric_std implementation (unsigned arithmetic on
-- bit_vector while this package is in use; to_bv is to_unsigned of a natural).
-- Declarations only.

package numeric_bit_unsigned is

    function "+" (l, r : bit_vector) return bit_vector;
    function "+" (l : bit_vector; r : natural) return bit_vector;
    function "-" (l, r : bit_vector) return bit_vector;
    function "-" (l : bit_vector; r : natural) return bit_vector;
    function "*" (l, r : bit_vector) return bit_vector;
    function "/" (l, r : bit_vector) return bit_vector;

    function "<"  (l, r : bit_vector) return boolean;
    function ">"  (l, r : bit_vector) return boolean;
    function "<=" (l, r : bit_vector) return boolean;
    function ">=" (l, r : bit_vector) return boolean;

    function to_integer (arg : bit_vector) return natural;
    function to_bv (arg, size : natural) return bit_vector;
    function resize (arg : bit_vector; new_size : natural) return bit_vector;

end package numeric_bit_unsigned;
