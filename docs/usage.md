# Usage

## Windows

Run commands from the repository root in `cmd`. Python 3.10 or newer is required.

Create the environment and install development dependencies:

```bat
python -m venv .venv
.venv\Scripts\activate
python -m pip install -r requirements-dev.txt
```

Run the application:

```bat
run.bat
```

Run only the required addition test:

```bat
.venv\Scripts\python.exe -m pytest -k test_BasicAddition
```

Run the complete test, packaging, and executable smoke-test sequence:

```bat
ci.bat
```

The CI script creates/updates `.venv`, installs dependencies, writes the JUnit report to `build\junit.xml`, and builds `build\dist\hello.exe`. The smoke-test output is saved to `build\smoke-test.txt`.

Check the expected project structure without modifying files:

```bat
python .github\skills\build-and-test\scripts\verify.py
```

## Linux and macOS

From the repository root, create and activate a virtual environment and install dependencies:

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements-dev.txt
```

Run the application with `bash run.sh`, or run only the required test with:

```sh
.venv/bin/python -m pytest -k test_BasicAddition
```

Run the full test/build/smoke-test sequence with `bash ci.sh`. It writes the JUnit report to `build/junit.xml` and builds `build/dist/hello`.
