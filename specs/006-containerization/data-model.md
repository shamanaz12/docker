# Data Model: Phase IV Containerization

## Container Entities

### Backend Container
- **Image**: todo-backend:v1
- **Base**: python:3.11-alpine
- **Ports**: 8000
- **Health checks**: liveness and readiness probes on /health endpoint
- **Resource limits**: CPU and memory constraints
- **User**: Non-root user (UID 1000)
- **Dependencies**: Managed with UV package manager

### Frontend Container
- **Image**: todo-frontend:v1
- **Base**: node:18-alpine (production stage)
- **Ports**: 3000
- **Health checks**: liveness and readiness probes
- **Resource limits**: CPU and memory constraints
- **User**: Non-root user (UID 1000)
- **Dependencies**: Production-only with npm ci --only=production

## Kubernetes Entities

### Backend Deployment
- **Replicas**: 3
- **Template**: Backend Container specification
- **Resource requests/limits**: CPU and memory constraints
- **Environment**: ConfigMap for non-sensitive, Secrets for sensitive data
- **Volume mounts**: None required (stateless service)

### Frontend Deployment
- **Replicas**: 3
- **Template**: Frontend Container specification
- **Resource requests/limits**: CPU and memory constraints
- **Environment**: ConfigMap for non-sensitive, Secrets for sensitive data
- **Volume mounts**: None required (stateless service)

### Backend Service
- **Type**: ClusterIP
- **Port**: 8000
- **Target port**: 8000
- **Selector**: Matches backend deployment

### Frontend Service
- **Type**: ClusterIP
- **Port**: 3000
- **Target port**: 3000
- **Selector**: Matches frontend deployment

### Frontend Ingress
- **Host**: todo-app.local (for development)
- **Path**: /
- **Backend**: Frontend service on port 3000

## Configuration Entities

### ConfigMap
- **Purpose**: Store non-sensitive configuration values
- **Content**: API endpoints, feature flags, general settings
- **Mounted as**: Environment variables in both frontend and backend

### Secret
- **Purpose**: Store sensitive configuration values
- **Content**: Database credentials, API keys, encryption keys
- **Mounted as**: Environment variables in both frontend and backend

## Helm Chart Entities

### Chart Metadata
- **Name**: todo-app
- **Version**: 1.0.0
- **AppVersion**: 1.0.0
- **Description**: Todo application containerized with Kubernetes

### Values Schema
- **backend**: Backend-specific configuration (replica count, resources, etc.)
- **frontend**: Frontend-specific configuration (replica count, resources, etc.)
- **database**: Database connection details (stored in Secrets)
- **ingress**: Ingress configuration (host, TLS settings)