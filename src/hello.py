"""Direct script entry point for the Hello application."""

from hello_app.core import greet


def main() -> None:
    print(greet("world"))


if __name__ == "__main__":
    main()
