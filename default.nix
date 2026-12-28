{
  pkgs ? import <nixpkgs> { },
  ...
}:
let
  dirs = pkgs.lib.filterAttrs (
    name: type: type == "directory" && builtins.pathExists (./pkgs + "/${name}/default.nix")
  ) (builtins.readDir ./pkgs);
  packages = builtins.mapAttrs (name: _: callPackage (./pkgs + "/${name}") { }) dirs;
  # Prefer sibling packages over identically named packages in nixpkgs.
  callPackage = pkgs.newScope packages;
in
packages
// {
  lib = import ./lib { inherit pkgs; };
  modules = import ./nixosModules;
  overlays = import ./overlays;
  hmModules = import ./homeModules;
}
