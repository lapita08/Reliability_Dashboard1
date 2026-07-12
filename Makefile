PNPM ?= pnpm

.PHONY: setup dev test lint format typecheck seed demo screenshots docker-up docker-down clean backend frontend

setup:
	cd backend && python -m pip install -e ".[dev]"
	cd frontend && $(PNPM) install

dev:
	@echo "Start backend and frontend in separate terminals:"
	@echo "  make backend"
	@echo "  make frontend"

backend:
	cd backend && uvicorn app.api.main:app --reload --host 0.0.0.0 --port 8000

frontend:
	cd frontend && $(PNPM) run dev

test:
	cd backend && pytest
	cd frontend && $(PNPM) test

lint:
	cd backend && ruff check .
	cd frontend && $(PNPM) run lint

format:
	cd backend && ruff format .
	cd frontend && $(PNPM) run format

typecheck:
	cd backend && mypy app
	cd frontend && $(PNPM) run build

seed:
	@echo "Demo data is generated deterministically at backend startup."

demo: backend

screenshots:
	mkdir -p docs/screenshots
	cd frontend && $(PNPM) run screenshots

docker-up:
	docker compose up --build

docker-down:
	docker compose down

clean:
	find . -name "__pycache__" -type d -prune -exec rm -rf {} +
	rm -rf backend/.pytest_cache backend/.ruff_cache backend/.mypy_cache frontend/dist frontend/node_modules/.vite
