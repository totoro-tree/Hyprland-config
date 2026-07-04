hl.window_rule({
	match = { class = "firefox" },
	no_blur = true,
	opacity = "1.0 override 1.0 override 1.0 override",
})

hl.window_rule({
	match = { class = "kitty" },
	opacity = "1.0 override 1.0 override 1.0 override",
})

hl.window_rule({
	match = { class = "kitty", title = ".*nvim.*" },
	opacity = "1.0 override 1.0 override 1.0 override",
})

hl.window_rule({
	match = { class = "Spotify" },
	opacity = "0.75 override 0.75 override 0.9 override",
})

hl.window_rule({
	match = { class = "vesktop" },
	opacity = "0.9 override 0.8 override 1.0 override",
})

-- Full opacity: media, games, creative tools
local full_opacity = {
	"blender",
	"com.github.hluk.copyq",
	"com.interversehq.qView",
	"com.mitchellh.ghostty",
	"dolphin-emu",
	"Godot",
	"info.cemu.Cemu",
	"love",
	"mpv",
	"org.gnome.Showtime",
	"resolve",
	"Ryujinx",
	"org.quickshell",
}

for _, app in ipairs(full_opacity) do
	hl.window_rule({
		match = { class = app },
		opacity = "1.0 override 1.0 override 1.0 override",
	})
end

-- Floating windows
hl.window_rule({
	match = { class = "com.github.hluk.copyq" },
	float = true,
	size = "622 652",
})

hl.window_rule({
	match = { class = "com.interversehq.qView" },
	float = true,
})

hl.window_rule({
	match = { class = "com.saivert.pwvucontrol" },
	float = true,
	size = "622 652",
})

hl.window_rule({
	match = { class = "org.nmrs.ui" },
	float = true,
	size = "622 652",
})

hl.window_rule({
	match = { class = "blueman-manager" },
	float = true,
	size = "622 652",
})

hl.window_rule({
	match = { title = ".*rename.*" },
	float = true,
})

hl.window_rule({
	match = { class = "clipse" },
	float = true,
	size = "622 652",
})
