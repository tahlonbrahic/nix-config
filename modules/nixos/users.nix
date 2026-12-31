{ ... }:

{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
  };

  services = {
    userborn = {
      enable = true;
    };
  };

  users.mutableUsers = false;
}

