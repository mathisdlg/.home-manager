hl.config({
  input = {
    numlock_by_default = true,

    kb_layout = "fr, us", -- les raccourcis Hyprland utilisent le premier layout
    kb_options = "grp:win_space_toggle",

    follow_mouse = 1,

    touchpad = {
      natural_scroll = true,
    },

    accel_profile = "flat",
    sensitivity = 0.8, -- -1.0 à 1.0, 0 = aucune modification
  },
})
