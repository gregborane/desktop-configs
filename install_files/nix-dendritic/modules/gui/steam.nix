{ ... }:
{
  flake.modules.nixos.stea, = { pkgs, ... }: {
    programs.steam = {
    enable = true;
    extraCompatPackages = [
      pkgs.proton-ge-bin
    ];
  };
}
