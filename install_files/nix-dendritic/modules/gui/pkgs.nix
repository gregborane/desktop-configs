
{ inputs, ... }: {
  flake.modules.nixos.gui-packages = { pkgs, ... }:
    let
      unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      users.users.greg.packages = (with pkgs; [
        qbittorrent
        steam
        foot
        localsend
        gimp
        discord
        file-roller
        loupe
        libsForQt5.qt5ct
        qt6Packages.qt6ct
        obs-studio
        thunderbird
        vlc
        zathura
        gnome-disk-utility
        lutris
        qjackctl
      ]) ++ [
        unstable.onlyoffice-desktopeditors
      ];
    };
}

