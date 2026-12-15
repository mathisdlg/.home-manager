{
  config,
  pkgs,
  lib,
  globals,
  ...
}:
let
  # Prefer a package's declared main program over its attribute name — e.g.
  # vscodium's package exposes "codium", not "code". Metadata-only (no build
  # triggered), so this doesn't force-install a package whose module is off.
  binOf = pkg: pkg.meta.mainProgram or pkg.pname;

  # Chaîne Nix -> littéral de chaîne Lua (les échappements JSON sont valides en Lua).
  lua = s: builtins.toJSON s;

  # Applications — commands are derived from each app's own module
  # (package choice, or which of several alternatives is enabled)
  # instead of being retyped here, so they can't silently drift out of
  # sync with it (this file has had to be hand-fixed after browser and
  # code-editor package changes before — see git history).
  # Injectées dans binding.lua sous forme de table Lua `cmd`.
  commands = ''
    local cmd = {
      terminal      = ${lua (binOf pkgs.kitty)},
      fileManager   = ${lua "${config.services.apps.files.command}"},
      menu          = ${lua "${binOf pkgs.wofi} --show drun"},
      browser       = ${lua "${config.services.apps.browser.command}"},
      musicPlayer   = ${lua "${binOf pkgs.mpv} --shuffle --loop-playlist --no-video --input-ipc-server=/tmp/mpvsocket ${globals.musicDir}"},
      lock          = ${lua (binOf pkgs.wlogout)},
      colorPicker   = ${lua "${binOf pkgs.hyprpicker} -a -r -n"},
      codeEditor    = ${lua (binOf config.services.apps.editor.vscodium.package)},
      discord       = ${lua (binOf pkgs.discord)},
      systemMonitor = ${lua "${config.services.utils.system_monitor.command}"},
      dayNight      = ${lua "${config.services.desktop.themes.day_night.toggle_command}"},
    }
  '';
in
{
  # `do ... end` isole les variables locales de ce bloc du reste de hyprland.lua.
  config.wayland.windowManager.hyprland.extraConfig = ''
    do
    ${commands}
    ${builtins.readFile ./binding.lua}
    end
  '';
}
