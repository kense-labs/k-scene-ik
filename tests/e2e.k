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
    print("E2E OK");
}
