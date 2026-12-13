#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

mkdir -p build
if [[ ! -x .venv/bin/python ]]; then
    python3 -m venv .venv
fi

.venv/bin/python -m pip install -r requirements-dev.txt
.venv/bin/python -m pytest --junitxml=build/junit.xml
.venv/bin/python -m PyInstaller --clean --noconfirm --onefile --name hello --paths src --specpath build --distpath build/dist --workpath build/work src/hello.py

if [[ ! -x build/dist/hello ]]; then
    echo "ERROR: Expected executable build/dist/hello was not created." >&2
    exit 1
fi

build/dist/hello > build/smoke-test.txt 2>&1
echo "CI PASSED"
