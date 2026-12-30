---
name: Middle
description: Use ONLY when the user types /Middle. Sets the report format to Middle — up to 10 words per item, main point plus extra information.
argument-hint: "[задача]"
disable-model-invocation: true
---

# Формат отчёта: Middle

Задача: $ARGUMENTS

- Лимит: до 10 слов на пункт
- Содержание: среднее описание: главное и дополнительная информация
- Задача указана → выполни её, отчёт — в этом формате
- Задачи нет → перепиши последний отчёт в этом формате; отчёта ещё не было → одной строкой подтверди формат
- Формат действует до конца сессии или до другой команды формата
- Остальное — по разделу «Формат отчётов» из правил
