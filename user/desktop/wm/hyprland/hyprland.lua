-- Réglages généraux de Hyprland (ex-`settings` de hyprland.nix).
-- Ce fichier est inclus tel quel dans ~/.config/hypr/hyprland.lua par Home Manager.

-- Variables d'environnement (ex `env = NOM,VALEUR`)
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "hyprland")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("GDK_BACKEND", "wayland")

-- Autostart (ex `exec-once`) : exécuté une seule fois au démarrage de la session
hl.on("hyprland.start", function()
  -- hypridle est lancé ici UNIQUEMENT (le service systemd home-manager est désactivé :
  -- deux instances en parallèle se disputaient le verrouillage et l'extinction d'écran).
  hl.exec_cmd("hypridle")
  hl.exec_cmd("hyprpaper")
end)

hl.config({
  dwindle = {
    preserve_split = true,
  },
  misc = {
    force_default_wallpaper = -1,
  },
  ecosystem = {
    no_update_news = true,
  },
})

-- Ex `gestures { gesture = 3, horizontal, workspace }`
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
