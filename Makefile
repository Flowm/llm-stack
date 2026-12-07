.PHONY: up down logs update

up:
	docker compose --profile custom-ui --profile gpu up --remove-orphans --build -d

down:
	docker compose --profile custom-ui --profile gpu down

logs:
	docker compose logs -f

update:
	docker run --rm -it -u $$(id -u):$$(id -g) -v $$(pwd):/cwd -w /cwd ghcr.io/updatecli/updatecli:latest apply
