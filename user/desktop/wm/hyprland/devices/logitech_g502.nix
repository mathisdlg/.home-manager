{ ... }:
{
  # Hyprland ≥ 0.55 : configuration en Lua, voir ./logitech_g502.lua
  config.wayland.windowManager.hyprland.extraConfig = builtins.readFile ./logitech_g502.lua;
}
