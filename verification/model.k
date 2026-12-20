import std;
import math;
import vision_distort from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let k1s = [-0.6, -0.2, 0.0, 0.5, 0.6];
    for ki in 0..5 {
        let k1 = k1s[ki];
        for mi in 0..2 {
            let iters: i64 = if mi == 0 { 0 } else { 15 };
            let res = vision_distort::rectify(0.1, 0.1, k1, 0.0, iters);
            let expected = iters >= 1 && abs(k1) <= 0.5;
            let post = if expected {
                res.rc == 0 && res.residual < 1.0e-7
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
