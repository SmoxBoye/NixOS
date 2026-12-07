hl.on("hyprland.start", function()
  hl.exec_cmd("ashell")
  hl.exec_cmd("kitty", { workspace = "1 silent" })
  hl.exec_cmd("xrandr --output HDMI-A-1 --primary")
  -- swaync, deltatune, udiskie, hyprpaper and hyprsunset are all started by
  -- their home-manager systemd units; launching them here spawns a second
  -- instance that fights the service (swaync even hit start-limit-hit).
  -- hl.exec_cmd("hyprlock")
end)

return true
