{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    # Reuseable Modules
    inputs.hjem.outputs.nixosModules.default
    (inputs.leaf + "/nixos-module")

    # Hardware
    ./hardware-configuration.nix
    ../../common/hardware/bluetooth.nix
    ../../common/hardware/rgb.nix
    ../../common/hardware/vial-keyboards.nix
    ../../common/hardware/nvidia.nix

    # NixOS modules
    ../../modules

    # User
    ../../users/iris

    # Other
    ../../common/utilities
    ../../common/utilities/virtualization.nix
    ../../common/gaming/game.nix
    ../../common/general.nix
  ];

  # Desktop environment
  leaf-shell = {
    enable = true;
    user = "iris";
  };

  # Set your time zone.
  #time.timeZone = null;
  services.automatic-timezoned.enable = true;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnfreePredicate = true;

  # Plasma mode
  #services.desktopManager.plasma6.enable = true;
  #services.displayManager.sddm.enable = true;
  #services.displayManager.sddm.wayland.enable = true;

  # Steam OS mode
  /*
  services.greetd = {
    enable = true;
    settings = {
      default_session = let
        # fix for blank screen bug where screen only shows when mouse is shown
        # see: https://github.com/ValveSoftware/gamescope/issues/1252
        # Apparently mangohud via --mangoapp needs to be enabled/running and a config needs to be preset to work around
        # the issue.  Looks to be caused by an architecture issue on nvidia's 1000 series cards.
        steam-ui = pkgs.writeShellScriptBin "steam-ui" ''
          export MANGOHUD_CONFIG=fps_only,font_size=10,background_alpha=0.0,hud_no_margin,offset_x=0,offset_y=0
          gamescope -W 1920 -H 1080 -r 60 --steam --mangoapp --force-grab-cursor -- steam -steamdeck -steamos3
        '';
      in {
        command = "${steam-ui}/bin/steam-ui";
        user = "iris"; # Set user to auto login
      };
    };
  };
  */

  environment.systemPackages = with pkgs; [
    mangohud # Needed for the --mangoapp option for gamescope to work
  ];

  networking.hostName = "orchid";
  networking.networkmanager.enable = true;

  # Use the systemd-boot EFI boot loader.
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    supportedFilesystems = ["ntfs"];
  };

  nix = {
    settings = {
      # Enable flakes (not needed?)
      #experimental-features = ["nix-command" "flakes"];
      trusted-users = ["eXia"]; # Needed to allow eXia to rebuild remotely
    };
  };

  services.openssh = {
    enable = true;
    allowSFTP = false; # Not using this
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "yes";
      LogLevel = "VERBOSE";
    };
  };

  users.users.eXia = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "video"
      "networkmanager"
    ];
    hashedPassword = "$y$j9T$Pb8ERrwDCIQE4HqB15PA60$ykb7An0BUxkXmQjWTYUPsqdhwaOvDmLnZTkbIL0bLU7";
    # Set ssh public keys
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIC20jrdK1MUQ9OoV0/AhZSiWsYTx2lFI3j5V5Wb5zR5q" # orchid.pub
      # eXia PGP
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDeX8NlT5LeZIFXNCORH4oGp/++NA6FLlfUxjdq/UQe63Q4/BNT2Yr6CJLF9EEYUaUO1+iEfQMTEnWyYHfoEQvCaXjHOMf2w/GCEZRME9vR3EujVDUNcBKbytPO0bnccG96u4dvRP8/E0lrln1kkMmukhwawaLR/TkF0YYxwR21ExRQpDac6tr7qDHf+R0JW+evzrz1geuE5m3vMYMulwL6d7lfw5zqyJw53ef8FdjJS0shSjRwOaGYBTIywneCORvJeyXo1ZhbArhdcrqM+oMsPuciwcjnkbvI8+yTG+e8FyD1i0sLFKCZOnPFrH2y7z/04gZTtZfHmWJo90j8utEl"
    ];
    packages = with pkgs; [
      microfetch
      inputs.nvim-nvf.packages.x86_64-linux.default
      git
      btop
      zellij
    ];
  };

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "25.05"; # Did you read the comment?
}
