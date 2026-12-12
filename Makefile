.PHONY: deploy up down restart logs status test

deploy:
	bash deploy.sh

up:
	docker compose up -d --build

down:
	docker compose down

restart:
	docker compose restart

logs:
	docker compose logs -f

status:
	docker compose ps

test:
	npm test
