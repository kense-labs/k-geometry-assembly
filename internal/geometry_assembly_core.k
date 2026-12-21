namespace geometry_assembly_core;

import std;

inline fn sum_mass(masses: const i64[:], n: i64) -> i64 {
    var total: i64 = 0;
    for i in 0..n { total += masses[i]; }
    return total;
}
