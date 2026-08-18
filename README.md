# Jedi-1.1

Рабочее пространство команды 1.1: карточки проектов и проектная работа.

Карточки лежат в [`project-cards/`](./project-cards/). Источник на диске: `Documents/komanda-1-1-project-cards` — при обновлении скопируйте их сюда и сделайте коммит.

## База знаний: только чтение

Общий воркспейс `ITAtech-Pro/itagency-workspace` можно **смотреть** (скиллы, карточки клиентов, любые файлы). Из этого пространства в него **ничего не писать**: ни файлы, ни коммиты, ни PR.

Подключить копию только для чтения:

```bash
bash scripts/mount-kb-readonly.sh
```

Клон попадает в `.kb/itagency-workspace` (в git не входит, push отключён). Скиллы копируются в `~/.cursor/skills/`.

Для Cloud Agent в `.cursor/environment.json` указан `repositoryDependencies` на эту базу — иначе у агента не будет GitHub-токена на чтение.

## Удалённый репозиторий

**Владелец:** [lacriwo](https://github.com/lacriwo)  
**URL:** https://github.com/lacriwo/Jedi-1.1

Если `origin` ещё не настроен:

```powershell
cd C:\Users\lacri\Documents\Jedi-1.1
git remote add origin https://github.com/lacriwo/Jedi-1.1.git
git push -u origin main
```

Если `origin` уже указывал на другой URL:

```powershell
git remote set-url origin https://github.com/lacriwo/Jedi-1.1.git
git push -u origin main
```
