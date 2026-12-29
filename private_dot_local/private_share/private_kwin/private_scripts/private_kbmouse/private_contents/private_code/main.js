function send(index) {
    var cursor = workspace.cursorPos;
    // screens: comma-separated "x,y,w,h" rects
    var rects = [];
    for (var i = 0; i < workspace.screens.length; i++) {
        var g = workspace.screens[i].geometry;
        rects.push(g.x + "," + g.y + "," + g.width + "," + g.height);
    }
    callDBus("org.kbmouse", "/kbmouse", "org.kbmouse", "Click",
             index, cursor.x, cursor.y, rects.join(";"));
}

for (var n = 1; n <= 9; n++) {
    (function (n) {
        registerShortcut("kbmouse" + n, "KB Mouse: right-click taskbar icon " + n,
                         "Meta+Alt+" + n, function () { send(n); });
    })(n);
}
