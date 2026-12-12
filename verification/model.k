import std;
import web_router from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 16 { let target = str(if (i & 1) == 0 { "/a/" } else { "/b/" }, if (i & 2) == 0 { "1" } else { "" }, if (i & 4) == 0 { "" } else { "/z" });
        var p = web_router::Params { .. }; let ok = web_router::match_route("GET", "/a/:id", if i < 8 { "GET" } else { "POST" }, target, p);
        law(i, i == 0, ok, if ok { p.n == 1 && p.values[0][..] == "1" } else { p.n == 0 }); }
}
