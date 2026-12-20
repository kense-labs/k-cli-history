import std;
import cli_history from "..";

fn main() {
    var h = cli_history::History { cap: 2, .. };
    let r1 = cli_history::save_history(h, "build");
    assert(r1.ok && !r1.deduped && r1.count_after == 1);
    let r2 = cli_history::save_history(h, "build");
    assert(r2.ok && r2.deduped && r2.count_after == 1);
    assert(cli_history::save_history(h, "test").ok);
    let r3 = cli_history::save_history(h, "verify");
    assert(r3.ok && r3.count_after == 2 && h.evicted == 1 && h.entries[0][..] == "test" && h.entries[1][..] == "verify");

    let e = cli_history::save_history(h, "   ");
    assert(!e.ok && e.rc == 2);
    assert(cli_history::history_diagnostic(e.rc) == "blank_or_oversized_command");
    assert(cli_history::history_diagnostic(99) == "unknown_error");
    var bad_h = cli_history::History { cap: 0, .. };
    let e1 = cli_history::save_history(bad_h, "ls");
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
