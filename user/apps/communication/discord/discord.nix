{
  config,
  pkgs,
  lib,
  ...
}:
with lib;
let
  cfg = config.services.apps.communication.discord;

  # Discord 1.0.171 ne démarre plus avec le paquet nixpkgs : « Cannot find module
  # 'discord_desktop_core' ». Le nouveau chargeur de modules ne cherche que dans le dossier
  # `localModulesRoot` de resources/build_info.json, que nixpkgs ne renseigne pas
  # (NixOS/nixpkgs#587050, correctif : NixOS/nixpkgs#596428).
  # Ce contournement ajoute `disableUpdater` et `localModulesRoot` (sans rien écraser si
  # nixpkgs les définit déjà). À retirer quand le correctif sera arrivé dans ta branche nixpkgs.
  discordFixed = pkgs.discord.override {
    unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.jq ];
      postInstall = (old.postInstall or "") + ''
        for app in $out/opt/*/; do
          jq --arg root "''${app}modules" \
            'if has("localModulesRoot") then . else . + { disableUpdater: true, localModulesRoot: $root } end' \
            "$app/resources/build_info.json" > build_info.json
          install -m444 build_info.json "$app/resources/build_info.json"
        done
      '';
    });
  };
in
{
  options.services.apps.communication.discord.enable = mkEnableOption "Enable discord.";

  config = mkIf cfg.enable {
    # Vesktop, not the official pkgs.discord: same service, but an actual
    # open-source (GPL-3.0) client instead of Discord's proprietary
    # Electron app. Note this only covers the client — Discord's own
    # server/protocol stays closed regardless of which client talks to it.
    home.packages = [
      discordFixed
    ];
  };
}
