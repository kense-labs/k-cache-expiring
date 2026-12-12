import std;
import cache_expiring from "..";

fn main() {
    var c = cache_expiring::Cache { .. }; for i in 3 { assert(cache_expiring::put(c, i, i, 1 + i)); }
    assert(cache_expiring::expire_keys(c, 1) == 1 && cache_expiring::put(c, 1, 9, 5) && cache_expiring::expire_keys(c, 3) == 1);
    let x, ok = cache_expiring::get(c, 1, 4); assert(ok && x == 9 && cache_expiring::expire_keys(c, 1) == -1 && c.now == 4);
    print("E2E OK");
}
