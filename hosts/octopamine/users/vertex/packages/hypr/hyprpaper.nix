{ inputs, ... }:
let
  bgDir = "${inputs.self}/common/users/vertex/packages/hypr/background";
in
{
  services.hyprpaper = {
    enable = true;
    settings = {
      wallpaper = [
        {
          monitor = "DP-2";
          path = "${bgDir}/Background_Landscape.png";
        }
        {
          monitor = "HDMI-A-1";
          path = "${bgDir}/Background_Portrait.png";
        }
      ];
    };
  };
}
