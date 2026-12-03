hl.config({
	general = {
		gaps_in = 2.5,
		gaps_out = 5,
		border_size = 2,
		col = {
			active_border = "rgb(ef9f76)",
			inactive_border = "rgba(595959aa)",
		},
		resize_on_border = true,
		allow_tearing = true,
		layout = "dwindle",
	},
	decoration = {
		rounding = 10,
		rounding_power = 2,
		active_opacity = 0.9,
		inactive_opacity = 0.9,
		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = "rgb(232634)",
		},
		blur = {
			enabled = true,
			size = 2,
			passes = 2,
			vibrancy = 0.2,
			variant = "drops", -- options are : kawase acrylic aurora drops fluid_jar frost haze heat_shimmer prism  ripple water
		},
		wobble = {
      		enabled = true,
			stiffness = 180,
    	    damping = 22,
     	    mass = 3.0,
      	    mesh = 16,
    	},
	},
	-- https://wiki.hypr.land/Configuring/Variables/#animations
	animations = {
		enabled = true,
	},
	master = {
		new_status = "master",
	},
	misc = {
		force_default_wallpaper = 2, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = false, -- If true disables the random hyprland logo / anime girl background. :(
	},
})
