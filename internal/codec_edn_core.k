namespace codec_edn_core;

import std;

inline fn is_ws(b: u8) -> bool {
    return b == 32 || b == 9 || b == 10 || b == 13 || b == 44;
}

inline fn is_sym(b: u8) -> bool {
    return (b >= 97 && b <= 122) || (b >= 65 && b <= 90) || (b >= 48 && b <= 57) || b == 45 || b == 95 || b == 47;
}
