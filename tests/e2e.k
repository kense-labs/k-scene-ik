import std;
import scene_ik from "..";

fn main() {
    var c = scene_ik::IkChain { l1: 10, l2: 6, target_dist: 12, clamp_target: false };
    let r = scene_ik::solve_chain(c);
    assert(r.ok && r.solved_dist == 12 && !r.fully_extended);

    var far = scene_ik::IkChain { l1: 10, l2: 6, target_dist: 25, clamp_target: false };
    let e = scene_ik::solve_chain(far);
    assert(!e.ok && e.rc == 3);
    assert(scene_ik::ik_diagnostic(e.rc) == "target_unreachable");

    var cl = scene_ik::IkChain { l1: 10, l2: 6, target_dist: 25, clamp_target: true };
    let r2 = scene_ik::solve_chain(cl);
    assert(r2.ok && r2.solved_dist == 16 && r2.fully_extended);
    assert(scene_ik::ik_diagnostic(0) == "ok");
    assert(scene_ik::ik_diagnostic(1) == "invalid_bone_lengths");
    assert(scene_ik::ik_diagnostic(2) == "negative_target_distance");
    assert(scene_ik::ik_diagnostic(3) == "target_unreachable");
    assert(scene_ik::ik_diagnostic(99) == "unknown_error");
    var cov_s_1 = scene_ik::IkChain { l1: 0, l2: 6, target_dist: 12, clamp_target: false };
    let cov_r_1 = scene_ik::solve_chain(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = scene_ik::IkChain { l1: 10, l2: 6, target_dist: -1, clamp_target: false };
    let cov_r_2 = scene_ik::solve_chain(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
