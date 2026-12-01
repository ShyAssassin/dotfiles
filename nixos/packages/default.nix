{inputs, pkgs, ...}: rec {
  vrcx-bin = pkgs.callPackage ./vrcx-bin.nix { };
  scopebuddy = pkgs.callPackage ./scopebuddy.nix { };
  nsight-graphics = pkgs.callPackage ./nsight-graphics.nix { };
}
