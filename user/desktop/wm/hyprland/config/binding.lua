-- Raccourcis clavier / souris.
-- La table `cmd` (commandes dérivées des modules Nix) est injectée par binding.nix.
local mainMod = "SUPER"
local shiftMod = "SUPER + SHIFT"

local function run(command)
  return hl.dsp.exec_cmd(command)
end

hl.bind(mainMod .. " + RETURN", run(cmd.terminal))
hl.bind("ALT + F4", hl.dsp.window.close())
hl.bind(mainMod .. " + E", run(cmd.fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
-- Lanceur d'applications : appui seul sur la touche Windows/Super (relâchement).
-- NB : sur Hyprland 0.55/0.56 un bind "release" sur SUPER_L peut aussi se déclencher après
-- un combo (Super+Entrée...) ; corrigé dans Hyprland 0.57. Super+R sert de secours fiable.
hl.bind(mainMod .. " + SUPER_L", run(cmd.menu), { release = true })
hl.bind(mainMod .. " + R", run(cmd.menu))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind("CTRL + SHIFT + Escape", run(cmd.systemMonitor))
hl.bind(mainMod .. " + L", run(cmd.lock))
hl.bind(shiftMod .. " + N", run(cmd.dayNight))
hl.bind(mainMod .. " + T", hl.dsp.group.toggle())

-- Navigation dans les groupes
hl.bind(shiftMod .. " + right", hl.dsp.group.next())
hl.bind(shiftMod .. " + left", hl.dsp.group.prev())
hl.bind("ALT + TAB", hl.dsp.group.next())
hl.bind("ALT + SHIFT + TAB", hl.dsp.group.prev())

-- Déplacer le focus avec mainMod + flèches
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Bureaux 1 à 10 : rangée de chiffres AZERTY (& é " ' ( - è _ ç à)
local azerty_keys = {
  "ampersand", "eacute", "quotedbl", "apostrophe", "parenleft",
  "minus", "egrave", "underscore", "ccedilla", "agrave",
}
for i, key in ipairs(azerty_keys) do
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(shiftMod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Bureaux 11 à 20 : touches F1 à F10
for i = 1, 10 do
  hl.bind(mainMod .. " + F" .. i, hl.dsp.focus({ workspace = 10 + i }))
  hl.bind(shiftMod .. " + F" .. i, hl.dsp.window.move({ workspace = 10 + i }))
end

-- Parcourir les bureaux existants : molette, ou CTRL + flèches
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + left", hl.dsp.focus({ workspace = "e-1" }))

-- Luminosité
hl.bind("XF86MonBrightnessDown", run("brightnessctl set 5%-"))
hl.bind("XF86MonBrightnessUp", run("brightnessctl set +5%"))

-- Volume et micro
hl.bind("XF86AudioMute", run("amixer -q sset Master toggle"))
hl.bind("XF86AudioLowerVolume", run("amixer -q sset Master 2%-"))
hl.bind("XF86AudioRaiseVolume", run("amixer -q sset Master 2%+"))
hl.bind("XF86AudioMicMute", run("amixer -q sset Capture toggle"))

-- Fermer toutes les notifications dunst
hl.bind(mainMod .. " + comma", run("dunstctl close-all"))

-- Applications
hl.bind(mainMod .. " + M", run(cmd.musicPlayer))
hl.bind(mainMod .. " + W", run(cmd.browser))
hl.bind(mainMod .. " + P", run(cmd.colorPicker))
hl.bind(mainMod .. " + C", run(cmd.codeEditor))
hl.bind(mainMod .. " + D", run(cmd.discord))

-- Contrôle du lecteur (mpv)
hl.bind("XF86AudioNext", run("playerctl next"))
hl.bind("XF86AudioPrev", run("playerctl previous"))
hl.bind("XF86AudioPlay", run("playerctl play-pause"))
hl.bind("XF86AudioStop", run("playerctl stop"))

-- Captures d'écran
hl.bind("Print", run("grimblast copysave active"))
hl.bind(shiftMod .. " + s", run("grimblast --freeze copysave area"))

-- Déplacer / redimensionner les fenêtres à la souris
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
