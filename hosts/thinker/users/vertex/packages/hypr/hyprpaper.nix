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
          monitor = "eDP-1";
          path = "${bgDir}/Background_Landscape.png";
        }
      ];
    };
  };
}
