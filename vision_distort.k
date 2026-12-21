namespace vision_distort;

import std;
import math;
import .internal.vision_distort_core;

struct RectifiedPoint {
    ok:       bool = false,
    rc:       i64  = 0,
    ux:       f64  = 0.0,
    uy:       f64  = 0.0,
    residual: f64  = 0.0,
}

inline fn distort_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid distortion coefficients (|k1|,|k2|<=0.5) or max_iter";
}

// Undistorts normalized image point (xd, yd) under radial model xd = x*(1 + k1*r^2 + k2*r^4)
inline fn rectify(xd: f64, yd: f64, k1: f64, k2: f64, max_iter: i64) -> RectifiedPoint {
    if max_iter < 1 || abs(k1) > 0.5 || abs(k2) > 0.5 {
        return RectifiedPoint { ok: false, rc: 1, .. };
    }
    var x = xd;
    var y = yd;
    for it in 0..max_iter {
        let r2 = x * x + y * y;
        let f = vision_distort_core::distort_factor(r2, k1, k2);
        if abs(f) < 1.0e-9 { break; }
        x = xd / f;
        y = yd / f;
    }
    let r2f = x * x + y * y;
    let ff = vision_distort_core::distort_factor(r2f, k1, k2);
    let err = sqrt((x * ff - xd) * (x * ff - xd) + (y * ff - yd) * (y * ff - yd));
    return RectifiedPoint { ok: true, rc: 0, ux: x, uy: y, residual: err };
}
