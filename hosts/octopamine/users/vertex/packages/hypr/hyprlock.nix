{ inputs, ... }:
let
  bgDir = "${inputs.self}/common/users/vertex/packages/hypr/background";
in
{
  programs.hyprlock.settings = {
    background = [
      {
        monitor = "DP-2";
        path = "${bgDir}/Background_Landscape.png";
        blur_passes = 3;
        blur_size = 4;
        brightness = 0.5;
      }
      {
        monitor = "HDMI-A-1";
        path = "${bgDir}/Background_Portrait.png";
        blur_passes = 3;
        blur_size = 4;
        brightness = 0.5;
      }
    ];
    input-field = {
      monitor = "DP-2";
      position = "0, -40";
    };
    label = {
      monitor = "DP-2";
      position = "0, 40";
    };
  };
}
