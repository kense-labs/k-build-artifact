namespace build_artifact;

import std;
import .internal.build_artifact_core;

struct ArtifactManifest {
    ok:          bool = false,
    rc:          i64  = 0,
    count:       i64  = 0,
    total_bytes: i64  = 0,
}

inline fn artifact_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_artifact_entry"; }
    if rc == 2 { return "duplicate_artifact_name"; }
    return "unknown_error";
}

inline fn list_artifacts(name_a: const u8[:], size_a: i64, sum_a: i64, name_b: const u8[:], size_b: i64, sum_b: i64) -> ArtifactManifest {
    if !build_artifact_core::valid_item(name_a, size_a, sum_a) || !build_artifact_core::valid_item(name_b, size_b, sum_b) {
        return ArtifactManifest { ok: false, rc: 1, .. };
    }
    if name_a == name_b {
        return ArtifactManifest { ok: false, rc: 2, .. };
    }
    return ArtifactManifest { ok: true, rc: 0, count: 2, total_bytes: size_a + size_b };
}
