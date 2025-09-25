# Docker Setup Guide

This guide explains how to run the monorepo applications using Docker and Docker Compose.

## Prerequisites

- Docker (version 20.10 or higher)
- Docker Compose (version 2.0 or higher)

## Quick Start

### Production Setup

```bash
# Setup and start all services
pnpm docker:setup

# Or manually:
docker-compose up -d
```

### Development Setup

```bash
# Setup and start development services with hot reload
pnpm docker:dev

# Or manually:
docker-compose --profile dev up -d
```

## Services

### Production Services

| Service | Port | Description |
|---------|------|-------------|
| PostgreSQL | 5432 | Database |
| Redis | 6379 | Cache/Session store |
| API | 3000 | NestJS API |
| Frontend | 5173 | React Router Frontend |

### Development Services

| Service | Port | Description |
|---------|------|-------------|
| PostgreSQL | 5432 | Database |
| Redis | 6379 | Cache/Session store |
| API (dev) | 3001 | NestJS API with hot reload |
| Frontend (dev) | 5174 | React Router Frontend with hot reload |

## Available Commands

### Production Commands

```bash
# Start all services
pnpm docker:up

# Stop all services
pnpm docker:down

# View logs
pnpm docker:logs

# Build images
pnpm docker:build

# Rebuild without cache
docker-compose build --no-cache
```

### Development Commands

```bash
# Start development services
pnpm docker:dev:up

# Stop development services
pnpm docker:dev:down

# View development logs
pnpm docker:dev:logs
```

## Environment Configuration

1. Copy the environment template:
   ```bash
   cp env.example .env
   ```

2. Update the `.env` file with your configuration:
   ```env
   DB_HOST=localhost
   DB_PORT=5432
   DB_USERNAME=postgres
   DB_PASSWORD=password
   DB_DATABASE=monorepo_db
   ```

## Database Access

### Connect to PostgreSQL

```bash
# Using Docker
docker exec -it monorepo-postgres psql -U postgres -d monorepo_db

# Using external client
psql -h localhost -p 5432 -U postgres -d monorepo_db
```

### Database Management

- **Host**: localhost
- **Port**: 5432
- **Username**: postgres
- **Password**: password
- **Database**: monorepo_db

## Redis Access

```bash
# Connect to Redis CLI
docker exec -it monorepo-redis redis-cli
```

## Health Checks

- **API Health**: http://localhost:3000/health
- **API Docs**: http://localhost:3000/api/docs
- **Frontend**: http://localhost:5173

## Troubleshooting

### Common Issues

1. **Port conflicts**: Make sure ports 3000, 3001, 5173, 5174, 5432, and 6379 are available.

2. **Permission issues**: On Linux, you might need to run with `sudo` or add your user to the docker group.

3. **Database connection issues**: Wait for the database to be ready (about 10 seconds after starting).

### Useful Commands

```bash
# Check running containers
docker ps

# View container logs
docker logs <container-name>

# Restart a specific service
docker-compose restart <service-name>

# Remove all containers and volumes
docker-compose down -v

# Clean up unused Docker resources
docker system prune -a
```

### Development Tips

1. **Hot Reload**: Development containers have hot reload enabled. Changes to source code will automatically restart the services.

2. **Volume Mounts**: Source code is mounted as volumes in development mode, so changes are reflected immediately.

3. **Debugging**: You can attach debuggers to the development containers.

## Production Deployment

For production deployment, consider:

1. **Environment Variables**: Set proper environment variables for production.
2. **Secrets Management**: Use Docker secrets or external secret management.
3. **Resource Limits**: Set appropriate CPU and memory limits.
4. **Health Checks**: Monitor service health.
5. **Logging**: Configure centralized logging.
6. **Backup**: Set up database backups.

## Docker Compose Profiles

- **Default**: Production services (api, frontend, postgres, redis)
- **Dev**: Development services (api-dev, frontend-dev, postgres, redis)

Use profiles to run specific sets of services:

```bash
# Run only production services
docker-compose up -d

# Run only development services
docker-compose --profile dev up -d

# Run both
docker-compose --profile dev up -d
```
