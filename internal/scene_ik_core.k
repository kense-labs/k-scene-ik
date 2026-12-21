namespace scene_ik_core;

import std;

inline fn clamp_reach(d: i64, lo: i64, hi: i64) -> i64 {
    if d < lo { return lo; }
    if d > hi { return hi; }
    return d;
}
