# AppImage-приложения из GitHub Releases.
# Каждое — вход flake (flake.nix) с SHA256SUMS.txt последнего стабильного
# релиза (github.com/<repo>/releases/latest/download/SHA256SUMS.txt).
# `nix flake update` обновляет его в flake.lock → имя ассета (из него
# версия), sha256 и URL берутся из этого файла.
{
  pkgs,
  lib,
  inputs,
}:
let
  apps = {
    sculptforge = {
      repo = "islandmed/SculptForge";
      sums = inputs.sculptforge-release;
      # группа 1 — версия
      asset = "SculptForge-([0-9][^-]*)-x86_64\\.AppImage";
    };
    texturecraft = {
      repo = "storytold/texturecraft";
      sums = inputs.texturecraft-release;
      asset = "texturecraft-([0-9][^-]*)-linux-x86_64\\.AppImage";
    };
  };

  # Строки вида "<sha256>  <имя>" (или "<sha256> *<имя>").
  parseSums =
    file:
    lib.concatMap (
      line:
      let
        m = builtins.match "([0-9a-f]{64}) [ *](.+)" line;
      in
      lib.optional (m != null) {
        sha256 = builtins.elemAt m 0;
        name = builtins.elemAt m 1;
      }
    ) (lib.splitString "\n" (builtins.readFile file));

  mkApp =
    pname: a:
    let
      matches = lib.filter (x: builtins.match a.asset x.name != null) (parseSums a.sums);
      file =
        if matches == [ ] then
          throw "${pname}: в SHA256SUMS.txt последнего релиза нет ассета ${a.asset}"
        else
          builtins.head matches;
      version = builtins.head (builtins.match a.asset file.name);
      src = pkgs.fetchurl {
        url = "https://github.com/${a.repo}/releases/download/v${version}/${file.name}";
        inherit (file) sha256;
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
        homepage = "https://github.com/${a.repo}";
        platforms = [ "x86_64-linux" ];
        mainProgram = pname;
      };
    };
in
lib.mapAttrs mkApp apps
