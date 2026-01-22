#!/bin/bash
# Start Neo4j with Podman for visualizing the machine controller state machine

echo "Starting Neo4j container..."
podman run -d \
  --name neo4j \
  -p 7474:7474 -p 7687:7687 \
  -e NEO4J_AUTH=neo4j/password \
  docker.io/library/neo4j:latest

echo ""
echo "Waiting for Neo4j to start (30 seconds)..."
sleep 30

echo ""
echo "=========================================="
echo "Neo4j is ready!"
echo "=========================================="
echo ""
echo "Open your browser: http://localhost:7474"
echo "Login: neo4j / password"
echo ""
echo "Then:"
echo "1. Copy/paste the content of machine-api-operator.cypher"
echo "2. Run it"
echo "3. Run: MATCH (n) RETURN n"
echo ""
echo "To stop Neo4j:"
echo "  podman stop neo4j"
echo ""
echo "To remove Neo4j:"
echo "  podman rm neo4j"
echo ""
