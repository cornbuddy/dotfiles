{
  description = "Portable NixOS configurations for my machines";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    inherit (nixpkgs) lib;

    # Every host-specific file in ./hosts becomes a nixosConfiguration with the
    # same name, so `nixos-rebuild switch --flake /etc/nixos#$(hostname)` works
    # on each machine.
    hostFiles =
      builtins.filter
      (lib.hasSuffix ".nix")
      (builtins.attrNames (builtins.readDir ./hosts));

    mkHost = file: let
      hostname = lib.removeSuffix ".nix" file;
    in
      lib.nixosSystem {
        system = "x86_64-linux";
        modules =
          [
            ./configuration.nix
            ./packages.nix
            ./hosts/${file}
            {networking.hostName = hostname;}
          ]
          # Generated locally by nixos-generate-config and kept per machine in
          # /etc/nixos, so it is intentionally not managed by the dotfiles.
          ++ lib.optional (builtins.pathExists ./hardware-configuration.nix) ./hardware-configuration.nix;
      };
  in {
    nixosConfigurations = builtins.listToAttrs (map (file: {
        name = lib.removeSuffix ".nix" file;
        value = mkHost file;
      })
      hostFiles);
  };
}
