--stylua: ignore
local mainMod = "SUPER"
local duxCall = "dms ipc call "

------------------
---- LAUNCHER ----
------------------

hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd(duxCall .. "settings focusOrToggle"))
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(duxCall .. "proccesslist focusOrToggle"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(duxCall .. "spotlight toggle"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(duxCall .. "wallpaperCarousel toggle"))
hl.bind(mainMod .. " + ALT + L", hl.dsp.exec_cmd(duxCall .. "session lock"))
hl.bind(mainMod .. " +  V", hl.dsp.exec_cmd(duxCall .. "clipboard toggle"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(duxCall .. "notifications toggle"))
-- hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd(duxCall .. "window-switcher"))
-- hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(noctCall .. "hyprshot -m window"))

---------------------------
---- HARDWARE CONTROLS ----
---------------------------

-- Audio
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(duxCall .. "audio increment 3"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(duxCall .. "audio decrement 3"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(duxCall .. "audio mute"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(duxCall .. "mic mute"), { locked = true })

-- Media
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(duxCall .. "media toggle"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(duxCall .. "media toggle"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(duxCall .. "media next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(duxCall .. "media previous"), { locked = true })

-- Brightness
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd(duxCall .. "brightness increment 3"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd(duxCall .. "brightness decrement 3"),
	{ locked = true, repeating = true }
)
