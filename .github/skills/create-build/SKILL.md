---
name: create-build
description: Створює pytest, PyInstaller та кросплатформні сценарії складання й запуску.
disable-model-invocation: true
---

# /create-build

## Передумови

- Структура застосунку з `/create-project` уже існує.
- Доступні Python 3.10+ та `pip`.
- Перевірено наявні тести, конфігурацію та скрипти.

## Дії

1. Дотримуйся `.github/skills/build-and-test/SKILL.md`.
2. Створи `requirements-dev.txt`, `pytest.ini`, тести з обов'язковим `test_BasicAddition`.
3. Створи `ci.sh`, `ci.bat`, `run.sh` і `run.bat`. CI сценарії створюють `.venv`, встановлюють залежності, запускають pytest із JUnit-звітом у `build/`, збирають `build/dist/hello` через PyInstaller, виконують smoke-тест та друкують `CI PASSED` лише після повного успіху.
4. Створи `.github/skills/build-and-test/scripts/verify.py`, який read-only перевіряє очікувану структуру.
5. Перевір сценарії статично та запусти доступні цільові тести/перевірку.

## Очікувані файли

`requirements-dev.txt`, `pytest.ini`, `tests/`, `ci.sh`, `ci.bat`, `run.sh`, `run.bat`, `.github/skills/build-and-test/scripts/verify.py`.

## Перевірка

Перевір наявність перелічених файлів, назву `test_BasicAddition`, розміщення JUnit-звіту в `build/`, правильну платформну назву executable і ненульові коди при помилках. Переконайся, що `verify.py` не записує файли.

## Повідомлення про помилку

На відсутній передумові або помилці створення/тесту вкажи крок і причину. Не продовжуй зі складанням, якщо попередній крок не пройшов; не повідомляй успіх помилкового кроку.
