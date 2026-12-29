{ pkgs, ... }:

{
  # setup userborn...
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
  };
}

