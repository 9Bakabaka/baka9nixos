{ config, pkgs, lib, ... }:

{
  boot.loader = {
    efi = {
      efiSysMountPoint = "/boot/efi";
      canTouchEfiVariables = false;
    };
    grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      efiInstallAsRemovable = true;
      configurationLimit = 5;
      copyKernels = true;
    };
  };
  services.cron.enable = true;
  boot.kernelParams = [
    "console=tty1"
    "console=ttyS0,115200"
  ];

  # Network
  networking.useDHCP = true;

  networking.nameservers = [
    "169.254.169.254"
    "1.1.1.1"
    "9.9.9.9"
  ];

  networking.dhcpcd.extraConfig = ''
    nohook resolv.conf
  '';

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 22 ];
  };

  # SSH
  services.openssh = {
    enable = true;

    settings = {
      PermitRootLogin = "prohibit-password";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  # Serial console rescue password
  users.users.root.hashedPasswordFile =
    "/etc/nixos/rescue-password.hash";

  time.timeZone = "Asia/Shanghai";

  # Memory
  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 4096;
    }
  ];

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    max-jobs = 1;
    cores = 1;
    auto-optimise-store = true;
  };

  environment.systemPackages = with pkgs; [
    git
    gh
    vim
    nano
    curl
    wget
    htop
    btop
    tmux
    rsync
    sqlite
    pciutils
    usbutils
    efibootmgr
    jq
    tcpdump
    ethtool
    dnsutils
  ];

  services.chrony.enable = true;
}
