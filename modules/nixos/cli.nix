{ lib, pkgs, config, self, ... }:

{
  environment = {
    enableAllTerminfo = true;

    systemPackages = with pkgs; [
      boxxy
      btop
      btrfs-assistant
      comma
      exfat
      fzf
      gawk
      gnumake
      jq
      killall
      lm_sensors
      lynis
      minicom
      ntfs3g
      parallel
      pciutils
      rsync
      sops
      traceroute
      usbutils
      vim
      xxd
    ];
  };

  programs = {
    fish.enable = true;

    git = {
      enable = true;
      lfs.enable = true;
    };

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    tmux = {
      enable = true;
      keyMode = "vi";
      secureSocket = true;
    };
  };
}

