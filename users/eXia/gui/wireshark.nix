{pkgs, ...}: {
  programs.wireshark.enable = true; # Add Wireshark to the global environment and create a ‘wireshark’ group
  users.users.eXia = {
    extraGroups = ["wireshark"];
    packages = with pkgs; [
      #wireshark
    ];
  };
}
