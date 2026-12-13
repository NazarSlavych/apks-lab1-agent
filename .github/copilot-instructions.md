# Repository instructions

## Project shape and workflow

This repository defines a GitHub Copilot `build-engineer` agent for a Python Hello World lab project. The agent manifest sets the project contract; the `project-scaffold`, `build-and-test`, and `github-actions` skills define the application, test/build, and CI designs. The six manually invoked command skills (`/git-init`, `/create-project`, `/create-build`, `/create-actions`, `/check`, `/init`) execute those steps; `/init` runs them in order and updates architecture, usage, and AI-log documentation only after `/check` passes.

The application lives in `src/hello_app`, with `core.py` providing `add(a, b)` and `greet(name)`. `pytest` tests the package, including the required `test_BasicAddition`; `PyInstaller` builds `build/dist/hello.exe` on Windows. The workflow uses one job with a Windows/Linux/macOS matrix and delegates build and test logic to the platform scripts.

The generated application, tests, Windows and Unix build/run scripts, and GitHub Actions workflow are present. `/create-project`, `/create-build`, and `/create-actions` maintain those files.

## Windows commands

Run commands from the repository root in `cmd`.

- Create the virtual environment and install development dependencies:

  ```bat
  python -m venv .venv
  .venv\Scripts\activate
  python -m pip install -r requirements-dev.txt
  ```

- Run the application:

  ```bat
  run.bat
  ```

- Run the full test/build/smoke-test sequence:

  ```bat
  ci.bat
  ```

- Run only the required addition test:

  ```bat
  .venv\Scripts\python.exe -m pytest -k test_BasicAddition
  ```

- Check the expected project structure without modifying files:

  ```bat
  python .github\skills\build-and-test\scripts\verify.py
  ```

  The checker is read-only and returns a nonzero exit code if any required project path is missing.

No linter or lint command is configured in the current repository.

## Repository-specific conventions

- Treat `.github/agents/build-engineer.agent.md` and the relevant skill/command `SKILL.md` as the source of truth for generated project behavior; keep these instructions aligned with them.
- Make generation idempotent: inspect existing files first, preserve correct content and user changes, and add only what is missing. Do not duplicate lines or overwrite a correct file.
- Keep build/test implementation in `ci.bat` (and `ci.sh` on Unix-like systems), not in `.github/workflows/ci.yml`. The workflow should select the platform script, configure Python, and upload artifacts from `build/`.
- The CI script must stop on errors and return a nonzero exit code; report `CI PASSED` only after tests, packaging, and the executable smoke test all succeed. The required pytest test is named `test_BasicAddition`, and its JUnit report belongs under `build/`.
- Keep `.venv/` and `build/` out of Git. Do not disable tests or put secrets or tokens in the repository or workflow.
- `/check` is read-only and must end with exactly `CHECK PASSED` or `CHECK FAILED`. `/init` stops at the first failed step and must not commit or push.
