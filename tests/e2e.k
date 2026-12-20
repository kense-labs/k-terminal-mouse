import std;
import terminal_mouse from "..";

fn main() {
    let r = terminal_mouse::read_pointer(0, 10, 5, 80, 24, true);
    assert(r.ok && r.button == 1 && r.cell_x == 9 && r.cell_y == 4 && r.pressed);

    let oob = terminal_mouse::read_pointer(0, 81, 5, 80, 24, true);
    assert(!oob.ok && oob.rc == 2);
    assert(terminal_mouse::mouse_diagnostic(oob.rc) == "pointer_out_of_terminal");

    let wh = terminal_mouse::read_pointer(64, 1, 1, 80, 24, true);
    assert(wh.ok && wh.button == 4 && wh.cell_x == 0 && wh.cell_y == 0);
    assert(terminal_mouse::mouse_diagnostic(0) == "ok");
    assert(terminal_mouse::mouse_diagnostic(1) == "invalid_mouse_button");
    assert(terminal_mouse::mouse_diagnostic(2) == "pointer_out_of_terminal");
    assert(terminal_mouse::mouse_diagnostic(99) == "unknown_error");
    let cov_r_1 = terminal_mouse::read_pointer(0, 10, 5, 0, 24, true);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_wd = terminal_mouse::read_pointer(65, 1, 1, 80, 24, true);
    assert(cov_wd.ok && cov_wd.button == 5);
    let cov_unk = terminal_mouse::read_pointer(99, 1, 1, 80, 24, true);
    assert(!cov_unk.ok && cov_unk.rc == 1);
    print("E2E OK");
}
