"""Command-line entry point for ``python -m hello_app``."""

from .core import greet


def main() -> None:
    print(greet("world"))


if __name__ == "__main__":
    main()
