{ ... }:
{
  # Hyprland ≥ 0.55 : configuration en Lua, voir ./decoration.lua
  config.wayland.windowManager.hyprland.extraConfig = builtins.readFile ./decoration.lua;
}
