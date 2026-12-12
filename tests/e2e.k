import std;
import test_runner from "..";

fn main() {
    let r = test_runner::run_suite([false, true, false]) { i, status => status[0] = if i == 0 { 0 } else if i == 1 { 1 } else { -1 }; };
    assert(r.passed == 1 && r.expected_failures == 1 && r.errors == 1 && r.first == 2);
    print("E2E OK");
}
