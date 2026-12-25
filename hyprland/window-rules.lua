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
	"eden",
	"brave-browser",
}

for _, app in ipairs(full_opacity) do
	hl.window_rule({
		match = { class = app },
		opacity = "1.0 override 1.0 override 1.0 override",
	})
end