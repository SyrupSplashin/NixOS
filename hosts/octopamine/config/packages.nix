{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    cudatoolkit # Dep for AI tools
    teamviewer
  ];
}
