{ ... }:
{
  imports = [
    ../modules/core.nix
    ../modules/networking.nix
    ../modules/users.nix
    ../modules/plasma.nix
    ../modules/gaming.nix
    ../modules/fonts.nix
    ../modules/apps.nix
    ../modules/optfine.nix
    ../modules/github-apps.nix
    ../modules/local-apps.nix
    ../modules/player.nix

    ./hardware-configuration.nix
  ];

  localApps.ownRealEngine.enable = true;
  localApps.crylandGodot.enable = true;
}
