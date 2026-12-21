namespace visual_heat;

import std;
import .internal.visual_heat_core;

struct HeatCell {
    ok:         bool = false,
    rc:         i64  = 0,
    bin:        i64  = -1,
    is_missing: bool = false,
}

inline fn heat_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_heatmap_scale"; }
    return "unknown_error";
}

inline fn color_cell(val: i64, missing: bool, min_v: i64, max_v: i64, bins: i64) -> HeatCell {
    if bins <= 0 || max_v < min_v {
        return HeatCell { ok: false, rc: 1, .. };
    }
    if missing {
        return HeatCell { ok: true, rc: 0, bin: -1, is_missing: true };
    }
    if min_v == max_v {
        return HeatCell { ok: true, rc: 0, bin: bins / 2, is_missing: false };
    }
    let c = visual_heat_core::clamp_i64(val, min_v, max_v);
    let raw = ((c - min_v) * (bins - 1)) / (max_v - min_v);
    return HeatCell { ok: true, rc: 0, bin: raw, is_missing: false };
}
