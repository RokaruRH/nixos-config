RuleName = "Writing"

главные правила для Writing.

1. для отчета 5 ~ 10 слов на пункт. ["/home/rokaru/nixos-config/home/agents/rules/strict/reports.md"]

2. для кода меньше 200 строк.  
   отступы не считаются
   коментарий не должно быть - код пишется сразу легким для чтения человеком.
   также если код не поместится в 200 строк нужно упростить, облегчить, оптимизировать код.
   оптимизация кода = упрощение и UnSubDivide функций - сокращение символов.

3. для файлов и архитектуры - Keep Simple, Simplify Files Path.
   Keep Simple = всегда делать код простым и выбрать самый легкий путь к решению задач.
   SimpliFy Files Path = упрощение местоположений папок, файлов и документов в Архитектурном пространстве.
   пример - "
              сколько шагов больше 3 или 12?
              если ответ 3 то ты прально понял суть задачи.
              а сама суть заключается в том чтобы выбрать из путей файла самый короткий.
            "

4. для UI - не пиасть вспомогательные надписи указывающие на что то. тоже самое по отношению к иконкам в приложениях.
   на UI не должны быть видны лишние детали.

5. если проект большой - найти, создать закономерность в архитектуре и работать по этим закономерностям.


6. некогда не делать лишние подзадачи.
   аргументация в том что проект не закончится полноценно.
   решение задачи делать четкими и чтобы логично заканчивался за 1 завдачу.

ENG

Key rules for writing:

1. For reports: 5–10 words per point.

2. For code: Keep it under 200 lines (including comments; indentation does not count). 
If the code exceeds 200 lines, it must be simplified, streamlined, or optimized. 
Optimization here means simplification and "un-subdividing" functions—reducing the overall character count.

3. For files and architecture: Keep it simple; simplify file paths. 
"Keep it simple" means always prioritizing simplicity and choosing the most straightforward path to a solution. 
"Simplify file paths" means streamlining the organization of folders, files, and documents within the architectural structure. 
Example: "Which is greater, 3 steps or 12? If you answered 3, you’ve grasped the core of the task—which is to always choose the shortest path."

4. For UI: Avoid auxiliary labels that point to or describe elements; the same applies to icons. 
The UI should be free of unnecessary details.

5. For large projects: Identify or establish patterns within the architecture and work according to those patterns.

6. Never create unnecessary sub-tasks. 
Adding them risks preventing the project from ever reaching a proper, complete state. 
Ensure that solutions are clear and that each task concludes logically and definitively.

7. планирование
  пайплайн планирования должен быть таким.
    WebInfoSearch -> WebInfoCheck -> ReferencePlaning -> Finalizing -> отчет
    /home/rokaru/nixos-config/home/agents/rules/strict/planning.md
