{ inputs, ... }: {
  flake.modules.nixos.oxwc = { pkgs, ... }: {
    environment.systemPackages = [
      inputs.oxwc.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
