namespace scene_ik;

import std;
import .internal.scene_ik_core;

struct IkChain {
    l1:           i64  = 10,
    l2:           i64  = 6,
    target_dist:  i64  = 12,
    clamp_target: bool = false,
}

struct IkSolution {
    ok:             bool = false,
    rc:             i64  = 0,
    solved_dist:    i64  = 0,
    fully_extended: bool = false,
}

inline fn ik_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_bone_lengths"; }
    if rc == 2 { return "negative_target_distance"; }
    if rc == 3 { return "target_unreachable"; }
    return "unknown_error";
}

inline fn solve_chain(req: IkChain&) -> IkSolution {
    if req.l1 <= 0 || req.l2 <= 0 {
        return IkSolution { ok: false, rc: 1, .. };
    }
    if req.target_dist < 0 {
        return IkSolution { ok: false, rc: 2, .. };
    }
    let min_r = abs(req.l1 - req.l2);
    let max_r = req.l1 + req.l2;
    if !req.clamp_target && (req.target_dist < min_r || req.target_dist > max_r) {
        return IkSolution { ok: false, rc: 3, .. };
    }
    let sd = scene_ik_core::clamp_reach(req.target_dist, min_r, max_r);
    return IkSolution { ok: true, rc: 0, solved_dist: sd, fully_extended: sd == max_r };
}
