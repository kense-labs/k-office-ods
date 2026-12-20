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
    print("E2E OK");
}
