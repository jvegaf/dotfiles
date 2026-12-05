-- DMS Window Rules — managed by Dux Modular Shell
-- Do not edit manually; changes may be overwritten

-- DMS-RULE: id=dms-floating-windows, name=DMS Floating Windows
hl.window_rule({ match = { class = "^(dev\\.duxlabs\\.shell|com\\.danklinux\\.dms)$" }, float = true })

-- DMS-RULE: id=wr_1796343465677686873, name=^(firefox)$
hl.window_rule({ match = { class = "^(firefox)$", title = "^(Picture-in-Picture)$" }, float = true, pin = true, move = { 1552, 70 } })

-- DMS-RULE: id=wr_1796371248227453700, name=com.mitchellh.ghostty
hl.window_rule({ match = { class = "^com.mitchellh.ghostty$" }, no_blur = true, opacity = 0.9 })

-- DMS-RULE: id=wr_1796388125733128679, name=org.keepassxc.KeePassXC
hl.window_rule({ match = { class = "^org.keepassxc.KeePassXC$" }, float = true })

-- DMS-RULE: id=wr_1796398262269205378, name=kitty
hl.window_rule({ match = { class = "^kitty$" }, no_blur = true })

-- DMS-RULE: id=wr_1796398608987902032, name=org.freecad.FreeCAD
hl.window_rule({ match = { class = "^org.freecad.FreeCAD$", title = "^Addon Manager*$" }, float = true })

-- DMS-RULE: id=dms-window-opaque, name=DMS Window Opaque
hl.window_rule({ match = { class = "^(dev\\.duxlabs\\.shell|com\\.danklinux\\.dms)$" }, opaque = true })
