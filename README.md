# Foodgram — стартовый репозиторий

Парный объёмный проект. Вы пишете **только бэкенд**. Папку `frontend/` **не редактируйте**.

Проект проверяют автотесты на платформе. Основной ориентир — спецификация в `docs/` и коллекция в `postman_collection/`. Прогоните коллекцию до сдачи.

## Что внутри

| Папка / файл | Назначение |
|---|---|
| `frontend/` | SPA (React). Не трогать |
| `docs/` | Спецификация API |
| `data/` | Ингредиенты и теги (JSON/CSV) — загрузить в базу |
| `backend/` | Сюда Django-проект. Сейчас `.gitkeep`, `requirements.example.txt`, образцы `Dockerfile.example` и `entrypoint.example.sh` |
| `infra/` | Dockerfile и nginx; в compose сервис называется `gateway` |
| `postman_collection/` | Коллекция запросов; автотесты закрывают почти те же сценарии |
| `TASKS.md` | Канбан, если нет GitHub Projects |
| `docker-compose.preview.yml` | Превью UI + docs без бэкенда |
| `docker-compose.yml` | Полный стек: gateway, db, backend, frontend — **не переписывайте** без нужды |

## Быстрый старт (превью UI)

```bash
docker compose -f docker-compose.preview.yml up --build
```

Откройте http://localhost:8080 и http://localhost:8080/api/docs/ (редирект на `redoc.html`).

Запросы к `/api/` (кроме документации) без бэкенда отвечают **502** — так и задумано.

## Полный стек (когда бэкенд готов)

Скопируйте `backend/Dockerfile.example` → `backend/Dockerfile` и `backend/entrypoint.example.sh` → `backend/entrypoint.sh`. В `entrypoint.sh` укажите имя вашего WSGI-модуля. В `settings.py` задайте `MEDIA_ROOT = BASE_DIR / 'media'` — в compose этот каталог смонтирован как volume.

Корневой `docker-compose.yml` и `infra/nginx.conf` уже согласованы с фронтом. Меняйте их только если понимаете, зачем.

В compose каталог `data/` смонтирован в контейнер бэкенда как `/data`. Команда загрузки справочников ищет CSV именно там:

```bash
docker compose exec backend python manage.py load_ingredients
docker compose exec backend python manage.py createsuperuser
```

Образец Dockerfile уже содержит нормализацию CRLF для `entrypoint.sh` (на Windows иначе `set -e` падает в Linux-контейнере).

В `infra/nginx.conf` статика SPA и админки разведены: `/static/` → фронт, `/static/admin/` → Django. Не объединяйте их в один каталог.

## Стек бэкенда

- Python 3.14
- Django **5.2.16**
- DRF, Djoser (**Token**, не JWT), вход по email
- Пагинация `page` + `limit`, по умолчанию 6
- Pillow, Gunicorn, PostgreSQL 16

Пины — в `backend/requirements.example.txt`.

## Кто за что

- **Напарник A** — люди и списки: токен, аватар, подписки, избранное, список покупок, админка пользователей
- **Напарник B** — карточка рецепта: теги и ингредиенты в API, CRUD блюда, фильтры, короткие ссылки, админка рецептов
- **Вместе** — каркас, модель пользователя, справочники и загрузка `data/`; деплой — когда локально работают вход и список рецептов

Git: ветка `develop`, фичи `feat/a-…` / `feat/b-…`, вливать через pull request. Подробности — в уроках спринта.

## Деплой

Канон спринта «Управление проектом на удалённом сервере»: **не** обязательный Docker Hub. Сборка на учебной ВМ или GHCR. Зеркала registry — как в том спринте.
