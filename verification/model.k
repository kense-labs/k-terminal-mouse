import std;
import terminal_mouse from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for c_i in 0..4 {
        for col_i in 0..4 {
            for row_i in 0..3 {
                let code = if c_i == 0 { 0 } else if c_i == 1 { 2 } else if c_i == 2 { 64 } else { 99 };
                let col = if col_i == 0 { 0 } else if col_i == 1 { 1 } else if col_i == 2 { 40 } else { 85 };
                let row = if row_i == 0 { 0 } else if row_i == 1 { 12 } else { 30 };
                let exp = (code == 0 || code == 2 || code == 64) && col >= 1 && col <= 80 && row >= 1 && row <= 24;
                let r = terminal_mouse::read_pointer(code, col, row, 80, 24, true);
                let post = if exp {
                    r.rc == 0 && r.cell_x == col - 1 && r.cell_y == row - 1 && r.button > 0
                } else {
                    r.rc > 0 && r.button == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
