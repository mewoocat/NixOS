{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    ../../../common/applications/nautilus
    ../../../common/applications/dolphin.nix
    ./firefox
    ./foot.nix
    ./mpv.nix
    ./nextcloud.nix
    ./wireshark.nix
    ./obs.nix
  ];

  #programs.noisetorch.enable = true;
  programs.gnome-disks.enable = true; # Drive management
  programs.steam.enable = true;

  users.users.eXia.packages = with pkgs; [
    # GUI Applications
    vesktop
    vscodium
    inkscape
    gimp
    vial
    qdirstat
    gucharmap
    obsidian
    librewolf
    onlyoffice-desktopeditors
    flashgbx
    qtcreator
    blanket
    thunderbird
    inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
    mgba
    pix
    easyeffects
    strawberry # Music player

    #evince # Gnome PDF viewer
    #brasero
    #ungoogled-chromium
    #teams-for-linux # Borked
    #newsflash
    #vlc
    #amarok # Music player
    #rockbox-utility
    #rhythmbox # Music player
    #gnome-text-editor
    #kdePackages.kcalc
    #tauon
    #supercell-wx
  ];
}
