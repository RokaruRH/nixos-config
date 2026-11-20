# Приложения из GitHub Releases (pkgs/github-apps).
# Обновить до свежих стабильных релизов:
#   nix flake update --flake ~/nixos-config
#   sudo nixos-rebuild switch --flake ~/nixos-config#nixos
{
  pkgs,
  lib,
  inputs,
  ...
}:
let
  apps = import ../pkgs/github-apps { inherit pkgs lib inputs; };
in
{
  environment.systemPackages = builtins.attrValues apps;

  # JSON релиза из flake.lock держим в closure системы: в нём есть
  # меняющийся download_count, и после GC повторное скачивание дало бы
  # NAR hash mismatch.
  system.extraDependencies = [
    inputs.sculptforge-release
    inputs.texturecraft-release
  ];
}
