# Лабораторна робота №1

**Дисципліна:** «Автоматизоване проєктування комп'ютерних систем»  
**Заклад:** Національний університет «Львівська політехніка»  
**Група:** КІ-406  
**Автор:** Славич Назар  
**Номер у списку:** 20  
**Варіант:** Python; venv і скрипт запуску; pytest; CI на Windows, Linux і macOS.

## Призначення

Репозиторій містить AI-агента GitHub Copilot та кросплатформний Python-застосунок Hello World. Пакет `hello_app` надає `add(a, b)` і `greet(name)`, а також запускається як модуль Python.

## Як запустити агента

Відкрийте репозиторій у VS Code, перейдіть до GitHub Copilot Chat та виберіть агента **build-engineer**. Команди запускаються вручну з чату:

- `/git-init` — ініціалізувати Git, якщо потрібно;
- `/create-project` — створити каркас Python-застосунку;
- `/create-build` — додати тести, збірку та сценарії запуску;
- `/create-actions` — налаштувати GitHub Actions;
- `/check` — виконати read-only перевірку;
- `/init` — виконати весь процес послідовно.

`/init` перевіряє передумови, запускає ці кроки по черзі, зупиняється на першій помилці та після успішної перевірки оновлює документацію. Команда не робить commit або push.

## Як запустити проєкт

На Windows відкрийте `cmd` у корені репозиторію:

```bat
python -m venv .venv
.venv\Scripts\activate
python -m pip install -r requirements-dev.txt
run.bat
```

Для повної перевірки тестів, збірки та smoke-тесту на Windows:

```bat
ci.bat
```

На Linux/macOS використовуйте `bash run.sh` для запуску або `bash ci.sh` для тестів і збірки. Сценарії CI створюють `.venv`, запускають pytest, збирають executable через PyInstaller і виконують smoke-тест.

## Перевірки

Запустити лише обов'язковий тест додавання:

```bat
.venv\Scripts\python.exe -m pytest -k test_BasicAddition
```

GitHub Actions виконує CI на Ubuntu, Windows і macOS.
