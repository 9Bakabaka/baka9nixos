{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./disk-config.nix
  ];

  boot.loader.grub = {
    enable = true;
    efiSupport = false;
    configurationLimit = 10;
  };

  networking.hostName = "nixos-01";
  networking.useDHCP = true;

  services.qemuGuest.enable = true;

  system.stateVersion = "26.11";
}
