# Techno Player — музыкальный плеер вместо KDE Elisa (Elisa убран в plasma.nix).
# Исходники: ветка Feature репозитория ~/Apps/Calipso/Techno-Studio-Lite (вход techno-player в flake.nix).
# Новая версия: закоммитить в ветку Feature, затем `nix flake update techno-player` и пересобрать систему.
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
    config.safe.directory = [ "/home/rokaru/Apps/Calipso/Techno-Studio-Lite" ];
  };

  # MP3-файлы открываются в нём (WAV плеер не читает).
  xdg.mime.defaultApplications = {
    "audio/mpeg" = "techno-player.desktop";
    "audio/x-mp3" = "techno-player.desktop";
  };
}
