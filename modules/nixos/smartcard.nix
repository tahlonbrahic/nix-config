{ pkgs, ... }:

{
  environment.etc = {
    "pkcs11/modules/opensc-pkgs11".text = ''
      module: ${pkgs.opensc}/lib/opensc-pkcs11.so
    '';
  };

  environment.systemPackages = with pkgs; [
    ccid
    opensc
    pcsc-tools
  ];

  programs.firefox.policies.SecurityDevices = {
    Add = { "CAC card" = "/run/current-system/sw/lib/opensc-pkcs11.so"; };
  };

  services.pcscd.enable = true;
}

