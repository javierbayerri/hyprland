--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
-- Ignore maximize requests from all apps. You'll probably like this.
	name  = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

-- suppressMaximizeRule:set_enabled(false)
hl.window_rule({
-- Fix some dragging issues with XWayland
	name  = "fix-xwayland-drags",
	match = {
		class      = "^$",
		title      = "^$",
		xwayland   = true,
		float      = true,
		fullscreen = false,
		pin        = false,
	},
	no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
	name  = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move  = "20 monitor_h-120",
	float = true,
})

-- workspace rules
for i = 1, 5 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = "DP-1",
		persistent = true,
	})
end

for i = 6, 10 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = "DP-2",
		persistent = true,
	})
end

hl.window_rule({
	name = "rofi-transparency",
	match = {
		class = "^(Rofi)$",
	},
	opacity = 0.9,
})

hl.layer_rule({
	name = "rofi-blur",
	match = {
		namespace = "rofi",
	},
	blur = true,
	ignore_alpha = 0.15,
})

hl.window_rule({
	match = { workspace = "5" },
	float = true,
	center = true,
	size = { 2500, 1700 },
})

hl.window_rule({
	name = "hyprpwcenter-float",
	match = {
		class = "^(hyprpwcenter)$",
		workspace = "5",
	},
	float = true,
	center = true,
	size = { 1500, 1000 },
})

hl.window_rule({
	name = "system-config-printer",
	match = {
		class = "^(system-config-printer)$",
		workspace = "5",
	    },
	float = true,
	center = true,
	size = { 1500, 1000 },
})

hl.window_rule({
	name = "nwg-look",
	match = {
		class = "^(nwg-look)$",
		workspace = "5",
	},
	float = true,
	center = true,
	size = { 1500, 1000 },
})

hl.window_rule({
	name = "mpv",
	match = {
		class = "^(mpv)$",
		workspace = "5",
	},
	float = true,
	center = true,
	size = { 1500, 1000 },
})

hl.window_rule({
	name = "imv",
	match = {
		class = "^(imv)$",
		workspace = "5",
	},
	float = true,
	center = true,
	size = { 1500, 1000 },
})

hl.window_rule({
	name = "clipboard",
	match = {
		class = "^(clipboard)$",
	},
	float = true,
	size = { 500, 545 },
	move = {
		"monitor_w-window_w-10",
		"50"
	},

})

hl.window_rule({
	name = "hyprpicker-float",
	match = {
		class = "^(hyprpicker)$",
	},
	float = true,
	size = { 500, 545 },
	move = {
		"monitor_w-window_w-10",
		"50"
	},
})

hl.window_rule({
	name = "update",
	match = {
		class = "^(update)$",
		},
	float = true,
	center = true,
	size = { 1500, 1000 },
})

hl.window_rule({
	name = "fastfetch",
	match = {
		class = "^(fastfetch)$",
		},
	float = true,
	center = true,
	size = { 1500, 1000 },
})
