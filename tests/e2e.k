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
    print("E2E OK");
}
