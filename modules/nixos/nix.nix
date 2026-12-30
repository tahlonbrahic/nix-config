{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    nix-search-tv
  ];

  nix = {
    channel.enable = false;
   
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
      persistent = true;          # catches up if the PC was off
      randomizedDelaySec = "30min";
    };

    settings = {
      accept-flake-config = false;
      auto-optimise-store = true;
      experimental-features = [ "flakes" "nix-command" ];
      trusted-users = [ "@wheel" ];
      use-xdg-base-directories = true;
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];    };
  };

  nixpkgs.config.allowUnfree = true;

  programs = {
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc
      ];
    };
  };
}

