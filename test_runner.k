namespace test_runner;

import std;

struct Report { passed: i64 = 0, failed: i64 = 0, expected_failures: i64 = 0, errors: i64 = 0, first: i64 = -1 }
inline fn record(r: Report&, index: i64, status: i64, expected: bool) {
    if status == 1 && expected { r.expected_failures += 1; return; }
    if status == 0 && !expected { r.passed += 1; return; }
    if status < 0 || status > 1 { r.errors += 1; } else { r.failed += 1; }
    if r.first < 0 { r.first = index; }
}
fn run_suite<F>(expected: const bool[:]) -> Report {
    var r = Report { .. }; for i in expected.len { var status: i64[1] = [-1]; F(i, status[..]); record(r, i, status[0], expected[i]); } return r;
}
