{ inputs, ... }:
{
  nixpkgs.overlays = [
    (final: _prev: {
      stormy = inputs.stormy.packages.${final.stdenv.hostPlatform.system}.stormy;
    })
  ];
}

