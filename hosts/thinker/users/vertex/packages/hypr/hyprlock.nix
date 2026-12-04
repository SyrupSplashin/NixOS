{ inputs, ... }:
let
  bgDir = "${inputs.self}/common/users/vertex/packages/hypr/background";
in
{
  programs.hyprlock.settings = {
    background = {
      monitor = "eDP-1";
      path = "${bgDir}/Background_Landscape.png";
      blur_passes = 3;
      blur_size = 4;
      brightness = 0.5;
    };
    input-field = {
      monitor = "eDP-1";
      position = "0, -50";
    };
    label = {
      monitor = "eDP-1";
      position = "0, 50";
    };
  };
}
