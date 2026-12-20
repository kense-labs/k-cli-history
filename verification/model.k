import std;
import cli_history from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cap in 0..3 {
        for init_cnt in 0..3 {
            for cmd_i in 0..4 {
                if init_cnt <= cap {
                    var h = cli_history::History { cap: cap, count: init_cnt, .. };
                    if init_cnt >= 1 { h.entries[0] = "ls"; }
                    if init_cnt >= 2 { h.entries[1] = "pwd"; }
                    let cmd = if cmd_i == 0 { "" } else if cmd_i == 1 { "ls" } else if cmd_i == 2 { "pwd" } else { "git" };
                    let exp = cap > 0 && cmd_i != 0;
                    let is_dup = exp && init_cnt > 0 && ((init_cnt == 1 && cmd_i == 1) || (init_cnt == 2 && cmd_i == 2));
                    let r = cli_history::save_history(h, cmd);
                    let want_cnt = if !exp { init_cnt } else if is_dup { init_cnt } else if init_cnt == cap { cap } else { init_cnt + 1 };
                    let post = if exp {
                        r.rc == 0 && r.deduped == is_dup && r.count_after == want_cnt && h.count == want_cnt
                    } else {
                        r.rc > 0 && h.count == init_cnt
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
