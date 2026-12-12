namespace cache_expiring;

import std;

struct Item { key: i64 = 0, value: i64 = 0, end: i64 = 0 }
struct Cache { items: Item[128] = [Item { .. }; 128], n: i64 = 0, now: i64 = 0 }
fn expire_keys(c: Cache&, now: i64) -> i64 {
    if now < c.now { return -1; } c.now = now; var kept = 0;
    for i in c.n { if c.items[i].end <= now { continue; } c.items[kept] = c.items[i]; kept += 1; }
    let count = c.n - kept; c.n = kept; return count;
}
fn put(c: Cache&, key: i64, v: i64, ttl: i64) -> bool {
    if ttl <= 0 || ttl > 9223372036854775807 - c.now { return false; }
    var j = c.n; for i in c.n { if c.items[i].key == key { j = i; break; } }
    if j == 128 { return false; } c.items[j] = Item { key, v, c.now + ttl }; if j == c.n { c.n += 1; } return true;
}
fn get(c: Cache&, key: i64, now: i64) -> i64, bool {
    if expire_keys(c, now) < 0 { return 0, false; }
    for i in c.n { if c.items[i].key == key { return c.items[i].value, true; } } return 0, false;
}
