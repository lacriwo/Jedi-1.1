# Cloud Agent: запись только в Jedi-1.1

Этот агент привязан к `github.com/lacriwo/Jedi-1.1`. PR и push — только туда.

Общую базу знаний можно **смотреть**, нельзя в неё писать:

```bash
bash scripts/mount-kb-readonly.sh
```

После этого файлы и скиллы лежат в `.kb/itagency-workspace` (push отключён). Скиллы копируются в `~/.cursor/skills/` для вызова, исходники базы не коммитятся в этот репозиторий.

Нужен GitHub-доступ к `ITAtech-Pro/itagency-workspace` (в `.cursor/environment.json` указан `repositoryDependencies`). Если клона нет — не создавать writable checkout «на всякий случай».
