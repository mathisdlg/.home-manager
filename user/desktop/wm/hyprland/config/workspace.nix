{ ... }:
{
  # Hyprland ≥ 0.55 : configuration en Lua, voir ./workspace.lua
  config.wayland.windowManager.hyprland.extraConfig = builtins.readFile ./workspace.lua;
}
