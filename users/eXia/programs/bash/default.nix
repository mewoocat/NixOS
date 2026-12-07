{
  config,
  pkgs,
  lib,
  ...
}: let
  username = "eXia";
in {
  users.users.eXia.packages = with pkgs; [
    eza # ls replacement
  ];

  hjem.users.${username} = {
    enable = true;
    files = {
      ".bashrc" = {
        source = ./.bashrc;
        clobber = true;
      };
    };
  };
}
