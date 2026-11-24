{ ... }:
{
  xdg.desktopEntries = {
    obsidian-url-handler = {
      name = "Obsidian URL Handler";
      exec = "obsidian %U"; # %U passes the full URL to the application
      type = "Application";
      terminal = false;
      categories = [
        "Office"
        "TextEditor"
      ];
      mimeType = [ "x-scheme-handler/obsidian" ];
    };
    obsidian = {
      name = "Obsidian";
      comment = "Knowledge base";
      categories = [ "Office" ];
      icon = "obsidian";
      exec = "obsidian --enable-features=UseOzonePlatform --ozone-platform=wayland --ozone-platform-hint=auto";
      mimeType = [ "x-scheme-handler/obsidian" ];
    };
    imv = {
      name = "imv";
      categories = [
        "Graphics"
        "Viewer"
      ];
      genericName = "Image viewer";
      exec = "imv";
    };
  };
}
