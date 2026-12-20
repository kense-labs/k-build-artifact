import std;
import build_artifact from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for same in 0..2 {
        for sa in 0..2 {
            for sb in 0..2 {
                for ca in 0..2 {
                    for cb in 0..2 {
                        let nb = if same == 1 { "a.bin" } else { "b.bin" };
                        let exp = sa > 0 && sb > 0 && ca > 0 && cb > 0 && same == 0;
                        let r = build_artifact::list_artifacts("a.bin", sa * 10, ca * 3, nb, sb * 20, cb * 5);
                        let post = if exp { r.rc == 0 && r.count == 2 && r.total_bytes == 30 } else { r.rc > 0 && r.count == 0 };
                        law(idx, exp, r.ok, post);
                        idx += 1;
                    }
                }
            }
        }
    }
}
