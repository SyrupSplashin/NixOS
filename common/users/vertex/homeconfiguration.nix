{ inputs, ... }:
{
  imports = [
    ./packages
    ./config
    inputs.nixvim.homeModules.nixvim
  ];
}

