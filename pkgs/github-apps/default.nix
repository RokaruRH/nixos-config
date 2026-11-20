# AppImage-приложения из GitHub Releases.
# Каждое — вход flake (flake.nix) с JSON последнего стабильного релиза
# (api.github.com/.../releases/latest: без draft и prerelease).
# `nix flake update` обновляет этот JSON в flake.lock → новая версия,
# URL и sha256 (поле digest ассета) берутся из него.
{
  pkgs,
  lib,
  inputs,
}:
let
  apps = {
    sculptforge = {
      release = inputs.sculptforge-release;
      asset = "SculptForge-.*-x86_64\\.AppImage";
    };
    texturecraft = {
      release = inputs.texturecraft-release;
      asset = "texturecraft-.*-linux-x86_64\\.AppImage";
    };
  };

  mkApp =
    pname: a:
    let
      rel = lib.importJSON a.release;
      matches = lib.filter (x: builtins.match a.asset x.name != null) rel.assets;
      file =
        if matches == [ ] then
          throw "${pname}: в релизе ${rel.tag_name} нет ассета ${a.asset}"
        else
          builtins.head matches;
      version = lib.removePrefix "v" rel.tag_name;
      src = pkgs.fetchurl {
        url = file.browser_download_url;
        sha256 = lib.removePrefix "sha256:" file.digest;
      };
      contents = pkgs.appimageTools.extract { inherit pname version src; };
    in
    pkgs.appimageTools.wrapType2 {
      inherit pname version src;

      # .desktop и иконки из AppImage; Exec= → обёртка из /nix/store
      extraInstallCommands = ''
        install -Dm644 -t $out/share/applications ${contents}/*.desktop
        sed -i -E 's|^Exec=[^ ]+|Exec=${pname}|' $out/share/applications/*.desktop
        if [ -d ${contents}/usr/share/icons ]; then
          cp -r ${contents}/usr/share/icons $out/share/
        fi
      '';

      meta = {
        homepage = rel.html_url;
        platforms = [ "x86_64-linux" ];
        mainProgram = pname;
      };
    };
in
lib.mapAttrs mkApp apps
