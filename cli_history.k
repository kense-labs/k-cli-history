namespace cli_history;

import std;
import .internal.cli_history_core;

struct History {
    cap:     i64         = 8,
    count:   i64         = 0,
    evicted: i64         = 0,
    entries: u8[..63][8] = [""; 8],
}

struct SaveResult {
    ok:          bool = false,
    rc:          i64  = 0,
    deduped:     bool = false,
    count_after: i64  = 0,
}

fn history_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_history_capacity"; }
    if rc == 2 { return "blank_or_oversized_command"; }
    return "unknown_error";
}

fn save_history(h: History&, cmd: const u8[:]) -> SaveResult {
    if h.cap <= 0 || h.cap > 8 || h.count < 0 || h.count > h.cap {
        return SaveResult { ok: false, rc: 1, count_after: h.count, .. };
    }
    if cli_history_core::is_blank(cmd) || cmd.len > 63 {
        return SaveResult { ok: false, rc: 2, count_after: h.count, .. };
    }
    if h.count > 0 && h.entries[h.count - 1][..] == cmd {
        return SaveResult { ok: true, rc: 0, deduped: true, count_after: h.count };
    }
    if h.count == h.cap {
        for i in 0..(h.cap - 1) {
            h.entries[i] = h.entries[i + 1][..];
        }
        h.entries[h.cap - 1] = cmd;
        h.evicted += 1;
        return SaveResult { ok: true, rc: 0, deduped: false, count_after: h.count };
    }
    h.entries[h.count] = cmd;
    h.count += 1;
    return SaveResult { ok: true, rc: 0, deduped: false, count_after: h.count };
}
