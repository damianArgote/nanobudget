.PHONY: help build run build-apk clean stop logs shell

help:
	@echo "NanoBudget - Comandos disponibles:"
	@echo ""
	@echo "  make build        - Construir imagen Docker"
	@echo "  make run          - Levantar contenedor y ejecutar app"
	@echo "  make build-apk    - Build debug APK dentro del contenedor"
	@echo "  make shell        - Abrir shell en el contenedor"
	@echo "  make logs         - Ver logs del contenedor"
	@echo "  make stop        - Detener contenedor"
	@echo "  make clean        - Limpiar contenedor e imagen"
	@echo ""

# Build de la imagen Docker
build:
	docker build -t nanobudget:latest .

# Levantar y ejecutar (modo interactivo)
run:
	docker run -it --rm \
		--name nanobudget-run \
		-v $$(pwd):/app \
		-p 8080:8080 \
		nanobudget:latest \
		flutter run

# Build debug APK
build-apk:
	docker run --rm \
		-v $$(pwd):/app \
		nanobudget:latest \
		flutter build apk --debug

# Abrir shell en el contenedor
shell:
	docker run -it --rm \
		--name nanobudget-shell \
		-v $$(pwd):/app \
		nanobudget:latest \
		/bin/bash

# Ver logs
logs:
	docker logs nanobudget-run

# Detener contenedor
stop:
	docker stop nanobudget-run 2>/dev/null || true

# Limpiar
clean: stop
	docker rmi nanobudget:latest 2>/dev/null || true
	flutter clean