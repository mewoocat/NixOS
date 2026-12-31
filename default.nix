let
  inputs = import ./.tack;
  inherit (inputs) nixpkgs;

  # This way seesm to cause the pregit version
  #nixosSystem = import "${nixpkgs}/nixos/lib/eval-config.nix"; # Same thing as flake nixpkgs.lib.nixosSystem, apparently what nixos-rebuild also uses ???
  nixosSystem = nixpkgs.lib.nixosSystem; # Normal?

  defaultOptions = {
    isDesktop = false;
  };

  # System builder function
  makeNixosSystem = configPath:
    nixosSystem {
      modules = [configPath];
      specialArgs = {
        inherit inputs; # Flake inputs attrbute sets
        # Other args for modules can be added here
      };
    };
in {
  # For dev purposes
  inherit inputs;

  scythe = makeNixosSystem ./hosts/scythe/configuration.nix;
  obsidian = makeNixosSystem ./hosts/obsidian/configuration.nix;
  maple = makeNixosSystem ./hosts/maple/configuration.nix;
  chrysanthemum = makeNixosSystem ./hosts/chrysanthemum/configuration.nix;
  orchid = makeNixosSystem ./hosts/orchid/configuration.nix;
  redwood = makeNixosSystem ./hosts/redwood/configuration.nix;
  kopaka = makeNixosSystem ./hosts/kopaka/configuration.nix;

  iso-system = makeNixosSystem ./utilities/iso-generation/config.nix;
}
