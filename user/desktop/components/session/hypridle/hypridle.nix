{
  config,
  pkgs,
  lib,
  ...
}:
with lib;
let
  cfg = config.services.desktop.components.session.hypridle;
in
{
  options.services.desktop.components.session.hypridle.enable = mkEnableOption "Enable hyprland idle manager.";

  config = mkIf cfg.enable {
    home = {
      file = {
        ".config/hypr/hypridle.conf".source = ./hypridle.conf;
      };

      packages = with pkgs; [
        hypridle
      ];
    };

    # Pas de services.hypridle.enable : hypridle est lancé par Hyprland (hyprland.lua).

    # Inhibition automatique de la mise en veille (hypridle respecte ces règles,
    # ainsi que les inhibitions Wayland/DBus envoyées par Firefox, mpv, etc.).
    # Syntaxe Lua de Hyprland >= 0.55 : hl.window_rule({ match = {...}, effet = valeur }).
    wayland.windowManager.hyprland.extraConfig = ''
      -- Toute fenêtre en plein écran (vidéo YouTube/Netflix, mpv, jeux, présentations...)
      hl.window_rule({
        name = "idle-inhibit-fullscreen",
        match = { class = ".*" },
        idle_inhibit = "fullscreen",
      })

      -- Jeux, même en fenêtré : inhibé tant que la fenêtre a le focus
      hl.window_rule({
        name = "idle-inhibit-steam-games",
        match = { class = "^steam_app_.*$" },
        idle_inhibit = "focus",
      })
      hl.window_rule({
        name = "idle-inhibit-gamescope",
        match = { class = "^gamescope$" },
        idle_inhibit = "focus",
      })
    '';
  };
}
