namespace web_router;

import std;

struct Params { names: u8[..63][16] = [default<u8[..63]>(); 16], values: u8[..255][16] = [default<u8[..255]>(); 16], n: i64 = 0 }
fn match_route(method: const u8[:], pattern: const u8[:], actual: const u8[:], target: const u8[:], out: Params&) -> bool {
    let path, query, has = split_once(target, '?');
    if method != actual || method.len == 0 || !starts_with(path, "/") || !starts_with(pattern, "/") { return false; }
    var a = 1; var b = 1; var tmp = Params { .. };
    loop {
        let k, more, x = split_once(pattern[a..], '/'); let v, tail, y = split_once(path[b..], '/');
        if x != y { return false; }
        if starts_with(k, ":") {
            if k.len < 2 || k.len > 64 || v.len == 0 || v.len > 255 || tmp.n == 16 { return false; }
            tmp.names[tmp.n] = k[1..]; tmp.values[tmp.n] = v; tmp.n += 1; }
        else if k != v { return false; }
        if !x { break; } a += k.len + 1; b += v.len + 1; }
    out = tmp; return true;
}
