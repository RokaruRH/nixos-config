# Локальные приложения (pkgs/local-apps). Включение в конфиге:
#   localApps.ownRealEngine.enable = true;
#   localApps.crylandGodot.enable = true;
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.localApps;
  apps = import ../pkgs/local-apps { inherit pkgs; };
in
{
  options.localApps.ownRealEngine = {
    enable = lib.mkEnableOption "Unreal Engine из локального каталога (команды ownrealengine*)";
    engineDir = lib.mkOption {
      type = lib.types.str;
      default = "/home/rokaru/Apps/Engine For Games/Unreal Engine";
      description = "Каталог, в котором лежит Engine/.";
    };
  };

  options.localApps.crylandGodot = {
    enable = lib.mkEnableOption "Godot Cryland: ярлык и команда cryland-godot (Godot из devenv)";
    repoDir = lib.mkOption {
      type = lib.types.str;
      default = "/home/rokaru/Apps/Game_Engines/Cryland-Godot";
      description = "Репозиторий Cryland-Godot с devenv.nix и Art/cryland-godot.svg.";
    };
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.ownRealEngine.enable {
      environment.systemPackages = [
        (apps.ownRealEngine.override { inherit (cfg.ownRealEngine) engineDir; })
      ];
    })
    (lib.mkIf cfg.crylandGodot.enable {
      environment.systemPackages = [
        (apps.crylandGodot.override { inherit (cfg.crylandGodot) repoDir; })
      ];
    })
  ];
}
