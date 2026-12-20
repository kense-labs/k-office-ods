import std;
import office_ods from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for r_i in 0..3 {
        for ne_i in 0..4 {
            for mac in 0..2 {
                let rows = r_i * 3;
                let ne = if ne_i == 0 { -1 } else if ne_i == 1 { 0 } else if ne_i == 2 { 5 } else { 20 };
                let tot = rows * 3;
                let exp = mac == 0 && rows > 0 && ne >= 0 && ne <= tot;
                let res = office_ods::read_sheet(rows, 3, ne, mac == 1);
                let post = if exp {
                    res.rc == 0 && res.total_cells == tot && res.empty_cells == tot - ne
                } else {
                    res.rc > 0 && res.total_cells == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
