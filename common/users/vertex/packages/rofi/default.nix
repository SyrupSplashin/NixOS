{ pkgs, ... }:
let
  # Set exclusive_zone = -1 on Wayland when click-to-exit is enabled so Rofi's
  # fullscreen capture surface (and Hyprland's blur layer rule) spans the full
  # output including Waybar, without altering theme layout or menu behavior.
  rofi-unwrapped-full-capture = pkgs.rofi-unwrapped.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      substituteInPlace source/wayland/display.c \
        --replace-fail \
          'zwlr_layer_surface_v1_set_keyboard_interactivity(wayland->wlr_surface, 1);' \
          $'if (config.click_to_exit) {\n    zwlr_layer_surface_v1_set_exclusive_zone(wayland->wlr_surface, -1);\n  }\n  zwlr_layer_surface_v1_set_keyboard_interactivity(wayland->wlr_surface, 1);'
    '';
  });
in
{
  programs.rofi = {
    package = pkgs.rofi.override {
      rofi-unwrapped = rofi-unwrapped-full-capture;
    };
    enable = true;
    theme = "${./squared-nord.rasi}";
    settings = {
      case-sensitive = false;
      show-icons = true;
      drun-match-fields = "name,generic,exec,categories,keywords";
      drun-display-format = "{name} [<span weight='light' size='small'><i>({generic})</i></span>]";
      drun-show-actions = false;
      display-drun = "Apps";
    };
  };
}
