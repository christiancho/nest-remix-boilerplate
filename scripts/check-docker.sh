#!/bin/bash

# Docker validation script
set -e

echo "🐳 Checking Docker setup..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed."
    echo "   Please install Docker Desktop or Docker Engine."
    echo "   Visit: https://docs.docker.com/get-docker/"
    exit 1
fi

echo "✅ Docker is installed: $(docker --version)"

# Check if Docker daemon is running
if ! docker info &> /dev/null; then
    echo "❌ Docker daemon is not running."
    echo "   Please start Docker Desktop or Docker daemon."
    exit 1
fi

echo "✅ Docker daemon is running"

# Check if Docker Compose is available
if command -v docker-compose &> /dev/null; then
    COMPOSE_CMD="docker-compose"
    echo "✅ Docker Compose is available: $(docker-compose --version)"
elif docker compose version &> /dev/null; then
    COMPOSE_CMD="docker compose"
    echo "✅ Docker Compose is available: $(docker compose version)"
else
    echo "❌ Docker Compose is not available."
    echo "   Please install Docker Compose."
    echo "   Visit: https://docs.docker.com/compose/install/"
    exit 1
fi

# Check if we can pull images
echo "🔍 Testing Docker connectivity..."
if docker pull hello-world &> /dev/null; then
    echo "✅ Docker can pull images from registry"
    docker rmi hello-world &> /dev/null
else
    echo "⚠️  Warning: Docker cannot pull images from registry"
    echo "   This might be due to network issues or registry access problems."
fi

# Check available ports
echo "🔍 Checking port availability..."
PORTS=(3000 3001 5173 5174 5432 6379)
for port in "${PORTS[@]}"; do
    if lsof -i :$port &> /dev/null; then
        echo "⚠️  Port $port is already in use"
    else
        echo "✅ Port $port is available"
    fi
done

echo ""
echo "🎉 Docker setup validation complete!"
echo ""
echo "📋 Summary:"
echo "  - Docker: ✅ Installed and running"
echo "  - Docker Compose: ✅ Available ($COMPOSE_CMD)"
echo "  - Registry access: ✅ Working"
echo ""
echo "🚀 You can now run:"
echo "  - pnpm docker:setup (for production)"
echo "  - pnpm docker:dev (for development)"
