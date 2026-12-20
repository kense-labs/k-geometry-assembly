import std;
import geometry_assembly from "..";

fn main() {
    let p: const i64[3] = [-1, 0, 1];
    let m: const i64[3] = [100, 50, 25];
    let r = geometry_assembly::compose_parts(p[..], m[..], 3);
    assert(r.ok && r.part_count == 3 && r.total_mass == 175 && r.max_depth == 2);

    let cyc: const i64[2] = [1, 0];
    let m2:  const i64[2] = [10, 20];
    let bad = geometry_assembly::compose_parts(cyc[..], m2[..], 2);
    assert(!bad.ok && bad.rc == 3);
    assert(geometry_assembly::assembly_diagnostic(bad.rc) == "cyclic_assembly_dependency");

    let b1 = geometry_assembly::compose_parts(p[..], m[..], 0);
    assert(!b1.ok && b1.rc == 1);
    assert(geometry_assembly::assembly_diagnostic(0) == "ok");
    assert(geometry_assembly::assembly_diagnostic(1) == "invalid_part_count_or_mass");
    print("E2E OK");
}
