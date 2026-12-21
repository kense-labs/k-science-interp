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

inline fn interp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "need at least two matching knots"; }
    if rc == 2 { return "knots are not strictly increasing"; }
    return "query point out of interpolation domain";
}

inline fn interpolate(xs: const f64[:], ys: const f64[:], x: f64) -> InterpResult {
    let n = xs.len;
    if n < 2 || ys.len != n {
        return InterpResult { ok: false, rc: 1, .. };
    }
    let seg = science_interp_core::validate_and_locate(xs, n, x);
    if seg < 0 {
        return InterpResult { ok: false, rc: 2, .. };
    }
    if x < xs[0] || x > xs[n - 1] {
        return InterpResult { ok: false, rc: 3, .. };
    }
    let s1 = seg + 1;
    let x0 = xs[seg];
    let x1 = xs[s1];
    let y0 = ys[seg];
    let y1 = ys[s1];
    let dx = x1 - x0;
    let slope = (y1 - y0) / dx;
    let val = y0 + slope * (x - x0);
    return InterpResult { ok: true, rc: 0, value: val, slope: slope, segment: seg };
}
