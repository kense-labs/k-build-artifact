namespace build_artifact_core;

import std;

inline fn valid_item(name: const u8[:], size: i64, csum: i64) -> bool {
    return name.len > 0 && size > 0 && csum > 0;
}
