namespace terminal_mouse_core;

inline fn button_kind(code: i64) -> i64 {
    if code == 0 { return 1; } // left
    if code == 1 { return 2; } // middle
    if code == 2 { return 3; } // right
    if code == 64 { return 4; } // wheel_up
    if code == 65 { return 5; } // wheel_down
    return 0;
}
