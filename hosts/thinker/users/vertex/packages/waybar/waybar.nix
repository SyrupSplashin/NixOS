{ ... }:
{
  programs.waybar.settings.mainBar = {
    output = "eDP-1";
    margin-top = 10;
    margin-right = 10;
    margin-left = 10;
    modules-right = [
      "battery"
      "pulseaudio"
      "network"
      "clock"
      "tray"
      "idle_inhibitor"
    ];
    "network".interface = "wlp61s0";
    "battery" = {
      states = {
        warning = 30;
        critical = 15;
      };
      format = "{capacity}% {icon}";
      format-full = "{capacity}% {icon}";
      format-charging = "{capacity}% 󰂄";
      format-plugged = "{capacity}% ";
      format-alt = "{time} {icon}";
      format-icons = [
        ""
        ""
        ""
        ""
        ""
      ];
    };
  };
}
