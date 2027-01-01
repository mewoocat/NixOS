{
  inputs,
  pkgs,
  ...
}: {
  imports = [
  ];

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.iris = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "video"
      "networkmanager"
      "vboxusers"
      "cdrom"
    ];
    packages = with pkgs; [
      firefox
      vesktop
      microfetch
      prismlauncher
      spotify
      ungoogled-chromium
      freerdp
      xrdp
      #globalprotect-openconnect
      onlyoffice-desktopeditors
      foot

      #inputs.GlobalProtect-openconnect.packages.x86_64-linux.default
    ];
  };

  #services.globalprotect.enable = true;

  # !! WARNING !! The nixpkgs.config option is of type attribute set which cannot merge lists
  # Therefore, only define the permittedInsecurePackages in one place (i.e. here)
  nixpkgs.config.permittedInsecurePackages = [
    #"qtwebengine-5.15.19" # For globalprotect-openconnect
  ];
}
