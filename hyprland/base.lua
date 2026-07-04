return function(vars)
	--###############
	--## MONITORS ###
	--###############

	-- https://wiki.hypr.land/Configuring/Basics/Monitors/
	-- Main Monitor (DP-2)

	hl.monitor({
		output = "DP-2",
		mode = "1920x1200@60",
		position = "0x0",
		scale = "1",
	})

	-- Second Monitor (DVI-D-2)
	hl.monitor({
		output = "DVI-D-2",
		mode = "1920x1080@60",
		position = "1920x120",
		scale = "1",
	})

	--############
	--## INPUT ###
	--############

	-- https://wiki.hypr.land/Configuring/Basics/Variables/#input

	hl.gesture({
		fingers = 3,
		direction = "horizontal",
		action = "workspace",
	})

	hl.device({
		name = "logitech-gaming-mouse-g402",
		sensitivity = 0,
	})

	hl.config({
		input = {
			kb_layout = "de",
			kb_variant = "",
			kb_model = "",
			kb_options = "",
			kb_rules = "",
			follow_mouse = 1,
			sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
			touchpad = {
				natural_scroll = false,
			},
		},
	})

	--################
	--## AUTOSTART ###
	--################

	-- Autostart necessary processes (like notifications daemons, status bars, etc.)
	-- Or execute your favorite apps at launch like this:

	hl.on("hyprland.start", function()
		hl.exec_cmd("waybar")
		hl.exec_cmd("systemctl --user start hyprpolkitagent")
		hl.exec_cmd("awww-daemon")
		hl.exec_cmd("hypridle")
		hl.exec_cmd("steam")
		hl.exec_cmd("swaync")
		hl.exec_cmd("clipse --listen")
		hl.exec_cmd('gsettings set org.gnome.desktop.interface gtk-theme "catppuccin-macchiato-peach-standard+default"')
		hl.exec_cmd('gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"')
		hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	end)

	--##########
	--## ENVs ##
	--##########

	hl.env("XCURSOR_SIZE", "24")
	hl.env("HYPRCURSOR_SIZE", "24")
	hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
	hl.env("HYPRSHOT_DIR", "/home/emilio/Pictures/Screenshots/Hyprmod")

	--Toolkit Backends
	hl.env("GDK_BACKEND", "wayland,x11,*")
	hl.env("QT_QPA_PLATFORM", "wayland;xcb")
	hl.env("SDL_VIDEODRIVER", "wayland")
	hl.env("CLUTTER_BACKEND", "wayland")

	--XDG Specs
	hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
	hl.env("XDG_SESSION_TYPE", "wayland")
	hl.env("XDG_SESSION_DESKTOP", "Hyprland")

	--Qt
	hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
	hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
	hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

	hl.env("SDL_VIDEODRIVER", "wayland,x11")
end
