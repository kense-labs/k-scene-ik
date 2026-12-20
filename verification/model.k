import std;
import scene_ik from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ds: i64[4] = [2, 10, 16, 25];
    for di in 0..4 {
        for cl in 0..2 {
            for l_ok in 0..2 {
                let d = ds[di];
                let l1: i64 = if l_ok == 1 { 10 } else { 0 };
                var c = scene_ik::IkChain { l1: l1, l2: 6, target_dist: d, clamp_target: cl == 1 };
                let res = scene_ik::solve_chain(c);
                let in_r = d >= 4 && d <= 16;
                let exp = (l_ok == 1) && (cl == 1 || in_r);
                let post = if exp {
                    res.rc == 0 && res.solved_dist >= 4 && res.solved_dist <= 16
                } else {
                    res.rc > 0 && res.solved_dist == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
