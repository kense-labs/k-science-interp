namespace science_interp_core;

import std;

fn is_strictly_increasing(xs: const f64[:], n: i64) -> bool {
    for i in 1..n {
        if xs[i] <= xs[i - 1] { return false; }
    }
    return true;
}

fn locate_segment(xs: const f64[:], n: i64, x: f64) -> i64 {
    var lo: i64 = 0;
    var hi: i64 = n - 2;
    while lo < hi {
        let mid = (lo + hi + 1) / 2;
        if xs[mid] <= x { lo = mid; } else { hi = mid - 1; }
    }
    return lo;
}
