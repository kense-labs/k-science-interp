import std;
import math;
import science_interp from "..";

fn main() {
    let xs = [0.0, 2.0, 4.0];
    let ys = [1.0, 5.0, 9.0];
    let r = science_interp::interpolate(xs[..], ys[..], 3.0);
    assert(r.ok && abs(r.value - 7.0) < 1.0e-12 && abs(r.slope - 2.0) < 1.0e-12 && r.segment == 1);

    let oob = science_interp::interpolate(xs[..], ys[..], 5.0);
    assert(!oob.ok && oob.rc == 3);
    assert(science_interp::interp_diagnostic(oob.rc) == "query point out of interpolation domain");

    let r_end = science_interp::interpolate(xs[..], ys[..], 4.0);
    assert(r_end.ok && abs(r_end.value - 9.0) < 1.0e-12);

    let s1 = [0.0];
    let bad1 = science_interp::interpolate(s1[..], s1[..], 0.0);
    assert(!bad1.ok && bad1.rc == 1);
    assert(science_interp::interp_diagnostic(0) == "ok");
    assert(science_interp::interp_diagnostic(1) == "need at least two matching knots");
    let nx = [0.0, 2.0, 2.0];
    let bad2 = science_interp::interpolate(nx[..], ys[..], 1.0);
    assert(!bad2.ok && bad2.rc == 2);
    assert(science_interp::interp_diagnostic(2) == "knots are not strictly increasing");
    print("E2E OK");
}
