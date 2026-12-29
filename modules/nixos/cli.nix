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
      lm_sensors
      lynis
      ntfs3g
      pciutils
      rsync
      sops
      traceroute
      usbutils
      vim
      ];
  };

  programs = {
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

