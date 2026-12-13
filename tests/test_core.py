from hello_app.core import add, greet


def test_BasicAddition() -> None:
    assert add(2, 3) == 5


def test_greet() -> None:
    assert greet("Nazar") == "Hello, Nazar!"
