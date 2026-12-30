---
name: Short
description: Use ONLY when the user types /Short. Sets the report format to Short — up to 5 words per item, only the main point.
argument-hint: "[задача]"
disable-model-invocation: true
---

# Формат отчёта: Short

Задача: $ARGUMENTS

- Лимит: до 5 слов на пункт
- Содержание: короткое описание, только главное
- Задача указана → выполни её, отчёт — в этом формате
- Задачи нет → перепиши последний отчёт в этом формате; отчёта ещё не было → одной строкой подтверди формат
- Формат действует до конца сессии или до другой команды формата
- Остальное — по разделу «Формат отчётов» из правил
