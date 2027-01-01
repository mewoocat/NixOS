{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}: {
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot.initrd.availableKernelModules = ["xhci_pci" "nvme"];
  boot.initrd.kernelModules = [];
  boot.kernelModules = ["kvm-intel"];
  boot.extraModulePackages = [];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/cb414339-cb4f-4c62-90ac-a9f9732ed657";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/2910-1A24";
    fsType = "vfat";
    options = ["fmask=0022" "dmask=0022"];
  };

  swapDevices = [
    {device = "/dev/disk/by-uuid/67a3a7da-1ffb-4b45-a4cf-c74fc86bbfcb";}
  ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  hardware.nvidia = {
    # dual gpu configuration (see https://wiki.nixos.org/wiki/NVIDIA)
    prime = {
      offload.enableOffloadCmd = true; # provided `nvidia-offload` command to run applications under the dgpu
      offload.enable = true; # Use igpu by default and dgpu when desired
      intelBusId = "PCI:0:0:2:0";
      nvidiaBusId = "PCI:2:0:0:0";
    };
  };
}
