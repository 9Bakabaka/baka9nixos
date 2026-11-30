{ config, pkgs, ... }:

{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  time.timeZone = "Asia/Shanghai";
  i18n.defaultLocale = "en_US.UTF-8";

  networking.firewall.enable = true;

  users.users.admin = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];

    openssh.authorizedKeys.keyFiles = [
      ../keys/admin.pub
    ];
  };

  services.openssh = {
    enable = true;

    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  services.chrony.enable = true;

  environment.systemPackages = with pkgs; [
    git
    gh
    vim
    nano
    curl
    wget
    btop
    htop
    tmux
    tcpdump
    ethtool
    mtr
    iperf3
    jq
    ripgrep
    lsof
    pciutils
    usbutils
    rsync
  ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  nix.settings.auto-optimise-store = true;
}
