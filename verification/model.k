import std;
import math;
import science_interp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let qxs = [-1.0, 0.0, 1.5, 4.0, 5.0];
    for mono in 0..2 {
        let xs = if mono == 1 { [0.0, 2.0, 4.0] } else { [0.0, 2.0, 2.0] };
        let ys = [1.0, 5.0, 9.0];
        for qi in 0..5 {
            let x = qxs[qi];
            let res = science_interp::interpolate(xs[..], ys[..], x);
            let exp = mono == 1 && x >= 0.0 && x <= 4.0;
            let post = if exp {
                res.rc == 0 && abs(res.value - (2.0 * x + 1.0)) < 1.0e-12
            } else {
                res.rc > 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
