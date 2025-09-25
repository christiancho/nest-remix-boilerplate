#!/bin/bash

# Docker development setup script for the monorepo
set -e

echo "🐳 Setting up Docker development environment..."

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

# Build and start the development services
echo "🔨 Building development Docker images..."
$COMPOSE_CMD --profile dev build

echo "🚀 Starting development services..."
$COMPOSE_CMD --profile dev up -d postgres redis

echo "⏳ Waiting for database to be ready..."
sleep 10

echo "🚀 Starting development API and Frontend..."
$COMPOSE_CMD --profile dev up -d api-dev frontend-dev

echo "✅ Docker development setup complete!"
echo ""
echo "📋 Development services running:"
echo "  - PostgreSQL: localhost:5432"
echo "  - Redis: localhost:6379"
echo "  - API (dev): http://localhost:3001"
echo "  - Frontend (dev): http://localhost:5174"
echo "  - API Docs: http://localhost:3001/api/docs"
echo ""
echo "🔧 Useful commands:"
echo "  - View logs: $COMPOSE_CMD --profile dev logs -f"
echo "  - Stop services: $COMPOSE_CMD --profile dev down"
echo "  - Restart services: $COMPOSE_CMD --profile dev restart"
echo "  - Rebuild: $COMPOSE_CMD --profile dev build --no-cache"
echo ""
echo "💡 Development features:"
echo "  - Hot reload enabled for both API and Frontend"
echo "  - Source code is mounted as volumes"
echo "  - Debugging ports available"
