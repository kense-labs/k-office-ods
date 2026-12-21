namespace office_ods;

import std;
import .internal.office_ods_core;

struct SheetInfo {
    ok:          bool = false,
    rc:          i64  = 0,
    total_cells: i64  = 0,
    empty_cells: i64  = 0,
}

inline fn ods_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_ods_sheet_bounds"; }
    if rc == 2 { return "unsupported_ods_macro_sheet"; }
    return "unknown_error";
}

inline fn read_sheet(rows: i64, cols: i64, non_empty: i64, has_macro: bool) -> SheetInfo {
    if has_macro {
        return SheetInfo { ok: false, rc: 2, .. };
    }
    if rows <= 0 || cols <= 0 || non_empty < 0 {
        return SheetInfo { ok: false, rc: 1, .. };
    }
    let total_cells = office_ods_core::total_area(rows, cols);
    if non_empty > total_cells {
        return SheetInfo { ok: false, rc: 1, .. };
    }
    return SheetInfo { ok: true, rc: 0, total_cells: total_cells, empty_cells: total_cells - non_empty };
}
