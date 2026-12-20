import std;
import office_ods from "..";

fn main() {
    let r = office_ods::read_sheet(10, 5, 12, false);
    assert(r.ok && r.total_cells == 50 && r.empty_cells == 38);

    let mac = office_ods::read_sheet(10, 5, 12, true);
    assert(!mac.ok && mac.rc == 2);
    assert(office_ods::ods_diagnostic(mac.rc) == "unsupported_ods_macro_sheet");

    let bad = office_ods::read_sheet(2, 2, 10, false);
    assert(!bad.ok && bad.rc == 1);
    assert(office_ods::ods_diagnostic(0) == "ok");
    assert(office_ods::ods_diagnostic(1) == "invalid_ods_sheet_bounds");
    assert(office_ods::ods_diagnostic(2) == "unsupported_ods_macro_sheet");
    assert(office_ods::ods_diagnostic(99) == "unknown_error");
    let cov_r_1 = office_ods::read_sheet(0, 5, 12, false);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
