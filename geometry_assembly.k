namespace geometry_assembly;

import std;
import .internal.geometry_assembly_core;

struct AssemblySummary {
    ok:         bool = false,
    rc:         i64  = 0,
    part_count: i64  = 0,
    total_mass: i64  = 0,
    max_depth:  i64  = 0,
}

inline fn assembly_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_part_count_or_mass"; }
    if rc == 2 { return "parent_index_out_of_range"; }
    return "cyclic_assembly_dependency";
}

inline fn compose_parts(parents: const i64[:], masses: const i64[:], n: i64) -> AssemblySummary {
    if n <= 0 || n > 16 || n > parents.len || n > masses.len {
        return AssemblySummary { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        if masses[i] <= 0 { return AssemblySummary { ok: false, rc: 1, .. }; }
        if parents[i] < -1 || parents[i] >= n { return AssemblySummary { ok: false, rc: 2, .. }; }
    }
    var lp: i64[16] = [0; 16];
    for i in 0..n { lp[i & 15] = parents[i]; }
    var max_d: i64 = 0;
    for i in 0..n {
        var cur = lp[i & 15];
        var steps: i64 = 0;
        while cur != -1 {
            steps += 1;
            if steps > n { return AssemblySummary { ok: false, rc: 3, .. }; }
            cur = lp[cur & 15];
        }
        if steps > max_d { max_d = steps; }
    }
    return AssemblySummary {
        ok:         true,
        rc:         0,
        part_count: n,
        total_mass: geometry_assembly_core::sum_mass(masses, n),
        max_depth:  max_d,
    };
}
