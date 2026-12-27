---------------------
---- KEYBINDINGS ----
---------------------

-- ~/.config/hypr/lua/binds.lua

local mainMod = "SUPER" -- Define la tecla "Windows" como modificador principal
local secondMod = "ALT"

-- 1. Aplicaciones y comandos del sistema (Enueltos en lambdas de Lua)
hl.bind(mainMod .. "+K", function()
	hl.dispatch(hl.dsp.exec_cmd("uwsm app -- kitty"))
end)

local closeWindowBind = hl.bind(mainMod .. "+Q", function()
	hl.dispatch(hl.dsp.window.close())
end)
-- closeWindowBind:set_enabled(false)

hl.bind(mainMod .. "+M", function()
	hl.dispatch(hl.dsp.exec_cmd(" command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()' "))
end)

hl.bind(mainMod .. "+V", function()
	hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
end)

hl.bind(mainMod .. "+L", function()
	hl.dispatch(hl.dsp.exec_cmd("pkill hyprlock || uwsm app -- hyprlock"))
end)

hl.bind("Print", function()
	hl.dispatch(hl.dsp.exec_cmd("uwsm app -- hyprshot -m output"))
end)

hl.bind("SHIFT" .. "+Print", function()
	hl.dispatch(hl.dsp.exec_cmd("uwsm app -- hyprshot -m region"))
end)

hl.bind(mainMod .. "+R", function()
	hl.dispatch(hl.dsp.exec_cmd("pkill rofi || uwsm app -- rofi -show drun"))
end)

hl.bind(secondMod .. "+R", function()
	hl.dispatch(hl.dsp.exec_cmd("pkill rofi ||  uwsm app -- rofi -show run"))
end)

hl.bind(mainMod .. "+F", function()
	hl.dispatch(hl.dsp.exec_cmd("uwsm app -- firefox"))
end)

hl.bind(mainMod .. "+T", function()
	hl.dispatch(hl.dsp.exec_cmd("uwsm app -- thunderbird -mail"))
end)

hl.bind(mainMod .. "+S", function()
	hl.dispatch(hl.dsp.exec_cmd("uwsm app -- kitty spf"))
end)

hl.bind(mainMod .. "+W", function()
	hl.dispatch(hl.dsp.exec_cmd("pkill rofi || $HOME/.config/sh/wallpapers/wallpaper-switcher.sh"))
end)

-- 2. Movimiento de foco de ventanas
hl.bind(mainMod .. " + left",  function() hl.dispatch(hl.dsp.focus({ direction = "left" })) end)
hl.bind(mainMod .. " + right", function() hl.dispatch(hl.dsp.focus({ direction = "right" })) end)
hl.bind(mainMod .. " + up",    function() hl.dispatch(hl.dsp.focus({ direction = "up" })) end)
hl.bind(mainMod .. " + down",  function() hl.dispatch(hl.dsp.focus({ direction = "down" })) end)

-- 3. Movimiento físico de ventanas secundario
hl.bind(secondMod .. " + left",  function() hl.dispatch(hl.dsp.window.move({ direction = "left" })) end)
hl.bind(secondMod .. " + right", function() hl.dispatch(hl.dsp.window.move({ direction = "right" })) end)
hl.bind(secondMod .. " + up",    function() hl.dispatch(hl.dsp.window.move({ direction = "up" })) end)
hl.bind(secondMod .. " + down",  function() hl.dispatch(hl.dsp.window.move({ direction = "down" })) end)

-- 4. Bucle para Workspaces [0-9] dinámico con funciones Lua
for _, range in ipairs({{1, 4}, {6, 10}}) do
	for i = range[1], range[2] do
	local key = i % 10 -- Workspace 10 maps to key 0

	hl.bind(mainMod .. " + " .. key, function()
		hl.dispatch(hl.dsp.focus({ workspace = i }))
		hl.dispatch(hl.dsp.exec_cmd("cd $HOME/.config/sh/wallpapers/ && ./previous_wallpaper.sh"))
	end)

	hl.bind(secondMod .. " + " .. key, function()
		hl.dispatch(hl.dsp.window.move({ workspace = i }))
		hl.dispatch(hl.dsp.exec_cmd("cd $HOME/.config/sh/wallpapers/ && ./previous_wallpaper.sh"))
	end)

	end
end

hl.bind(mainMod .. "+5", function()
	hl.dispatch(hl.dsp.focus({  workspace = 5 }))
	hl.dispatch(hl.dsp.exec_cmd("cd $HOME/.config/sh/wallpapers/ && ./work5.sh"))
end)

hl.bind(secondMod .. "+5", function()
	hl.dispatch(hl.dsp.window.move({ workspace = 5 }))
	hl.dispatch(hl.dsp.exec_cmd("cd $HOME/.config/sh/wallpapers/ && ./work5.sh"))
end)

hl.bind(mainMod .. "+TAB", function()
    hl.dispatch(hl.dsp.exec_cmd("hyprctl dispatch cyclenext floating"))
end)

hl.bind(mainMod .. "+SHIFT+TAB", function()
    hl.dispatch(hl.dsp.exec_cmd("hyprctl dispatch cyclenext prev floating"))
end)

-- 6. Navegación con la rueda del ratón
hl.bind(mainMod .. " + mouse_down", function() hl.dispatch(hl.dsp.focus({ workspace = "e+1" })) end)
hl.bind(mainMod .. " + mouse_up",   function() hl.dispatch(hl.dsp.focus({ workspace = "e-1" })) end)

-- 7. Arrastrar y redimensionar con el ratón (Mantienen sus banderas de configuración)
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- 8. Teclas multimedia y controles de hardware
hl.bind("F10", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 1%+"), { locked = true, repeating = true })
hl.bind("F9",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"),      { locked = true, repeating = true })
hl.bind("F12", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })

