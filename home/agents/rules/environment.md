## Окружение

### Железо
- CPU: AMD Ryzen 5 5600G — 6 ядер / 12 потоков, x86_64.
- GPU: только встроенная Radeon Vega (Cezanne), драйвер `amdgpu`, VRAM 512 МБ (выделяется из ОЗУ). Дискретной видеокарты и NVIDIA/CUDA нет.
- ОЗУ: 14 ГБ, swap 8.8 ГБ.
- Диск: SATA SSD 256 ГБ (Patriot P210), один раздел ext4 на `/`.
- Монитор: один, 1920×1080 @ 60 Гц.
- Ограничения: тяжёлые локальные LLM, CUDA и сборки, которым нужно много VRAM, здесь не потянут — так и говори, ищи лёгкие альтернативы. Следи за местом на диске (кэши, `/nix/store`).

### ОС
- NixOS unstable (26.11), KDE Plasma 6 на Wayland, звук через PipeWire (pulse/jack/alsa).
- Shell: Fish (starship, zoxide). Раскладка us/ru.
- Команды для пользователя — в синтаксисе Fish (`set -x VAR value`, не `export`; `and`/`or`, не `&&`/`||`).
- Пути FHS (`/usr/bin/...`) на NixOS не работают — не полагайся на них. `nix-ld` включён (пустой список библиотек).

### Конфигурация системы
- Flake: `~/nixos-config` (git). Хост `nixos`, home-manager как модуль NixOS. `/etc/nixos` — старый конфиг, не используется.
- Пакеты для всей системы — в `~/nixos-config/modules/*.nix` (`apps.nix` — программы, `gaming.nix` — Steam/Wine, `plasma.nix`, `core.nix`). Железо: `hosts/hardware-configuration.nix`.
- Дотфайлы — в `~/nixos-config/home/`, в `~` попадают симлинками через `mkOutOfStoreSymlink` (`home/main.nix`).
- Применить: `sudo nixos-rebuild switch --flake ~/nixos-config#nixos`. Sudo требует пароль — эту команду запускает пользователь сам.
- `allowUnfree = true`. Для unfree через `nix shell`/`nix profile`: `NIXPKGS_ALLOW_UNFREE=1 nix shell --impure nixpkgs#<pkg>`.
- Перед изменением конфига смотри `git status` в `~/nixos-config` и не трогай чужие незакоммиченные правки.

### Утилиты
- Есть: git, perl, devenv, lazygit, rg, fd, jq, bat, eza, dust, delta, fzf, zellij, btop, nixd, nixfmt, alacritty, zed (`zeditor`, он же `$EDITOR`).
- Нет: python3, node, gh, lspci (pciutils), htop. Готовая программа нужна разово → `nix shell nixpkgs#<pkg>`; нужны постоянно → предложи добавить в `modules/apps.nix`. Не `apt`/`pip install`/`npm -g`.
- **Зависимости кода — только через `devenv.nix`.** Python, node, компиляторы и их библиотеки: файл в корне проекта,
  запуск `devenv shell -- <команда>`. Нет файла → `devenv init` в корне проекта; есть → допиши в него нужное.
  Системный `python3` и `nix shell` для них не используй.
- **Разовый скрипт без проекта** — sh, `jq` или `perl`; правка текста — инструментом Edit. Без Python не обойтись →
  `devenv.nix` в отдельной временной папке, не в `~`.
- Прежде чем советовать утилиту, проверь `command -v`.
- Windows-софт: только через Steam + Proton (proton-ge, Experimental); системного Wine нет.

### Скриншоты
- Скриншоты (приложения, окна, превью) сохраняй в папку `Reference/` в корне текущего проекта; нет папки — создай.
  Не в `/tmp` и не в scratchpad: там они пропадают после перезагрузки.
- Имя файла — по смыслу (`terrain-pbr.png`, `map-biomes.png`), а не `shot1.png`.
