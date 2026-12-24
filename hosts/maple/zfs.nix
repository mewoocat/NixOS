{config, ...}: {
  # zfs
  boot.supportedFilesystems = ["zfs"]; # also enabled boot.zfs
  boot.zfs.forceImportRoot = false; # enabling this helps with compatibility but limits safeguards zfs uses
  networking.hostId = "d01ce9f7"; # ensure when using ZFS that a pool isn’t imported accidentally on a wrong machine
}
