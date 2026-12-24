{
  options,
  config,
  pkgs,
  inputs,
  ...
}: {
  # This is a custom option
  username = "eXia";

  imports = [
    ./programs
    inputs.luciole.nixosModules.default
  ];

  # File manager
  programs.luciole.enable = true;
  services.gvfs.enable = true; # For network file browsing

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnfreePredicate = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.eXia = {
    isNormalUser = true;
    extraGroups = [
      "wheel" # Enable sudo for the user
      "video"
      "networkmanager"
      "vboxusers"
      "cdrom"
      "dialout" # Allows user to access serial devices, used for flashgbx
    ];
    hashedPassword = "$y$j9T$sw1axh51XAFgp7RJcUGxf0$nd676hIAh695.Z9DHJfdRd1nEwFCAMkVzK3u.M9Zq33";
    # Set ssh public keys
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIPDCMbjh85oDIz/XiQLUzBzUMTOccUo+VL857FHMcbC eXia@obsidian"
    ];
    packages = with pkgs; [
      # Not used?
      #cmakeMinimal
      #bottom
      #ascii-image-converter
      #blueman
      #zoxide
      #openvpn
      #linux-wifi-hotspot
      #exfatprogs # exFAT filesystem userspace utilities
      #s-tui
      #gcc14
      #wineWow64Packages.stable
      #gh
      #arduino

      # Tools
      inputs.nvim-nvf.packages.x86_64-linux.default
      nh # Nix helper / inputs.nh.packages.x86_64-linux.default
      microfetch
      inputs.agenix.packages."${pkgs.stdenv.hostPlatform.system}".default # Agenix client
      wireguard-tools # wg, wg-quick
      openssl
      idevicerestore # Restore/upgrade firmware of iOS devices
      cryptsetup # For managing LUKS encrypted partions
      parted # For parition management
      ntfs3g # For ntfs file systems
      # Network tools
      iw
      tcpdump
      aircrack-ng
      linssid # For channel analysis
      nmap
      # yubikey
      yubikey-manager # ykman cli tool
      yubico-piv-tool
      monkeysphere # pgp to ssh utility
      yubioath-flutter
      # Rust
      cargo
      rustc
    ];
  };

  programs.tack = {
    enable = true;
    nixConfTokens = true;
  };
}
