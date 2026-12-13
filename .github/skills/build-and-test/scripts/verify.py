"""Read-only check for the expected Hello World project structure."""

from pathlib import Path
import sys


EXPECTED_PATHS = (
    "src/hello.py",
    "src/hello_app/__init__.py",
    "src/hello_app/core.py",
    "src/hello_app/__main__.py",
    "requirements-dev.txt",
    "pytest.ini",
    "ci.sh",
    "ci.bat",
    "run.sh",
    "run.bat",
    ".github/workflows/ci.yml",
    ".gitignore",
)


def main() -> int:
    root = Path(__file__).resolve().parents[4]
    missing = []

    for relative_path in EXPECTED_PATHS:
        path = root / relative_path
        if path.is_file():
            print(f"OK      {relative_path}")
        else:
            print(f"MISSING {relative_path}")
            missing.append(relative_path)

    tests_dir = root / "tests"
    if tests_dir.is_dir():
        test_files = tuple(tests_dir.rglob("*.py"))
        if any("test_BasicAddition" in path.read_text(encoding="utf-8") for path in test_files):
            print("OK      tests/test_BasicAddition")
        else:
            print("MISSING tests/test_BasicAddition")
            missing.append("tests/test_BasicAddition")
    else:
        print("MISSING tests/")
        missing.append("tests/")

    if missing:
        print(f"Structure check failed: {len(missing)} required path(s) missing.")
        return 1

    print("Structure check passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
