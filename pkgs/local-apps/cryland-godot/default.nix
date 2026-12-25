# Godot с Cryland. Сам Godot — из devenv репозитория Cryland-Godot
# (системного Godot нет), поэтому версия та, что в devenv.lock.
#   cryland-godot          — менеджер проектов
#   cryland-godot <args>   — Godot с этими аргументами (пути — от cwd)
# Другой репозиторий: аргумент repoDir или переменная CRYLAND_GODOT_ROOT.
{
  lib,
  devenv,
  writeShellScriptBin,
  makeDesktopItem,
  symlinkJoin,
  repoDir ? "/home/rokaru/Apps/Game_Engines/Cryland-Godot",
}:
let
  icon = "${repoDir}/Art/cryland-godot.svg";

  # devenv ищет devenv.nix в cwd — godot стартует из исходного cwd.
  command = writeShellScriptBin "cryland-godot" ''
    here="$PWD"
    root="''${CRYLAND_GODOT_ROOT:-${repoDir}}"
    cd "$root" || exit 1
    [ $# -eq 0 ] && set -- --project-manager
    exec ${lib.getExe devenv} shell -- sh -c 'cd "$0" && exec godot "$@"' "$here" "$@"
  '';

  launcher = makeDesktopItem {
    name = "cryland-godot";
    desktopName = "Godot Cryland";
    comment = "Godot 4.9-dev";
    exec = "cryland-godot";
    inherit icon;
    categories = [ "Development" ];
    startupWMClass = "org.godotengine.ProjectManager";
  };

  # Окно редактора: та же иконка на панели.
  editorWindow = makeDesktopItem {
    name = "org.godotengine.Editor";
    desktopName = "Godot Cryland Editor";
    exec = "cryland-godot --editor";
    inherit icon;
    noDisplay = true;
    startupWMClass = "org.godotengine.Editor";
  };
in
symlinkJoin {
  name = "cryland-godot";
  paths = [
    command
    launcher
    editorWindow
  ];
  meta = {
    description = "Godot from the Cryland-Godot devenv, with launcher and icon";
    platforms = lib.platforms.linux;
    mainProgram = "cryland-godot";
  };
}
