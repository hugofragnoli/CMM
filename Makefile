PYTHON = uv run python
SRCS = $(wildcard src/*.py)

.PHONY: install run debug clean lint

install:
		uv sync

run:
		$(PYTHON) src/main.py

debug:
		$(PYTHON) src/main.py @debug

clean:
		rm -rf __pycache__ .mypy_cache .pytest_cache
		find . -type d -name "__pycache__" -exec rm -rf {} +

lint:
		uv run flake8 src/
		uv run mypy src/ --ignore-missing-imports --disallow-untyped-defs

lint-strict:
		flake8 --strict mypy --strict