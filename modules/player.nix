# Techno Player — музыкальный плеер вместо KDE Elisa (Elisa убран в plasma.nix).
# Исходники: ветка Player репозитория ~/Apps/Techno-Studio-Lite (вход techno-player в flake.nix).
# Новая версия: закоммитить в ветку Player, затем `nix flake update techno-player` и пересобрать систему.
{ pkgs, inputs, ... }:
let
  player = pkgs.callPackage ../pkgs/techno-player { src = inputs.techno-player; };
in
{
  environment.systemPackages = [ player ];

  # `sudo nixos-rebuild` читает вход techno-player от root, а репозиторий принадлежит rokaru:
  # без исключения git отвечает «dubious ownership» и сборка падает с кодом 1.
  programs.git = {
    enable = true;
    config.safe.directory = [ "/home/rokaru/Apps/Techno-Studio-Lite" ];
  };

  # Аудиофайлы открываются в нём.
  xdg.mime.defaultApplications = {
    "audio/mpeg" = "techno-player.desktop";
    "audio/x-mp3" = "techno-player.desktop";
    "audio/x-wav" = "techno-player.desktop";
    "audio/wav" = "techno-player.desktop";
    "audio/vnd.wave" = "techno-player.desktop";
  };
}
