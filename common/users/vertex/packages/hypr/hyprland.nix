{ ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";

    # Entrypoint file that Hyprland reads
    extraConfig = ''
      -- Load base configuration
      require("common")

      -- Load host/device overrides
      require("device")
    '';
  };

  # Link the common Lua configuration into ~/.config/hypr/
  # Each host provides ~/.config/hypr/device.lua via its own hyprland.nix
  xdg.configFile."hypr/common.lua".source = ./hyprland.lua;
}
