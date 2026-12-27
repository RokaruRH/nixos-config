# Techno Player — плеер винилов (WAV, MP3) из репозитория Techno-Studio-Lite, ветка Feature.
# Собирается только его пакет (-p techno-player); ярлык и иконка лежат в Player/assets/.
{
  lib,
  rustPlatform,
  pkg-config,
  alsa-lib,
  wayland,
  libxkbcommon,
  libx11,
  libxcursor,
  libxrandr,
  libxi,
  libxext,
  src,
}:
let
  # winit и softbuffer подгружают их через dlopen во время запуска.
  runtimeLibs = [
    alsa-lib
    wayland
    libxkbcommon
    libx11
    libxcursor
    libxrandr
    libxi
    libxext
  ];
in
rustPlatform.buildRustPackage {
  pname = "techno-player";
  version = "0.1.0";
  inherit src;

  cargoLock.lockFile = "${src}/Cargo.lock";
  cargoBuildFlags = [
    "-p"
    "techno-player"
  ];
  # Кнопка UPDATE пересобирает плеер отсюда (Player/update.sh → Player/bin) и перезапускается в новый бинарник.
  env.TECHNO_PLAYER_SOURCE = "/home/rokaru/Apps/Calipso/Techno-Studio-Lite/Player";

  # Тесты проекта идут в его репозитории (cargo test --workspace).
  doCheck = false;

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ alsa-lib ];

  postInstall = ''
    install -Dm644 Player/assets/techno-player.desktop $out/share/applications/techno-player.desktop
    install -Dm644 Player/assets/icon.png $out/share/icons/hicolor/256x256/apps/techno-player.png
  '';

  postFixup = ''
    patchelf --add-rpath "${lib.makeLibraryPath runtimeLibs}" $out/bin/techno-player
  '';

  meta = {
    description = "Music player: WAV and MP3 tracks as vinyl records";
    license = lib.licenses.gpl3Plus;
    mainProgram = "techno-player";
    platforms = lib.platforms.linux;
  };
}
