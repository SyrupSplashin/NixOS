{ ... }:
{
  services.hyprpaper = {
    enable = true;
    settings = {
      wallpaper = [
        {
          monitor = "eDP-1";
          path = "${./background/Background_Landscape.png}";
        }
      ];
    };
  };
}
