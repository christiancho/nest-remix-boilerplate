#!/bin/bash

# Docker setup script for the monorepo
set -e

echo "🐳 Setting up Docker environment for the monorepo..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is installed
if command -v docker-compose &> /dev/null; then
    COMPOSE_CMD="docker-compose"
elif docker compose version &> /dev/null; then
    COMPOSE_CMD="docker compose"
else
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo "✅ Using Docker Compose command: $COMPOSE_CMD"

# Create environment file if it doesn't exist
if [ ! -f .env ]; then
    echo "📝 Creating .env file from template..."
    cp env.example .env
    echo "✅ .env file created. Please review and update the values as needed."
fi

# Build and start the services
echo "🔨 Building Docker images..."
$COMPOSE_CMD build

echo "🚀 Starting services..."
$COMPOSE_CMD up -d postgres redis

echo "⏳ Waiting for database to be ready..."
sleep 10

echo "🚀 Starting API and Frontend..."
$COMPOSE_CMD up -d api frontend

echo "✅ Docker setup complete!"
echo ""
echo "📋 Services running:"
echo "  - PostgreSQL: localhost:5432"
echo "  - Redis: localhost:6379"
echo "  - API: http://localhost:3000"
echo "  - Frontend: http://localhost:5173"
echo "  - API Docs: http://localhost:3000/api/docs"
echo ""
echo "🔧 Useful commands:"
echo "  - View logs: $COMPOSE_CMD logs -f"
echo "  - Stop services: $COMPOSE_CMD down"
echo "  - Restart services: $COMPOSE_CMD restart"
echo "  - Rebuild: $COMPOSE_CMD build --no-cache"
