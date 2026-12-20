import std;
import visual_heat from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for b_i in 0..2 {
        for rng_i in 0..3 {
            for mis in 0..2 {
                for v_i in 0..3 {
                    let bins = b_i * 5;
                    let mn = if rng_i == 0 { 20 } else if rng_i == 1 { 10 } else { 0 };
                    let mx = if rng_i == 0 { 10 } else if rng_i == 1 { 10 } else { 100 };
                    let v = if v_i == 0 { -10 } else if v_i == 1 { 50 } else { 120 };
                    let exp = bins > 0 && mx >= mn;
                    let r = visual_heat::color_cell(v, mis == 1, mn, mx, bins);
                    let post = if exp {
                        if mis == 1 { r.is_missing && r.bin == -1 }
                        else { !r.is_missing && r.bin >= 0 && r.bin < bins }
                    } else {
                        r.rc == 1 && r.bin == -1
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
