{ lib, pkgs, config, self, ... }:

{
  boot = {
    kernel.sysctl = {
      # The Magic SysRq key is a key combo that allows users connected to the
      # system console of a Linux kernel to perform some low-level commands.
      "kernel.sysrq" = 1;

      "net.core.default_qdisc" = "cake";
      "net.ipv4.conf.all.accept_redirects" = 0;
      "net.ipv4.conf.all.accept_source_route" = 0;
      "net.ipv4.conf.all.rp_filter" = 1;
      "net.ipv4.conf.all.secure_redirects" = 0;
      "net.ipv4.conf.all.send_redirects" = 0;
      "net.ipv4.conf.default.accept_redirects" = 0;
      "net.ipv4.conf.default.rp_filter" = 1;
      "net.ipv4.conf.default.secure_redirects" = 0;
      "net.ipv4.conf.default.send_redirects" = 0;
      "net.ipv4.icmp_ignore_bogus_error_responses" = 1;
      "net.ipv4.tcp_congestion_control" = "bbr";
      "net.ipv4.tcp_fastopen" = 3;
      "net.ipv4.tcp_rfc1337" = 1;
      "net.ipv4.tcp_syncookies" = 1;
      "net.ipv6.conf.all.accept_redirects" = 0;
      "net.ipv6.conf.all.accept_source_route" = 0;
      "net.ipv6.conf.default.accept_redirects" = 0;

      # To hide any kernel messages from the console
      # "kernel.printk" = "3 3 3 3";

      # Only swap when absolutely necessary
      "vm.swappiness" = "1";
    };
  };

  security = {
    audit.enable = true;
    auditd.enable = true;
    polkit.enable = true;

    sudo = {
      # enable = false;
      execWheelOnly = true;

      # wheelNeedsPassword = true;
      # execWheelOnly = true;
      # extraConfig =
      #   lib.strings.concatLines
      #   [
      #     ''Defaults lecture = never''
      #     ''recovery ALL=(ALL:ALL) NOPASSWD:ALL''
      #   ];
    };

    # run0 = {
    #  enable = true;
    #  enableSudoAlias = true;
    #  wheelNeedsPassword = true;
    # };

    rtkit.enable = true;

    tpm2 = {
      enable = true;
    };
  };
}
