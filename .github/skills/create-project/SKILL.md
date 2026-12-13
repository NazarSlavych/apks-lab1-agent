---
name: create-project
description: Створює каркас Python Hello World та документацію запуску.
disable-model-invocation: true
---

# /create-project

## Передумови

- Робочий каталог — корінь репозиторію.
- Існують файли агента та skill `project-scaffold`.
- Перевірено наявні файли та локальні зміни.

## Дії

1. Дотримуйся `.github/skills/project-scaffold/SKILL.md`.
2. Створи `src/hello_app/core.py` з `add(a, b)` і `greet(name)`, `src/hello_app/__main__.py`, `src/hello_app/__init__.py` та `src/hello.py`.
3. Створи/узгодь кореневий `README.md` і `.gitignore`, не видаляючи стороннього вмісту.
4. Перевір необхідну структуру та точки входу.

## Очікувані файли

`src/hello_app/core.py`, `src/hello_app/__main__.py`, `src/hello_app/__init__.py`, `src/hello.py`, `README.md`, `.gitignore`.

## Перевірка

Перевір існування файлів і базову поведінку `add` та `greet`. Не створюй тести чи сценарії збірки на цьому кроці.

## Повідомлення про помилку

Якщо правильне створення потребує перезапису несумісного файла або перевірка не пройшла, повідом про конкретний шлях і причину, а потім зупинись.
