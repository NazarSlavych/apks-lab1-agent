---
name: create-actions
description: Створює GitHub Actions CI workflow для трьох операційних систем.
disable-model-invocation: true
---

# /create-actions

## Передумови

- Існують і перевірені `ci.sh` та `ci.bat`.
- Доступна конфігурація агента та skill `github-actions`.
- Перевірено наявні workflow.

## Дії

1. Дотримуйся `.github/skills/github-actions/SKILL.md`.
2. Створи або ідемпотентно узгодь `.github/workflows/ci.yml`.
3. Налаштуй push і pull_request для `develop` і `master`, один job із matrix трьох ОС, `actions/setup-python`, мінімальні permissions і завантаження `build/` artifacts.
4. Нехай workflow лише викликає `ci.sh` або `ci.bat`; Windows-крок має використовувати `shell: cmd`.
5. Перевір структуру та YAML.

## Очікувані файли

`.github/workflows/ci.yml`.

## Перевірка

Перевір три ОС, обидва тригери й гілки, `contents: read`, використання правильних сценаріїв та відсутність секретів/логіки збірки у workflow.

## Повідомлення про помилку

Якщо відсутній потрібний CI сценарій, YAML некоректний або перевірка не пройшла, повідом причину та зупинись. Не обходь перевірку копіюванням логіки збірки у workflow.
