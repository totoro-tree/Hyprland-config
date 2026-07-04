-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/

local vars = {
	terminal = "kitty",
	fileManager = "thunar",
	menu = "~/.config/rofi/launchers/type-2/launcher.sh",
	browser = "firefox -p default",
}

require("hyprland.base")(vars)
require("hyprland.window-rules")
require("hyprland.animations")
require("hyprland.look")
require("hyprland.keybinds")(vars)

-- Vesktop fix
hl.on("hyprland.start", function()
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)

hl.config({
	general = {
		snap = {
			enabled = true,
		},
	},
})

-- HyprMod managed settings
require("hyprland-gui")
