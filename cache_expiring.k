namespace cache_expiring;

import std;

struct Item { key: i64 = 0, value: i64 = 0, end: i64 = 0 }
struct Cache { items: Item[128] = [Item { .. }; 128], n: i64 = 0, now: i64 = 0 }
inline fn expire_keys(c: Cache&, now: i64) -> i64 {
    if now < c.now || c.n < 0 || c.n > 128 { return -1; } c.now = now; var kept = 0;
    for i in c.n { if c.items[i].end <= now { continue; } c.items[kept] = c.items[i]; kept += 1; }
    let count = c.n - kept; c.n = kept; return count;
}
inline fn put(c: Cache&, key: i64, v: i64, ttl: i64) -> bool {
    if ttl <= 0 || ttl > 9223372036854775807 - c.now || c.n < 0 || c.n > 128 { return false; }
    let n = c.n; var j = n;
    for i in n { if c.items[i & 127].key == key { j = i; break; } }
    if j == 128 { return false; } c.items[j & 127] = Item { key, v, c.now + ttl }; if j == n { c.n = n + 1; } return true;
}
inline fn get(c: Cache&, key: i64, now: i64) -> i64, bool {
    if expire_keys(c, now) < 0 { return 0, false; }
    for i in c.n { let idx = i & 127; if c.items[idx].key == key { return c.items[idx].value, true; } } return 0, false;
}
