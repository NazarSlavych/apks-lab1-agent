---
name: github-actions
description: Створює мінімальний GitHub Actions workflow для Windows, Linux і macOS.
---

# github-actions

## Коли застосовувати

Застосовуй під час створення чи підтримки CI для Python Hello World у GitHub Actions.

## Вхідні дані

- Репозиторій з `ci.sh` та `ci.bat`.
- GitHub Actions і вимоги з `.github/agents/build-engineer.agent.md`.
- Відомості про наявні workflow, які потрібно зберегти або узгодити.

## Результат

Створи `.github/workflows/ci.yml` з такими властивостями:

- Тригери `push` і `pull_request` для гілок `develop` та `master`.
- Один job із матрицею `ubuntu-latest`, `windows-latest`, `macos-latest`.
- Налаштування Python через `actions/setup-python`.
- Мінімальні дозволи: `permissions: contents: read`.
- Логіка workflow лише готує Python, викликає `ci.sh` на Linux/macOS або `ci.bat` на Windows (для Windows явно вкажи `shell: cmd`) і завантажує artifacts.
- Після успішної збірки зберігай доступні результати з `build/` через GitHub Actions artifact action.
- Не використовуй секрети, токени чи додаткові дозволи.

Не дублюй у YAML установлення залежностей, pytest, PyInstaller або smoke-тест: ця логіка належить `ci.sh`/`ci.bat`.

## Перевірка

- Перевір синтаксис YAML і правильність `on`, `permissions`, matrix та умов ОС.
- Переконайся, що Windows крок виконується у `cmd`, а інші платформи запускають shell-скрипт.
- Переконайся, що workflow не містить секретів та логіки збірки.
- Перевір, що завантаження artifacts використовує шлях `build/` і не вимагає artifacts до їх створення.

## Ідемпотентність

Прочитай наявний workflow перед редагуванням. Якщо він уже відповідає контракту — залиш без змін. Не додавай повторних тригерів, job-ів чи кроків; зберігай інші сумісні workflow у репозиторії.

## Приклад

`/create-actions` створює один workflow job із трьома платформами. Для Windows крок викликає `ci.bat` у `cmd`, для Ubuntu і macOS — `ci.sh`.

## Типовий сценарій помилки

Якщо сценарій CI відсутній, не копіюй його логіку в workflow. Повідом про відсутній `ci.sh` або `ci.bat`, зупини створення workflow, якщо його виклик неможливо визначити, і запропонуй спершу виконати `/create-build`.
