# Architecture

## Copilot agent workflow

The `build-engineer` agent manifest defines the project contract and working rules. Three reusable skills define the application scaffold, build/test scripts, and GitHub Actions workflow. Six manually invoked commands perform Git initialization, project generation, build setup, workflow setup, read-only checking, and orchestration. `/init` runs the commands in order, stops on the first failure, and updates this documentation and the AI log only after `/check` succeeds.

## Application

The `src/hello_app` package contains the reusable `add(a, b)` and `greet(name)` functions in `core.py`. `__main__.py` makes the package runnable with `python -m hello_app`; `src/hello.py` is the entry point used by the direct launcher and PyInstaller.

## Tests and build

`pytest.ini` adds `src` to the import path and selects `tests/`. The required `test_BasicAddition` and greeting test are in `tests/test_core.py`. `ci.bat` and `ci.sh` own dependency installation, test execution, JUnit output, PyInstaller packaging, and executable smoke testing. They write generated output under `build/` and report success only after every step passes. `run.bat` and `run.sh` start the Python package without running the build pipeline.

The structure checker at `.github/skills/build-and-test/scripts/verify.py` is read-only. `.venv/` and `build/` are excluded from Git.

## Continuous integration

`.github/workflows/ci.yml` runs one job over Ubuntu, Windows, and macOS for pushes and pull requests to `develop` and `master`. It configures Python, delegates build/test logic to `ci.sh` or `ci.bat`, and uploads `build/` artifacts with read-only repository permissions.
