# Techno Player — музыкальный плеер вместо KDE Elisa (Elisa убран в plasma.nix).
# Исходники: ветка Player репозитория ~/Apps/Techno-Studio-Lite (вход techno-player в flake.nix).
# Новая версия: закоммитить в ветку Player, затем `nix flake update techno-player` и пересобрать систему.
{ pkgs, inputs, ... }:
let
  player = pkgs.callPackage ../pkgs/techno-player { src = inputs.techno-player; };
in
{
  environment.systemPackages = [ player ];

  # Аудиофайлы открываются в нём.
  xdg.mime.defaultApplications = {
    "audio/mpeg" = "techno-player.desktop";
    "audio/x-mp3" = "techno-player.desktop";
    "audio/x-wav" = "techno-player.desktop";
    "audio/wav" = "techno-player.desktop";
    "audio/vnd.wave" = "techno-player.desktop";
  };
}
