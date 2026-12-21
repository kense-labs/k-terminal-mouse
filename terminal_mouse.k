namespace terminal_mouse;

import std;
import .internal.terminal_mouse_core;

struct MouseEvent {
    ok:      bool = false,
    rc:      i64  = 0,
    button:  i64  = 0,
    cell_x:  i64  = 0,
    cell_y:  i64  = 0,
    pressed: bool = false,
}

inline fn mouse_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_mouse_button"; }
    if rc == 2 { return "pointer_out_of_terminal"; }
    return "unknown_error";
}

inline fn read_pointer(code: i64, col: i64, row: i64, max_cols: i64, max_rows: i64, pressed: bool) -> MouseEvent {
    let btn = terminal_mouse_core::button_kind(code);
    if btn == 0 || max_cols <= 0 || max_rows <= 0 {
        return MouseEvent { ok: false, rc: 1, .. };
    }
    if col < 1 || col > max_cols || row < 1 || row > max_rows {
        return MouseEvent { ok: false, rc: 2, .. };
    }
    return MouseEvent { ok: true, rc: 0, button: btn, cell_x: col - 1, cell_y: row - 1, pressed: pressed };
}
