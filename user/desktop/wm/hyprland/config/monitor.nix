{ ... }:
{
  # Hyprland ≥ 0.55 : configuration en Lua, voir ./monitor.lua
  config.wayland.windowManager.hyprland.extraConfig = builtins.readFile ./monitor.lua;
}
