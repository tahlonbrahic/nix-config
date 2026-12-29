{ ... }:

{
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
    };
  };

  nixpkgs.config.allowUnfree = true;
}

