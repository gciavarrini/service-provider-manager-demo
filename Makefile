.PHONY: all clean list validate start-db stop-db start-spm stop-spm env

# Demo generation
TAPES := $(wildcard tapes/*.tape)
OUTPUTS := $(patsubst tapes/%.tape,output/%.gif,$(TAPES))

all: $(OUTPUTS)

output/%.gif: tapes/%.tape
	vhs $<

clean:
	rm -f output/*.gif output/*.mp4 output/*.webm

list:
	@echo "Available demos:"
	@ls -1 tapes/*.tape 2>/dev/null | sed 's/tapes\//  /'

validate:
	@for tape in tapes/*.tape; do \
		echo "Validating $$tape..."; \
		vhs validate "$$tape" || exit 1; \
	done
	@echo "All tapes valid."

# Test environment (PostgreSQL + service-provider-manager)
DB_CONTAINER := spm-demo-postgres
DB_PORT := 5432
SPM_DIR := ../service-provider-manager

start-db:
	@if podman ps -a --format '{{.Names}}' | grep -q '^$(DB_CONTAINER)$$'; then \
		echo "Starting existing container $(DB_CONTAINER)..."; \
		podman start $(DB_CONTAINER); \
	else \
		echo "Creating new PostgreSQL container..."; \
		podman run -d --name $(DB_CONTAINER) -p $(DB_PORT):5432 \
			-e POSTGRES_DB=service-provider \
			-e POSTGRES_USER=admin \
			-e POSTGRES_PASSWORD=adminpass \
			postgres:15; \
	fi
	@echo "Waiting for PostgreSQL to be ready..."
	@sleep 2
	@echo "PostgreSQL running on localhost:$(DB_PORT)"

stop-db:
	@podman stop $(DB_CONTAINER) 2>/dev/null || true
	@echo "PostgreSQL stopped."

clean-db: stop-db
	@podman rm $(DB_CONTAINER) 2>/dev/null || true
	@echo "PostgreSQL container removed."

start-spm: start-db
	@echo "Building service-provider-manager..."
	@cd $(SPM_DIR) && make build
	@echo "Starting service-provider-manager..."
	@cd $(SPM_DIR) && ./bin/service-provider-manager

env:
	@echo "=== Demo Environment Setup ==="
	@echo ""
	@echo "1. Start PostgreSQL:"
	@echo "   make start-db"
	@echo ""
	@echo "2. Start service-provider-manager (in another terminal):"
	@echo "   make start-spm"
	@echo "   OR manually: cd $(SPM_DIR) && make build && ./bin/service-provider-manager"
	@echo ""
	@echo "3. Run a demo:"
	@echo "   vhs tapes/2026-01-26-provider-crud.tape"
	@echo ""
	@echo "4. Stop environment:"
	@echo "   make stop-db"
