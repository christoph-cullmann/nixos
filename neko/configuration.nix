{ config, pkgs, ... }:

{
  imports =
    [
      # Include the results of the hardware scan.
      ./hardware-configuration.nix

      # Shared config of all machines
      /data/nixos/share/common.nix

      # Machines that have a desktop env
      /data/nixos/share/desktop.nix

      # Machines that have local AI
      /data/nixos/share/ai.nix
    ];

  # x86-64 machine
  nixpkgs.hostPlatform = "x86_64-linux";

  # our hostname
  networking.hostName = "neko";

  # hostid, important for ZFS pool
  networking.hostId = "4836f248";

  # EurKey layout
  services.xserver.xkb.layout = "eu";
}
