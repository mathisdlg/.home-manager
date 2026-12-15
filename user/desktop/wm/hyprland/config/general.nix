{ ... }:
{
  # Hyprland ≥ 0.55 : configuration en Lua, voir ./general.lua
  config.wayland.windowManager.hyprland.extraConfig = builtins.readFile ./general.lua;
}
