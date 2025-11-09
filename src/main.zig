const std = @import("std");
const x11 = @cImport({
    @cInclude("X11/Xlib.h");
});

pub fn main() !void {
    const dpy = x11.XOpenDisplay(null);
    if (dpy == null) {
        std.debug.print("Cannot Open Display\n", .{});
        return;
    }

    const screen = x11.DefaultScreen(dpy);
    const root = x11.RootWindow(dpy, screen);

    const color: c_ulong = 0xEBDBB2;

    _ = x11.XSetWindowBackground(dpy, root, color);

    _ = x11.XClearWindow(dpy, root);
    _ = x11.XFlush(dpy);

    _ = x11.XCloseDisplay(dpy);
}
