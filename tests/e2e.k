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
    print("E2E OK");
}
