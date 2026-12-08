-- Window rules wiki https://wiki.hypr.land/Configuring/Basics/Window-Rules/

-- Generic floating position
hl.window_rule({ match = { float = true }, center = true, persistent_size = true })

-- Picture-in-Picture
hl.window_rule({
	match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" },
	float = true,
	keep_aspect_ratio = true,
	size = { "max(monitor_w, monitor_h)*0.15", "min(monitor_w, monitor_h)*0.15" },
	move = { "monitor_w-(monitor_w*0.15)", "50" },
	pin = true,
})

hl.window_rule({ match = { class = "org\\.gnome\\.Decibels" }, float = true, center = true })
hl.window_rule({ match = { class = "vlc" }, float = true, center = true })

-- Apps
hl.window_rule({ match = { class = "^(.*[Ll]auncher.*)$" }, float = true })
hl.window_rule({
	match = { class = "^(.*[Cc]alc.*)$" },
	float = true,
	size = { "max(monitor_w, monitor_h)*0.17", "min(monitor_w, monitor_h)*0.43" },
})
hl.window_rule({ match = { class = "^(org\\.kde\\.keditfiletype)$" }, float = true })
hl.window_rule({
	match = { class = "^(org\\.kde\\.ark)$" },
	size = { "max(monitor_w, monitor_h)*0.40", "min(monitor_w, monitor_h)*0.40" },
})
hl.window_rule({
	match = { class = "^(com\\.onepassword\\.OnePassword)$" },
	float = true,
	center = true,
	size = { "monitor_w*0.70", "monitor_h*0.70" },
})
hl.window_rule({
	match = { class = "^(org\\.gnome\\.Nautilus|org\\.kde\\.dolphin|dev\\.noctalia\\.luciole)$" },
	float = true,
	center = true,
	opacity = "1.0 override",
	size = { "monitor_w*0.50", "monitor_h*0.50" },
})
hl.window_rule({
	match = { class = "^(org\\.gnome\\.NautilusPreview)$" },
	float = true,
	center = true,
	size = { "monitor_w*0.70", "monitor_h*0.70" },
})
hl.window_rule({
	match = {
		class = "^(org\\.kde\\.dolphin)$",
		title = "negative:^(Moving.*|Create New.*|Extract.*|Compress.*|Copying.*|Progress.*|Configure.*|Properties.*|Choose\\sApplication.*)$",
	},
	float = true,
	size = { "max(monitor_w, monitor_h)*0.50", "min(monitor_w, monitor_h)*0.55" },
	move = {
		"max(20, min(cursor_x - (window_w*0.50), monitor_w - window_w + 20))", -- X axis clamping
		"max(20, min(cursor_y - 50, monitor_h - window_h + 20))", -- Y axis clamping
	},
})

-- Float Utility Windows
local floatApps = {
	{ class = "^(kvantummanager|qt[56]ct|nwg-look)$" },
	{ class = "^(org.pulseaudio.pavucontrol|blueman-manager|nm-applet|nm-connection-editor)$" },
	{ title = "^(Winetricks.*|Protontricks.*)$" },
	{ title = "^(Addon Manager version*)$" },
	{ class = "^(org.keepassxc.KeePassXC)$" },
}
for _, m in ipairs(floatApps) do
	hl.window_rule({ match = m, float = true })
end

-- Float Common Modals
local modalMatches = {
	{
		title = "^(Open|Authentication Required|Add Folder to Workspace|Choose Files|Save As|Confirm to replace files|File Operation Progress)$",
	},
	{ initial_title = "^(Open File)$" },
	{ class = "^([Xx]dg-desktop-portal-gtk)$" },
	{ title = "^(File Upload|Choose wallpaper|Library)(.*)$" },
	{ class = "^(.*dialog.*)$" },
	{ title = "^(.*dialog.*)$" },
	{ class = "^(hyprland-share-picker)$" },
}
for _, m in ipairs(modalMatches) do
	hl.window_rule({ match = m, float = true })
end

hl.window_rule({
	name = "flatcam-float",
	match = {
		class = "flatcam-plus",
		float = true,
	},
	center = true,
	size = { "monitor_w*0.30", "monitor_h*0.30" },
})
