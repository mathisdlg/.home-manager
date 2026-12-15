{ ... }:
{
  # Hyprland ≥ 0.55 : configuration en Lua, voir ./animation.lua
  config.wayland.windowManager.hyprland.extraConfig = builtins.readFile ./animation.lua;
}
