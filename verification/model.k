import std;
import test_runner from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 36 { var r = test_runner::Report { .. }; let mask = i / 9;
        let a = i % 9 / 3; let b = i % 3; test_runner::record(r, 0, a, (mask & 1) != 0); test_runner::record(r, 1, b, (mask & 2) != 0);
        let expected = a == mask % 2 && b == mask / 2;
        law(i, expected, r.first < 0, r.passed + r.failed + r.expected_failures + r.errors == 2 && r.first == (if expected { -1 } else if a != mask % 2 { 0 } else { 1 })); }
}
