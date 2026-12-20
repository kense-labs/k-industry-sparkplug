import std;
import industry_sparkplug from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let seqs:  const i64[2]  = [0, 256];
    let dts:   const i64[2]  = [1, 9];
    let nulls: const bool[2] = [false, true];
    let tss:   const i64[2]  = [0, 1000];
    for si in 0..2 {
        for di in 0..2 {
            for ni in 0..2 {
                for ti in 0..2 {
                    let exp = seqs[si] <= 255 && tss[ti] > 0 && dts[di] <= 4 && !nulls[ni];
                    let r = industry_sparkplug::decode_metric(seqs[si], tss[ti], dts[di], nulls[ni], 55);
                    let post = if exp { r.rc == 0 && r.value == 55 } else { r.rc > 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
