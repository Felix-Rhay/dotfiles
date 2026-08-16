-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper -c ~/.config/hyprpaper/hyprpaper.conf")
    hl.exec_cmd("kitty -e sh -c 'fastfetch; exec bash'")
end)
