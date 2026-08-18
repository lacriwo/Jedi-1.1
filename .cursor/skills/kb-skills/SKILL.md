---
name: kb-skills
description: Подключить общую базу знаний itagency-workspace только для чтения — смотреть скиллы и файлы, ничего туда не писать. Использовать при работе с проектами по скиллам команды или когда нужна карточка клиента из базы знаний.
---

# База знаний: только чтение

Репозиторий `ITAtech-Pro/itagency-workspace` можно читать. Писать в него из этого пространства нельзя.

## Подключить

```bash
bash scripts/mount-kb-readonly.sh
```

- Клон: `.kb/itagency-workspace` (gitignore, `git push` отключён).
- Скиллы: `~/.cursor/skills/` (копия для Cursor, не коммитить).
- Дальше читать файлы из `.kb/itagency-workspace` и следовать найденным `SKILL.md`.

Если `gh repo view ITAtech-Pro/itagency-workspace` — 404, доступа нет. Работать в `Jedi-1.1` без клона; не пушить в базу знаний.

## После подключения

1. Искать скиллы и клиентские файлы в `.kb/itagency-workspace`.
2. Результаты и артефакты писать в этот репозиторий (`Jedi-1.1`).
3. Не делать `git add` / commit / push внутри `.kb/` и любого checkout `itagency-workspace`.
