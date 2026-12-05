-- CachyOS Hyprland Configuration

require("config.animations")
require("config.autostart")
-- require("config.colors")
-- require("config.decorations")
require("config.variables")
require("config.environment")
require("config.inputs")
require("config.binds.system")
require("config.binds.dms")
require("config.misc")
require("config.monitors")
require("config.rules.window.windowrules")
require("config.rules.window.floating")
require("config.rules.workspaces")

require("dms.colors")
require("dms.layout")
require("dms.windowrules")

-- Added by Hyprland Settings (Noctalia plugin): loads the file its panel writes.
-- Move it up if a later block here must win over the panel.
-- require("hyprland-settings")

-- require("config.gentle-dot")

-- For Noctalia Color templates
-- require("noctalia").apply_theme()
