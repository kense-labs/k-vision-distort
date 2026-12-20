import std;
import math;
import vision_distort from "..";

fn main() {
    // True point (0.2, 0.1), r2=0.05, k1=-0.2, k2=0.0 -> f=0.99 -> xd=0.198, yd=0.099
    let r = vision_distort::rectify(0.198, 0.099, -0.2, 0.0, 20);
    assert(r.ok && abs(r.ux - 0.2) < 1.0e-10 && abs(r.uy - 0.1) < 1.0e-10 && r.residual < 1.0e-10);

    let bad = vision_distort::rectify(0.1, 0.1, 0.9, 0.0, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(vision_distort::distort_diagnostic(bad.rc) == "invalid distortion coefficients (|k1|,|k2|<=0.5) or max_iter");
    print("E2E OK");
}
