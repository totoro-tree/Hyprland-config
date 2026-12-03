-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/

local vars = {
	terminal = "kitty",
	fileManager = "dolphin",
	menu = "~/.config/rofi/launchers/type-2/launcher.sh",
	browser = "firefox",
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

local function hyprcapture(mode, ...)
	local hc = hl.plugin and hl.plugin.hyprcapture
	if not hc then
		hl.exec_cmd("notify-send 'HyprCapture' 'Plugin is not loaded yet'")
		return
	end
	if mode then
		hc.open(mode, ...)
	else
		hc.open()
	end
end

hl.bind("Print", function()
	hyprcapture()
end)

hl.bind("SHIFT + Print", function()
	hyprcapture("fullscreen")
end)

hl.bind("CTRL + Print", function()
	hyprcapture("window")
end)

hl.bind("ALT + Print", function()
	hyprcapture("record")
end)

-- HyprMod managed settings
require("hyprland-gui")
