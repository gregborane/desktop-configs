{
  flake.modules.nixos.cli-packages = { lib, pkgs, ... }: {
    environment.systemPackages =
      with pkgs;
      [
        fuse3
        sshfs
        wget
        curl
        wol
        openssl
        inotify-tools
        unrar
        p7zip
        unzip
        zip
        innoextract
        killall
        gdb
        heaptrack
        haskellPackages.gio
        nix-index
        appimage-run
      ]
      ++ lib.optionals (lib.meta.availableOn pkgs.stdenv.hostPlatform rar) [ rar ];
    users.users.greg.packages = with pkgs; [
      eza
      fastfetch
      fd
      fzf
      less
      proton-ge-bin
      codex
      ripgrep
      starship
      zoxide
      blink
      dex
      chafa
      android-tools
      ffmpeg
      imagemagick
      ueberzug
      jq
      aspell
      hspell
      nuspell
    ];
  };
}
