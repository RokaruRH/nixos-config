# Приложения, установленные локально вне /nix/store; здесь — только обёртки.
{ pkgs }:
{
  ownRealEngine = pkgs.callPackage ./ownrealengine { };
  crylandGodot = pkgs.callPackage ./cryland-godot { };
}
