import std;
import visual_heat from "..";

fn main() {
    let r = visual_heat::color_cell(75, false, 0, 100, 5);
    assert(r.ok && !r.is_missing && r.bin == 3);

    let miss = visual_heat::color_cell(0, true, 0, 100, 5);
    assert(miss.ok && miss.is_missing && miss.bin == -1);

    let bad = visual_heat::color_cell(10, false, 50, 10, 5);
    assert(!bad.ok && bad.rc == 1);
    assert(visual_heat::heat_diagnostic(bad.rc) == "invalid_heatmap_scale");
    assert(visual_heat::heat_diagnostic(0) == "ok");
    assert(visual_heat::heat_diagnostic(1) == "invalid_heatmap_scale");
    assert(visual_heat::heat_diagnostic(99) == "unknown_error");
    let cov_eq = visual_heat::color_cell(50, false, 50, 50, 5);
    assert(cov_eq.ok && cov_eq.bin == 2 && !cov_eq.is_missing);
    print("E2E OK");
}
