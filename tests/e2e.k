import std;
import web_router from "..";

fn main() {
    var p = web_router::Params { .. }; assert(web_router::match_route("GET", "/a/:id/:slug", "GET", "/a/17/news?q=1", p) && p.n == 2 && p.names[1][..] == "slug" && p.values[1][..] == "news");
    assert(!web_router::match_route("GET", "/a/:id", "GET", "/a/", p) && p.n == 2);
    print("E2E OK");
}
