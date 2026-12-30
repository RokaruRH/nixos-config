---
name: engine-docs
description: Use before answering or writing code about Vulkan (graphics API, pipelines, render passes, swapchain, SPIR-V/GLSL shaders, extensions, Vulkan-Hpp), Godot Engine (GDScript, nodes, scenes, shaders, rendering, GDExtension, export) or Unreal Engine (C++ API, Blueprints, Niagara, materials, rendering, build tools). Gives the verified Context7 library IDs for their official documentation so the lookup goes straight to the right source. Use even when the answer seems known; never answer from memory.
---

# Документация Vulkan, Godot, Unreal через Context7

Вопрос или код про Vulkan, Godot или Unreal → сначала документация через Context7 (MCP-сервер `context7`), потом ответ. Память модели — не источник.

Общий порядок работы с Context7 и приоритет источников — в скиле `context7-mcp`; здесь только то, что относится к этим трём темам.

## ID библиотек

Проверены запросом `resolve-library-id` 2026-12-21. С готовым ID шаг `resolve-library-id` пропускается, сразу `query-docs`.

| Тема | Что спрашивают | ID |
|---|---|---|
| Vulkan | точное поведение, структуры, функции, расширения (спецификация) | `/khronosgroup/vulkan-docs` |
| Vulkan | как устроено, лучшие практики, обзор концепций | `/khronosgroup/vulkan-guide` |
| Vulkan | C++-обёртка `vulkan.hpp`, RAII-типы | `/khronosgroup/vulkan-hpp` |
| Godot | руководство и справочник классов, стабильная версия | `/websites/godotengine_en_stable` |
| Godot | то же из репозитория документации | `/godotengine/godot-docs` |
| Unreal | руководство, C++ и Blueprints, Niagara, материалы | `/websites/dev_epicgames_unreal-engine` |
| Unreal | Python API редактора | `/websites/dev_epicgames_en-us_unreal-engine_python-api` |

- ID не отвечает или выдача пустая → `resolve-library-id` заново, бери официальный источник (Khronos, godotengine, Epic), не форк и не пересказ
- `/vblanco20-1/vulkan-guide` — неофициальный учебник: годится как подсказка, факт подтверждай по `/khronosgroup/vulkan-docs`
- Другой движок или библиотека → скил `context7-mcp`

## Порядок

1. Узнай версию у пользователя на машине, а не из памяти: версия движка в проекте (`project.godot`, `.uproject`), `vulkaninfo --summary` для драйвера и версии Vulkan. Команды нет → `command -v`, затем `nix shell nixpkgs#<pkg>`
2. `query-docs` с ID из таблицы. Запрос — один конкретный вопрос на английском, терминами движка: `How to create a graphics pipeline with dynamic rendering`, а не `vulkan pipeline`
3. Вопрос из двух тем (например, шейдер в Godot и как это ложится на Vulkan) → два запроса, по одному на тему
4. Версия названа или установлена → передай её в `version`; Context7 скажет, какую версию отдал
5. Выдача не отвечает на вопрос → переформулируй один раз; снова пусто → официальный сайт напрямую через скил `web-research`
6. Не больше трёх вызовов Context7 на один вопрос

## Особенности

- **Vulkan.** Спецификация отвечает «что допустимо», Guide — «как принято». Для кода нужны оба: сначала Guide, спорное сверяй со спецификацией. Расширение → проверь, есть ли оно на этой машине (`vulkaninfo`): встроенная Radeon Vega поддерживает не всё
- **Godot.** Документация `stable` относится к последнему стабильному выпуску; у пользователя может стоять другой — сверь версию. API между 3.x и 4.x несовместим
- **Unreal.** Документация Epic не всегда привязана к версии движка: Context7 помечает, если версия не подтверждена. Поведение, которое зависит от версии, сверяй с исходниками установленного движка

## Ответ

- Ссылка на исходную страницу документации из выдачи, а не на Context7
- Версия документации ≠ установленной → скажи об этом
- Документация расходится с локальной проверкой → прав локальный результат; покажи оба
- Подтвердить нечем → «не проверено» и почему
