-- =============================================================================
--   IEEE.numeric_bit  —  STUB / declaration-only mirror
-- =============================================================================
--
-- IEEE Std 1076-2008 §16.8.4 (numeric_bit): unsigned and signed as arrays of
-- BIT. Kmila evaluates the operators and conversions with its numeric_std
-- implementation over '0'/'1' values; objects of these types start at '0'
-- (BIT'left). Declarations only.

package numeric_bit is

    type unsigned is array (natural range <>) of bit;
    type signed   is array (natural range <>) of bit;

    function to_integer  (arg : unsigned) return natural;
    function to_integer  (arg : signed)   return integer;
    function to_unsigned (arg, size : natural) return unsigned;
    function to_signed   (arg : integer; size : natural) return signed;
    function resize (arg : unsigned; new_size : natural) return unsigned;
    function resize (arg : signed;   new_size : natural) return signed;

    function "+" (l, r : unsigned) return unsigned;
    function "+" (l, r : signed)   return signed;
    function "+" (l : unsigned; r : natural) return unsigned;
    function "+" (l : signed;   r : integer) return signed;
    function "-" (l, r : unsigned) return unsigned;
    function "-" (l, r : signed)   return signed;
    function "-" (l : unsigned; r : natural) return unsigned;
    function "-" (l : signed;   r : integer) return signed;
    function "-" (arg : signed) return signed;
    function "abs" (arg : signed) return signed;
    function "*" (l, r : unsigned) return unsigned;
    function "*" (l, r : signed)   return signed;
    function "/" (l, r : unsigned) return unsigned;
    function "/" (l, r : signed)   return signed;
    function "rem" (l, r : unsigned) return unsigned;
    function "mod" (l, r : signed)   return signed;

    function "<"  (l, r : unsigned) return boolean;
    function "<"  (l, r : signed)   return boolean;
    function ">"  (l, r : unsigned) return boolean;
    function ">"  (l, r : signed)   return boolean;
    function "<=" (l, r : unsigned) return boolean;
    function "<=" (l, r : signed)   return boolean;
    function ">=" (l, r : unsigned) return boolean;
    function ">=" (l, r : signed)   return boolean;
    function "="  (l, r : unsigned) return boolean;
    function "="  (l, r : signed)   return boolean;
    function "/=" (l, r : unsigned) return boolean;
    function "/=" (l, r : signed)   return boolean;

    function shift_left   (arg : unsigned; count : natural) return unsigned;
    function shift_left   (arg : signed;   count : natural) return signed;
    function shift_right  (arg : unsigned; count : natural) return unsigned;
    function shift_right  (arg : signed;   count : natural) return signed;
    function rotate_left  (arg : unsigned; count : natural) return unsigned;
    function rotate_left  (arg : signed;   count : natural) return signed;
    function rotate_right (arg : unsigned; count : natural) return unsigned;
    function rotate_right (arg : signed;   count : natural) return signed;

    function rising_edge  (signal s : bit) return boolean;
    function falling_edge (signal s : bit) return boolean;

end package numeric_bit;
