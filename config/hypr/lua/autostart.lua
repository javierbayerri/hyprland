-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:

 hl.on("hyprland.start", function () 
--  hl.exec_cmd(terminal)
--  hl.exec_cmd("nm-applet")
	hl.exec_cmd("sleep 0.9 && $HOME/.config/sh/wallpapers/restore_wallpaper.sh")
	hl.exec_cmd("uwsm app -- hyprpaper")
	hl.exec_cmd("uwsm app -- waybar")
	hl.exec_cmd("uwsm app -- udiskie")
	hl.exec_cmd("uwsm app -- hyprsunset")
	hl.exec_cmd("uwsm app -- hypridle")
	hl.exec_cmd("uwsm app -- $HOME/.config/sh/system/clipboard-notify.sh")
 end)

