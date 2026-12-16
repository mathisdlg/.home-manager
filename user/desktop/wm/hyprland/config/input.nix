{ ... }:
{
  # Hyprland ≥ 0.55 : configuration en Lua, voir ./input.lua
  config.wayland.windowManager.hyprland.extraConfig = builtins.readFile ./input.lua;
}
