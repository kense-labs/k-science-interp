namespace science_interp;

import std;
import .internal.science_interp_core;

struct InterpResult {
    ok:      bool = false,
    rc:      i64  = 0,
    value:   f64  = 0.0,
    slope:   f64  = 0.0,
    segment: i64  = 0,
}

fn interp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "need at least two matching knots"; }
    if rc == 2 { return "knots are not strictly increasing"; }
    return "query point out of interpolation domain";
}

fn interpolate(xs: const f64[:], ys: const f64[:], x: f64) -> InterpResult {
    let n = xs.len;
    if n < 2 || ys.len != n {
        return InterpResult { ok: false, rc: 1, .. };
    }
    if !science_interp_core::is_strictly_increasing(xs, n) {
        return InterpResult { ok: false, rc: 2, .. };
    }
    if x < xs[0] || x > xs[n - 1] {
        return InterpResult { ok: false, rc: 3, .. };
    }
    let seg = science_interp_core::locate_segment(xs, n, x);
    let dx = xs[seg + 1] - xs[seg];
    let slope = (ys[seg + 1] - ys[seg]) / dx;
    let val = ys[seg] + slope * (x - xs[seg]);
    return InterpResult { ok: true, rc: 0, value: val, slope: slope, segment: seg };
}
