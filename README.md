<p align="center">
  <a href="https://flaskbb.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flaskbb/flaskbb/master/docs/_static/logo-full-dark.svg">
      <img src="https://raw.githubusercontent.com/flaskbb/flaskbb/master/docs/_static/logo-full-light.svg" alt="FlaskBB" height="72">
    </picture>
  </a>
</p>

<p align="center">
  <strong>A classic forum software in Python using Flask.</strong>
</p>

<p align="center">
  <a href="https://github.com/flaskbb/flaskbb/actions/workflows/tests.yml"><img src="https://github.com/flaskbb/flaskbb/actions/workflows/tests.yml/badge.svg" alt="Build Status"></a>
  <a href="https://codecov.io/gh/flaskbb/flaskbb"><img src="https://codecov.io/gh/flaskbb/flaskbb/branch/master/graph/badge.svg" alt="Coverage"></a>
  <a href="https://pypi.org/project/FlaskBB/"><img src="https://img.shields.io/pypi/v/flaskbb.svg" alt="PyPI"></a>
  <a href="https://pypi.org/project/FlaskBB/"><img src="https://img.shields.io/pypi/pyversions/flaskbb.svg" alt="Python Versions"></a>
  <a href="https://github.com/flaskbb/flaskbb/blob/master/LICENSE"><img src="https://img.shields.io/badge/license-BSD--3--Clause-blue.svg" alt="License"></a>
  <a href="https://matrix.to/#/#flaskbb:matrix.org"><img src="https://img.shields.io/badge/[matrix]-%23flaskbb%3Amatrix.org-blue" alt="Matrix"></a>
</p>

<p align="center">
  <a href="https://flaskbb.com">Website</a> -
  <a href="https://flaskbb.readthedocs.io">Documentation</a> -
  <a href="https://github.com/flaskbb/flaskbb/blob/master/CHANGES.md">Changelog</a> -
  <a href="https://github.com/flaskbb/flaskbb/issues">Issues</a>
</p>

---

FlaskBB is a forum software written in Python on top of the
[Flask](https://flask.palletsprojects.com) web framework. It aims to be a
classic message board with a modern look, and to stay small enough that it is
easy to host, theme and extend.

<p align="center">
  <img src="https://raw.githubusercontent.com/flaskbb/flaskbb/master/docs/_static/index.webp" alt="FlaskBB forum index with the Aurora theme" width="800">
</p>


## Features

- **Forums, topics and posts** with categories, unread tracking and a topic tracker
- **Markdown** posts with syntax highlighting, emoji and an editor toolbar
- **Attachments and avatars** that users can upload and admins can manage
- **Full-text search** for PostgreSQL and SQLite, extendable through plugins
- **Group based permissions** and per-forum moderators
- **Admin panel** for users, groups, forums, reports, plugins and settings
- **Plugin system** built on [pluggy](https://pluggy.readthedocs.io), the library behind pytest's plugins
- **Themeable**, ships with the Aurora theme in a light and a dark variant
- **Command line interface** for installing, serving and managing users, groups and plugins
- **i18n** with translations for more than a dozen languages


## Quick start

### Running with Docker

Release images are published to the GitHub Container Registry for
linux/amd64 and linux/arm64:

```bash
docker pull ghcr.io/flaskbb/flaskbb:latest
```

The repository contains a complete release stack with PostgreSQL, Valkey,
a Celery worker and gunicorn:

```bash
git clone https://github.com/flaskbb/flaskbb.git
cd flaskbb
cp docker/.env.example docker/.env
```

Set `SECRET_KEY`, `POSTGRES_PASSWORD` and the `ADMIN_*` variables in
`docker/.env`, then start it:

```bash
docker compose -f docker/docker-compose.yaml up -d
```

The forum is served on [localhost:8000](http://localhost:8000). See the
[release guide](docker/README.md) for configuration and reverse proxy setup,
or the [development guide](docker/DEVELOPMENT.md) to run from this checkout.

### Running from source

FlaskBB requires Python 3.12 or newer and uses [uv](https://docs.astral.sh/uv/)
to manage its environment.

```bash
git clone https://github.com/flaskbb/flaskbb.git
cd flaskbb
make devconfig
make install
make run
```

`make install` asks for the administrator's username, email and password.
Afterwards visit [localhost:5000](http://localhost:5000).

For a production setup with gunicorn, a reverse proxy, Redis and Celery,
follow the [deployment guide](https://flaskbb.readthedocs.io/en/latest/production/deployment.html).


## Plugins

Plugins are regular Python packages that are discovered through entry points.
Newly installed plugins are disabled until they are enabled in the admin panel
or with the CLI:

```bash
uv pip install flaskbb-plugin-like
uv run flaskbb plugins install like
uv run flaskbb plugins enable like
```

Browse available plugins and themes in the
[extension registry](https://flaskbb.com/registry/).

To write your own, start with the
[plugin development guide](https://flaskbb.readthedocs.io/en/latest/development/plugin/index.html)
or generate a skeleton with
[cookiecutter-flaskbb-plugin](https://github.com/sh4nks/cookiecutter-flaskbb-plugin).
Themes can be scaffolded the same way with
[cookiecutter-flaskbb-theme](https://github.com/sh4nks/cookiecutter-flaskbb-theme).


## Community

- Ask questions and discuss development in the [#flaskbb:matrix.org](https://matrix.to/#/#flaskbb:matrix.org) chat
- Report bugs and request features in the [issue tracker](https://github.com/flaskbb/flaskbb/issues)


## Contributing

Contributions of any size are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md)
before opening a pull request. The short version:

```bash
uv sync
make test
make format
```

Translations are managed on [Weblate](https://hosted.weblate.org/projects/flaskbb/). See the
[localization guide](https://flaskbb.readthedocs.io/en/latest/development/localization.html)
for adding a new language.


## License

FlaskBB is licensed under the [BSD 3-Clause License](LICENSE). Code adapted
from other projects is listed in [NOTICE](NOTICE), and the people behind
FlaskBB are listed in [AUTHORS](AUTHORS).



---

## Синхронизация с исходным репозиторием

Исходный проект: https://github.com/flaskbb/flaskbb

Для получения обновлений оригинального проекта используется удалённый репозиторий upstream.

### Проверка подключённых репозиториев

```bash
git remote -v
```

### Получение обновлений

```bash
git fetch upstream
```

### Обновление основной ветки

```bash
git switch main
git merge upstream/main
```

### Отправка обновлений в собственный репозиторий

```bash
git push origin main
```

Перед синхронизацией необходимо убедиться в отсутствии незакоммиченных изменений и проверить совместимость обновлений с выполненными изменениями команды.

## Функциональные требования

| ID | Краткая формулировка | Приоритет | Состояние |
|---|---|---|---|
| FR-1 | Регистрация учётной записи пользователя | Обязательно | Уже есть |
| FR-2 | Аутентификация и выход пользователя | Обязательно | Уже есть |
| FR-3 | Просмотр категорий, форумов и тем | Обязательно | Уже есть |
| FR-4 | Создание и редактирование тем | Обязательно | Уже есть |
| FR-5 | Публикация и редактирование сообщений | Обязательно | Уже есть |
| FR-6 | Поиск пользователей, тем и сообщений | Желательно | Уже есть |
| FR-7 | Управление профилем пользователя | Желательно | Уже есть |
| FR-8 | Модерация содержимого форума | Обязательно | Уже есть |

Подробные формулировки, критерии выполнения и нефункциональные требования приведены в docs/01-requirements.md.

## Сводная таблица проверки обязательных требований

| Требование и сценарий | Исходные данные и действие | Ожидаемый результат | Фактический результат |
| :--- | :--- | :--- | :--- |
| FR-1 / US-1 | Гость открывает страницу регистрации, вводит валидные username, email и password, отправляет форму | Учётная запись создаётся, выполняется вход или переход на главную страницу | Учётная запись создана, выполнен переход на главную страницу / вход в систему |
| FR-2 / US-2 | Зарегистрированный пользователь вводит логин/email и пароль на форме входа, затем нажимает выход | После входа доступны функции роли, после выхода сессия завершается | Выполнен вход в учётную запись (отображается профиль пользователя), после выхода сессия завершена, главная страница открыта |
| FR-3 / US-3 | Гость или пользователь открывает главную страницу и переходит в категорию, форум и тему | Отображаются доступные категории, форумы, темы и сообщения | Главная страница, разделы/форумы и темы отображаются корректно |
| FR-4 / US-4 (успех) | Авторизованный пользователь отправляет POST на `/<forum.id>-<forum.slug>/topic/new` с валидными `title` и `content` | HTTP 302 (редирект на тему, 200 при `follow_redirects=True`), тема создана в БД | `test_create_topic_success` — PASSED (в контейнере `tests`: 1 passed) |
| FR-4 / US-4 (ошибка) | Авторизованный пользователь отправляет POST на `/<forum.id>-<forum.slug>/topic/new` с пустым `title` и заполненным `content` | HTTP 200, ошибка валидации формы, тема не создаётся в БД | `test_create_topic_validation_error` — PASSED (в контейнере `tests`: 1 passed) |
| FR-5 / US-5 | Авторизованный пользователь публикует/редактирует сообщение в теме с непустым текстом | Сообщение сохраняется и отображается в теме | Сообщение добавлено в тему и отображается на странице обсуждения |
| FR-8 / US-8 | Модератор или администратор выполняет действие модерации над темой или сообщением | Состояние/видимость темы или сообщения меняется согласно правам роли | Действие модерации выполнено под учётной записью с правами модератора/администратора, состояние темы/сообщения обновилось |

## Запуск в Docker Compose (ЛР6)

### Требуемые настройки
Перед первым запуском приложения в штатном режиме требуется наличие конфигурации `flaskbb.cfg` и базы данных SQLite (`flaskbb.sqlite` в `/app/instance`, сохраняется в томе Docker). При первом запуске контейнера `app` скрипт `scripts/docker-entrypoint.sh` автоматически создаёт конфигурацию и инициализирует базу данных.

### Однократный запуск автотестов

```bash
docker compose run --build --rm -T tests
```

### Штатный запуск веб-приложения

```bash
docker compose up --build app
```