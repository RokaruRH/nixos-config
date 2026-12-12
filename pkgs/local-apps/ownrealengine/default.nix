# Unreal Engine, установленный вне /nix/store (49 ГБ в store не копируем).
# Пакет даёт FHS-окружение с библиотеками, которых ждут бинарники движка
# (собраны под Rocky/Ubuntu: /bin/bash, /usr/lib, apt-зависимости), и команды:
#   ownrealengine        — редактор (UnrealEditor)
#   ownrealengine-cmd    — редактор без окна (UnrealEditor-Cmd)
#   ownrealengine-build  — UnrealBuildTool (Build.sh)
#   ownrealengine-uat    — AutomationTool (RunUAT.sh), упаковка игры
#   ownrealengine-shell  — bash внутри окружения, cwd = каталог движка
# Другой каталог движка: аргумент engineDir или переменная OWNREALENGINE_ROOT.
{
  lib,
  buildFHSEnv,
  writeShellScript,
  writeShellScriptBin,
  writeTextDir,
  makeDesktopItem,
  symlinkJoin,
  engineDir ? "/home/rokaru/Apps/Engine For Games/Unreal Engine",
}:
let
  # Акцессор «Visual Studio Code» в редакторе вызывает
  # `code <проект.code-workspace> [-g файл:строка:колонка]` — переводим в Zed.
  zedAsCode = writeShellScriptBin "code" ''
    args=()
    for a in "$@"; do
      case "$a" in
        -g|--goto) ;;
        *.code-workspace) args+=("$(dirname "$a")") ;;
        *) args+=("$a") ;;
      esac
    done
    exec env -u LD_LIBRARY_PATH zeditor "''${args[@]}"
  '';

  fhs = buildFHSEnv {
    name = "ownrealengine-fhs";

    targetPkgs =
      pkgs: with pkgs; [
        zedAsCode

        # графика и окна (SDL3 грузит их через dlopen)
        vulkan-loader
        libGL
        libGLU
        libgbm
        libdrm
        wayland
        libdecor
        libxkbcommon
        libx11
        libxext
        libxcursor
        libxi
        libxrandr
        libxinerama
        libxscrnsaver
        libxcomposite
        libxdamage
        libxfixes
        libxrender
        libxtst
        libxcb
        libxkbfile

        # звук
        alsa-lib
        libpulseaudio
        pipewire

        # встроенный браузер (CEF) и общие библиотеки
        nss
        nspr
        atk
        at-spi2-atk
        at-spi2-core
        cairo
        pango
        gdk-pixbuf
        gtk3
        glib
        dbus
        cups
        expat
        fontconfig
        freetype
        libuuid
        udev

        # dotnet (UnrealBuildTool, AutomationTool) и сжатие
        stdenv.cc.cc.lib
        icu
        openssl
        krb5
        lttng-ust
        zlib
        bzip2
        xz
        lz4
        zstd
        sqlite

        # утилиты, которые вызывают скрипты и редактор
        git
        which
        xdg-utils
        xdg-user-dirs
      ];

    runScript = writeShellScript "ownrealengine-run" ''
      root="''${OWNREALENGINE_ROOT:-${engineDir}}"
      if [ ! -d "$root/Engine" ]; then
        echo "ownrealengine: каталог движка не найден: $root" >&2
        echo "Укажите его в OWNREALENGINE_ROOT или в localApps.ownRealEngine.engineDir." >&2
        exit 1
      fi
      export OWNREALENGINE_ROOT="$root"
      # Нативный Wayland-бэкенд SDL в редакторе глючит с кликами; по умолчанию XWayland.
      export SDL_VIDEO_DRIVER="''${SDL_VIDEO_DRIVER:-x11}"
      tool="$1"
      shift
      if [ "$tool" = shell ]; then
        cd "$root" && exec bash "$@"
      fi
      # Движок ищет относительный путь к .uproject от своего каталога, а не от cwd.
      args=()
      for a in "$@"; do
        case "$a" in
          -project=*.uproject)
            [ -f "''${a#-project=}" ] && a="-project=$(realpath "''${a#-project=}")" ;;
          *.uproject)
            [ -f "$a" ] && a="$(realpath "$a")" ;;
        esac
        args+=("$a")
      done
      exec "$root/$tool" "''${args[@]}"
    '';
  };

  command = name: tool: writeShellScriptBin name ''exec ${fhs}/bin/ownrealengine-fhs ${tool} "$@"'';

  desktopItem = makeDesktopItem {
    name = "ownrealengine";
    desktopName = "Unreal Engine";
    genericName = "Game Engine";
    exec = "ownrealengine %f";
    icon = "${engineDir}/Engine/Source/Runtime/Launch/Resources/Linux/UnrealEngine.png";
    categories = [ "Development" ];
    mimeTypes = [ "application/x-uproject" ];
    startupWMClass = "UnrealEditor";
  };

  mimeType = writeTextDir "share/mime/packages/ownrealengine.xml" ''
    <?xml version="1.0" encoding="UTF-8"?>
    <mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
      <mime-type type="application/x-uproject">
        <comment>Unreal Engine project</comment>
        <glob pattern="*.uproject"/>
      </mime-type>
    </mime-info>
  '';
in
symlinkJoin {
  name = "ownrealengine";
  paths = [
    (command "ownrealengine" "Engine/Binaries/Linux/UnrealEditor")
    (command "ownrealengine-cmd" "Engine/Binaries/Linux/UnrealEditor-Cmd")
    (command "ownrealengine-build" "Engine/Build/BatchFiles/Linux/Build.sh")
    (command "ownrealengine-uat" "Engine/Build/BatchFiles/RunUAT.sh")
    (command "ownrealengine-shell" "shell")
    desktopItem
    mimeType
  ];
  passthru = { inherit fhs; };
  meta = {
    description = "FHS-обёртка для локально установленного Unreal Engine";
    platforms = [ "x86_64-linux" ];
    mainProgram = "ownrealengine";
  };
}
