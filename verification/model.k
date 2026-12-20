import std;
import geometry_assembly from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let p0s: const i64[4] = [-1, 0, 1, 2];
    let p1s: const i64[4] = [-1, 0, 1, 2];
    let m:   const i64[2] = [10, 20];
    for i in 0..4 {
        for j in 0..4 {
            let ps: const i64[2] = [p0s[i], p1s[j]];
            let in_rng = p0s[i] < 2 && p1s[j] < 2;
            let self_loop = p0s[i] == 0 || p1s[j] == 1;
            let mutual = p0s[i] == 1 && p1s[j] == 0;
            let exp = in_rng && !self_loop && !mutual;
            let r = geometry_assembly::compose_parts(ps[..], m[..], 2);
            let post = if exp { r.rc == 0 && r.total_mass == 30 && r.max_depth <= 1 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
