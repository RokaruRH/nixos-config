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

  # SHA256SUMS.txt из flake.lock держим в closure системы: URL указывает на
  # «latest», и если после GC уже вышел новый релиз, повторное скачивание
  # дало бы NAR hash mismatch.
  system.extraDependencies = [
    inputs.sculptforge-release
    inputs.texturecraft-release
  ];
}
