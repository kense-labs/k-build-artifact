import std;
import build_artifact from "..";

fn main() {
    let ok = build_artifact::list_artifacts("app.tar", 500, 11, "app.sha256", 64, 22);
    assert(ok.ok && ok.count == 2 && ok.total_bytes == 564);

    let dup = build_artifact::list_artifacts("app.tar", 500, 11, "app.tar", 500, 11);
    assert(!dup.ok && dup.rc == 2);
    assert(build_artifact::artifact_diagnostic(dup.rc) == "duplicate_artifact_name");
    assert(build_artifact::artifact_diagnostic(99) == "unknown_error");
    let e1 = build_artifact::list_artifacts("", 500, 11, "b", 64, 22);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
