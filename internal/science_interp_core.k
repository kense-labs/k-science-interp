namespace science_interp_core;

import std;

inline fn validate_and_locate(xs: const f64[:], n: i64, x: f64) -> i64 {
    var seg: i64 = 0;
    var prev = xs[0];
    for i in 1..n {
        let cur = xs[i];
        if cur <= prev { return -1; }
        if cur <= x { seg = i; }
        prev = cur;
    }
    return if seg > n - 2 { n - 2 } else { seg };
}
