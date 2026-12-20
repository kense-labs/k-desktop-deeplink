import std;
import desktop_deeplink from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for k in 0..24 {
        let m = k % 8;
        let u: const u8[:] = if m == 0 { "" }
            else if m == 1 { "kense://" }
            else if m == 2 { "http://open" }
            else if m == 3 { "kense://bad" }
            else if m == 4 { "kense://open" }
            else if m == 5 { "kense://settings" }
            else if m == 6 { "kense://share" }
            else { "other://open" };
        let exp = m >= 4 && m <= 6;
        let er = if m == 4 { 1 } else if m == 5 { 2 } else if m == 6 { 3 } else { 0 };
        let r = desktop_deeplink::route_url(u);
        let post = if exp {
            r.rc == 0 && r.route_id == er && r.path_len == u.len - 8
        } else {
            r.rc > 0 && r.route_id == 0
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
