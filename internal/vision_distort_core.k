namespace vision_distort_core;

import std;

inline fn distort_factor(r2: f64, k1: f64, k2: f64) -> f64 {
    return 1.0 + k1 * r2 + k2 * r2 * r2;
}
