{ ... }:
{
  services.hypridle.settings.listener = [
    {
      timeout = 150;
      on-timeout = "brightnessctl -s set 10"; # dims display
      on-resume = "brightnessctl -r";
    }
    {
      timeout = 300; # 5mins
      on-timeout = "loginctl lock-session";
    }
    {
      timeout = 450; # 7.5mins
      on-timeout = "hyprctl dispatch dpms off";
      on-resume = "hyprctl dispatch dpms on";
    }
    {
      timeout = 1800;
      on-timeout = "systemctl suspend";
    }
  ];
}
