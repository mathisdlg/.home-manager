# Wayle — remplaçant de HyprPanel (archivé, `pkgs.hyprpanel` lève désormais une
# erreur d'évaluation dans nixpkgs 26.11). Wayle fournit aussi les notifications,
# l'OSD et les contrôles d'appareils : ne pas activer dunst en même temps.
#
# Doc des options : https://nix-community.github.io/home-manager/options/home-manager/services/wayle.html
# Doc de la config : https://wayle.app/config
# Astuce : `wayle panel settings` ouvre une GUI ; son résultat (~/.config/wayle/runtime.toml)
# se convertit en Nix avec :
#   nix-instantiate --eval --expr 'builtins.fromTOML (builtins.readFile ./runtime.toml)' | nixfmt
{
  config,
  pkgs,
  lib,
  ...
}:
with lib;
let
  cfg = config.services.desktop.components.bar.wayle;
in
{
  options.services.desktop.components.bar.wayle.enable = mkEnableOption "Enable Wayle desktop shell (bar, notifications, OSD).";

  config = mkIf cfg.enable {
    home.file.".face.icon".source = ./.face.icon;

    services.wayle = {
      enable = true;

      # Installe les dépendances optionnelles dont ta config a besoin.
      autoInstallDependencies = true;

      settings = {
        bar = {
          location = "top";
          scale = 1;
          rounding = "sm";

          # Même disposition que l'ancienne barre HyprPanel.
          # Noms de modules : https://wayle.pages.dev/config/
          layout = [
            {
              monitor = "*";
              left = [
                "dashboard"
                "hyprland-workspaces"
                "window-title"
              ];
              center = [ "media" ];
              right = [
                "battery"
                "volume"
                "network"
                "bluetooth"
                "idle-inhibit" # remplace le module "hypridle" de HyprPanel
                "systray"
                "clock"
                "notifications"
              ];
            }
          ];
        };

        modules.hyprland-workspaces = {
          display-mode = "label"; # affiche le numéro du bureau
          numbering = "absolute"; # vrais numéros Hyprland (1, 2, 3...)
          app-icons-show = false; # numéros seuls, comme l'ancien show_numbered
          min-workspace-count = 0; # 0 = seulement actif + occupés ; mets 5 pour toujours afficher 1 à 5
          monitor-specific = true;
        };

        modules.clock = {
          format = "%a %d %b %H:%M:%S"; # 24 h avec secondes, comme l'ancien réglage HyprPanel
        };
      };
    };
  };
}
