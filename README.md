# Jedi-1.1

Карточки проектов команды (сводка по клиентам, контакты, команда клиента и выжимка из `client-card.md` репозитория `itagency-workspace`).

Файлы лежат в каталоге [`project-cards/`](./project-cards/).

Источник данных на диске: `Documents/komanda-1-1-project-cards` — при обновлении карточек скопируйте их сюда и сделайте коммит.

## Публикация на GitHub (репозиторий `Jedi-1.1`)

Локальный git уже инициализирован в этой папке (`main`, один коммит).

1. Авторизуйтесь в CLI: `gh auth login` (или задайте переменную `GH_TOKEN` с правом `repo`).
2. Создайте репозиторий и отправьте код, подставив **организацию или пользователя** вместо `OWNER`:

```bash
cd C:\Users\lacri\Documents\Jedi-1.1
gh repo create OWNER/Jedi-1.1 --private --source=. --remote=origin --push --description "Jedi 1.1 project cards"
```

Если репозиторий **уже создан** пустым на GitHub:

```bash
cd C:\Users\lacri\Documents\Jedi-1.1
git remote add origin https://github.com/OWNER/Jedi-1.1.git
git push -u origin main
```

Репозиторий `https://github.com/ITAtech-Pro/Jedi-1.1` с этой машины **не найден** (нет доступа или ещё не создан) — используйте актуальный `OWNER` и URL из настроек репозитория на GitHub.
