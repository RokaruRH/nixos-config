# Локальные приложения (pkgs/local-apps). Включение в конфиге:
#   localApps.ownRealEngine.enable = true;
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

  config = lib.mkIf cfg.ownRealEngine.enable {
    environment.systemPackages = [
      (apps.ownRealEngine.override { inherit (cfg.ownRealEngine) engineDir; })
    ];
  };
}
