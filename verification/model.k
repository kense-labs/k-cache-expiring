import std;
import cache_expiring from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 80 { var c = cache_expiring::Cache { .. }; cache_expiring::put(c, 1, 9, i / 10 + 1); let x, ok = cache_expiring::get(c, 1, i % 10);
        law(i, i % 10 <= i / 10, ok, if ok { x == 9 && c.n == 1 } else { c.n == 0 }); }
}
