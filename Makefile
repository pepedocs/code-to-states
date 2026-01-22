.PHONY: start stop clean restart status logs style help

CONTAINER_NAME := neo4j
IMAGE := docker.io/library/neo4j:latest
HTTP_PORT := 7474
BOLT_PORT := 7687
AUTH := neo4j/password

help:
	@echo "Neo4j State Visualization Makefile"
	@echo ""
	@echo "Usage:"
	@echo "  make start    - Start Neo4j container (removes existing if present)"
	@echo "  make stop     - Stop Neo4j container"
	@echo "  make clean    - Stop and remove Neo4j container"
	@echo "  make restart  - Restart Neo4j container"
	@echo "  make status   - Show container status"
	@echo "  make logs     - Show Neo4j logs"
	@echo "  make style    - Show style config to copy/paste into Neo4j Browser"
	@echo ""
	@echo "After starting:"
	@echo "  1. Open http://localhost:$(HTTP_PORT)"
	@echo "  2. Login with: $(AUTH)"
	@echo "  3. Run queries:"
	@echo "       All controllers:        MATCH (n) RETURN n"
	@echo "       Machine controller:     MATCH (n:State {controller: 'machine_controller'})-[r]->(m) RETURN n, r, m"
	@echo "       MachineSet controller:  MATCH (n:State {controller: 'machineset_controller'})-[r]->(m) RETURN n, r, m"
	@echo "       Nodelink controller:    MATCH (n:State {controller: 'nodelink_controller'})-[r]->(m) RETURN n, r, m"
	@echo "       Show git version:       MATCH (n:State) RETURN DISTINCT n.git_sha, n.controller"
	@echo "  4. Run: make style (copy and apply in browser for better visualization)"

start:
	@echo "==> Checking for existing Neo4j container..."
	@podman stop $(CONTAINER_NAME) 2>/dev/null || true
	@podman rm $(CONTAINER_NAME) 2>/dev/null || true
	@echo "==> Starting Neo4j container..."
	@podman run -d \
		--name $(CONTAINER_NAME) \
		-p $(HTTP_PORT):7474 \
		-p $(BOLT_PORT):7687 \
		-e NEO4J_AUTH=$(AUTH) \
		-v $(PWD):/import:Z \
		$(IMAGE)
	@echo ""
	@echo "==> Waiting for Neo4j to start (30 seconds)..."
	@sleep 30
	@echo ""
	@echo "==> Loading cypher files..."
	@for file in machine-api-operator/*.cypher; do \
		echo "  Loading $$file..."; \
		podman exec -e NEO4J_USERNAME=neo4j -e NEO4J_PASSWORD=password $(CONTAINER_NAME) cypher-shell -u neo4j -p password -f /import/$$file 2>&1 | grep -v "Failed to invoke procedure" || true; \
	done
	@echo ""
	@echo "=========================================="
	@echo "Neo4j is ready with data loaded!"
	@echo "=========================================="
	@echo ""
	@echo "Open your browser: http://localhost:$(HTTP_PORT)"
	@echo "Login: $(AUTH)"
	@echo ""
	@echo "Cypher queries to visualize:"
	@echo "  All controllers:        MATCH (n) RETURN n"
	@echo "  Machine controller:     MATCH (n:State {controller: 'machine_controller'})-[r]->(m) RETURN n, r, m"
	@echo "  MachineSet controller:  MATCH (n:State {controller: 'machineset_controller'})-[r]->(m) RETURN n, r, m"
	@echo "  Nodelink controller:    MATCH (n:State {controller: 'nodelink_controller'})-[r]->(m) RETURN n, r, m"
	@echo "  Show git version:       MATCH (n:State) RETURN DISTINCT n.git_sha as GitSHA, n.controller as Controller"
	@echo ""
	@echo "To apply better styling (first time only):"
	@echo "  make style"
	@echo ""

stop:
	@echo "==> Stopping Neo4j container..."
	@podman stop $(CONTAINER_NAME) 2>/dev/null || echo "Container not running"

clean:
	@echo "==> Cleaning up Neo4j container..."
	@podman stop $(CONTAINER_NAME) 2>/dev/null || true
	@podman rm $(CONTAINER_NAME) 2>/dev/null || true
	@echo "==> Cleanup complete"

restart: clean start

status:
	@echo "==> Neo4j Container Status:"
	@podman ps -a --filter name=$(CONTAINER_NAME) || echo "No container found"

logs:
	@echo "==> Neo4j Logs (last 50 lines):"
	@podman logs --tail 50 $(CONTAINER_NAME) 2>&1

style:
	@echo "=========================================="
	@echo "Neo4j Style Configuration"
	@echo "=========================================="
	@echo ""
	@echo "Copy the content below, then in Neo4j Browser:"
	@echo "1. Click the style/grass icon (bottom left)"
	@echo "2. Paste this content"
	@echo "3. Nodes will be bigger with better colors"
	@echo ""
	@echo "---------- START COPY HERE ----------"
	@cat neo4j-style.grass
	@echo ""
	@echo "---------- END COPY ----------"
	@echo ""
