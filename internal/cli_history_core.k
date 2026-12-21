namespace cli_history_core;

import std;

inline fn is_blank(s: const u8[:]) -> bool {
    for i in 0..s.len {
        if s[i] != 32 && s[i] != 9 { return false; }
    }
    return true;
}
