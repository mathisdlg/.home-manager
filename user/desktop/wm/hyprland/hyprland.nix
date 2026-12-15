{
  config,
  pkgs,
  lib,
  ...
}:
with lib;
let
  cfg = config.services.desktop.wm.hyprland;
in
{
  options.services.desktop.wm.hyprland.enable = mkEnableOption "Enable hyprland.";

  imports = [
    ./imports.nix
  ];

  config = mkIf cfg.enable {
    home = {
      packages = with pkgs; [
        wl-clipboard
      ];
    };

    wayland.windowManager.hyprland = {
      enable = true;

      # Hyprland >= 0.55 : config en Lua (hyprlang est déprécié, supprimé en 0.57)
      configType = "lua";

      # Hyprland est déjà installé par le module NixOS (programs.hyprland dans
      # system/configuration.nix). Ne pas en installer une 2e copie via
      # home-manager : le home-manager standalone peut rester sur une ancienne
      # génération (donc un ancien Hyprland + ancien mesa) pendant que le
      # système a changé de mesa, et `Hyprland` dans le PATH utilisateur
      # masque alors celui du système -> "Couldn't open a GBM device".
      package = null;
      portalPackage = null;

      # Réglages généraux : ./hyprland.lua. Le reste est réparti dans config/*.lua
      # et devices/*.lua, ajoutés à `extraConfig` par chaque module.
      extraConfig = builtins.readFile ./hyprland.lua;
    };
  };
}
