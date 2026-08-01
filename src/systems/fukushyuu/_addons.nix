{
  lib,
  pkgs,
  ...
}:
{
  hardware.ckb-next.enable = true;
  services = {
    openssh.enable = lib.mkforce true;
    openssh.passwordauthentication = lib.mkforce true;
    xserver.enable = true;
    xserver.displaymanager.gdm.enable = true;
    xserver.desktopmanager.gnome.enable = true;
    xserver.displaymanager.gdm.wayland = false;
    gnome.gnome-keyring.enable = true;
    #greetd.settings.default_session.command = '''';
  };
  security.pam.services.display-manager.enablegnomekeyring = true;
  services.greetd.enable = lib.mkforce false;
  environment.systempackages = with pkgs; [ hydrapaper ];
}
