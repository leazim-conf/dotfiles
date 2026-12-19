
hl.on("hyprland.start", function ()
  hl.exec_cmd("waybar -c ~/.config/waybar/configs/bars/neofu.jsonc -s ~/.config/waybar/configs/themes/catppuccin.css")
  hl.exec_cmd("hyprpaper")
 end)
