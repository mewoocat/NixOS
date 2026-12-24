# Host: scythe
# Razer blade stealth late 2016
{
  config,
  pkgs,
  inputs,
  ...
}: {
  imports = [
    # Nixos modules
    inputs.hjem.outputs.nixosModules.default
    (inputs.leaf + "/nixos-module")

    # Hardware
    ./hardware-configuration.nix
    ../../common/hardware/bluetooth.nix
    ../../common/hardware/drawing-tablet.nix
    ../../common/hardware/ios.nix
    ../../common/hardware/razer.nix
    ../../common/hardware/rgb.nix
    ../../common/hardware/vial-keyboards.nix

    # NixOS modules
    ../../modules

    # Users
    ../../users/eXia
    ../../users/eXia/gui

    ../../common/utilities
    ../../common/general.nix
  ];

  leaf-shell = {
    enable = true;
    user = "eXia";
  };

  nix.settings.trusted-users = ["eXia"];

  # Use the systemd-boot EFI boot loader.
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    supportedFilesystems = ["ntfs" "zfs"];
    zfs = {
      forceImportRoot = false; # Automatically enabled on nixos installations older than 26.11 (recommended to keep disabled)
    };
  };

  networking = {
    networkmanager.enable = true;
    hostName = "scythe"; # Define your hostname.
    # ensure when using ZFS that a pool isn’t imported accidentally on a wrong machine.  Not applicable for
    # local drives not shared over the network
    hostId = "d01ce9f7";
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  # r
  system.stateVersion = "23.05"; # Did you read the comment?
}
