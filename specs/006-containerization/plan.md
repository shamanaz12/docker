# Implementation Plan: Phase IV Containerization

**Feature Spec**: `specs/006-containerization/spec.md`
**Created**: 2026-02-07
**Status**: Draft
**Branch**: `006-containerization`

## Technical Context

This plan outlines the containerization of the todo application using Docker and Kubernetes. The application consists of:
- Backend: FastAPI application on Python 3.11
- Frontend: Next.js application on Node.js 18
- Database: Neon PostgreSQL (external)

Containerization will follow best practices from the containerization constitution including:
- Multi-stage Docker builds
- Minimal base images (alpine/slim)
- Non-root user execution
- Resource limits in Kubernetes
- Health checks and proper configuration management

Unknown details:
- Specific port configurations for backend and frontend services
- Exact environment variables needed for the applications
- Database connection details and required configuration

## Constitution Check

This implementation must comply with the Containerization Constitution at `specs/phase-iv/speckit.constitution`:

- Docker Rules: Multi-stage builds, minimal images, UV package manager, npm ci --only=production, non-root users
- Kubernetes Rules: Resource limits, health checks, ConfigMaps for env vars, Kubernetes Secrets
- AI Tools Rules: Gordon AI for Docker, kubectl-ai for Kubernetes, Kagent for analysis, document all commands
- Project Structure: FastAPI + Python 3.11, Next.js + Node.js 18, Neon PostgreSQL, OpenAI Agents SDK

## Gates

Before proceeding:
- [ ] Docker and Kubernetes environments are set up
- [ ] Required ports are available
- [ ] Access to Neon PostgreSQL database is configured

## Phase 0: Outline & Research

### Research Tasks

#### R1: Port Configuration
- Research: Determine the correct ports for FastAPI backend and Next.js frontend
- Expected outcome: Document the ports the applications listen on

#### R2: Environment Variables
- Research: Identify all environment variables needed for both applications
- Expected outcome: List of variables for ConfigMaps and Secrets

#### R3: Database Integration
- Research: Determine how the applications connect to Neon PostgreSQL
- Expected outcome: Database connection configuration details

### Research Outcomes

#### Decision: Application Ports
- Rationale: FastAPI typically runs on port 8000, Next.js on port 3000
- Alternatives considered: Different ports if conflicts exist
- Result: Backend will use port 8000, frontend will use port 3000

#### Decision: Environment Variables
- Rationale: Applications need API URLs, database credentials, etc.
- Alternatives considered: Hardcoding vs. external configuration
- Result: Runtime configuration via ConfigMaps and Secrets

#### Decision: Database Connection
- Rationale: External Neon PostgreSQL requires connection string
- Alternatives considered: Internal vs. external database
- Result: Connection via environment variables in Secrets

## Phase 1: Design & Contracts

### Step 1.1: Create Backend Dockerfile

1. Ask Gordon AI: "Create Dockerfile for FastAPI with Python 3.11"
2. Use multi-stage build approach
3. Use alpine base image
4. Install dependencies with UV package manager
5. Create non-root user for security
6. Copy application code
7. Set proper permissions
8. Expose port 8000
9. Set entrypoint command
10. Save output as `backend/Dockerfile`
11. Test: `docker build -t todo-backend:v1 ./backend`

### Step 1.2: Create Frontend Dockerfile

1. Ask Gordon AI: "Create multi-stage Dockerfile for Next.js"
2. Use multi-stage build approach
3. Build stage with full Node.js image
4. Production stage with minimal image
5. Use Node.js 18
6. Install only production dependencies with `npm ci --only=production`
7. Create non-root user for security
8. Copy built assets
9. Set proper permissions
10. Expose port 3000
11. Set entrypoint command
12. Save output as `frontend/Dockerfile`
13. Test: `docker build -t todo-frontend:v1 ./frontend`

### Step 1.3: Create docker-compose.yml

1. Ask Gordon AI: "Create docker-compose for frontend+backend"
2. Define backend service with proper networking
3. Define frontend service with proper networking
4. Configure environment variables
5. Define volume mounts if needed
6. Set up restart policies
7. Test: `docker-compose up`

### Step 2.1: Create Helm Chart Structure

1. Ask kubectl-ai: "Create Helm chart for todo app"
2. Create `charts/todo-app/` directory
3. Set up standard Helm chart structure:
   - Chart.yaml
   - values.yaml
   - templates/
4. Document the Helm chart structure

### Step 2.2: Generate Kubernetes Manifests

1. Ask kubectl-ai: "Create deployment for backend with 3 replicas"
2. Ask kubectl-ai: "Create service for port 8000"
3. Ask kubectl-ai: "Create deployment for frontend with 3 replicas"
4. Ask kubectl-ai: "Create service for port 3000"
5. Ask kubectl-ai: "Create ingress for frontend"
6. Save as YAML files in `charts/todo-app/templates/`
7. Configure resource limits for CPU and memory
8. Add liveness and readiness probes

### Step 2.3: Configure ConfigMaps and Secrets

1. Create ConfigMap for non-sensitive configuration
2. Prepare Secret templates for sensitive data
3. Define how environment variables will be loaded
4. Store in `charts/todo-app/templates/`

### Step 3.1: Minikube Deployment Preparation

1. Command: `minikube start`
2. Verify cluster is operational
3. Enable required addons

### Step 3.2: Build Images in Minikube

1. Command: `eval $(minikube docker-env)`
2. Build backend image: `docker build -t todo-backend:v1 ./backend`
3. Build frontend image: `docker build -t todo-frontend:v1 ./frontend`
4. Verify images exist in minikube registry

### Step 3.3: Install Helm Chart

1. Command: `helm install todo-app ./charts/todo-app/`
2. Verify deployment status
3. Check all resources were created properly

### Step 4.1: Testing - Check Pods

1. Command: `kubectl get pods`
2. Verify all pods are in Running state
3. If any pods fail, troubleshoot and resolve

### Step 4.2: Testing - Check Services

1. Command: `kubectl get svc`
2. Verify services are available and have external IPs
3. Verify ports are correctly exposed

### Step 4.3: Testing - Access Application

1. Command: `minikube service todo-frontend`
2. Open the application in browser
3. Test all functionality end-to-end

## Post-Design Constitution Compliance Check

After implementation, verify:
- [ ] All Docker images use multi-stage builds
- [ ] Minimal base images (alpine/slim) are used
- [ ] UV package manager for Python dependencies
- [ ] npm ci --only=production for Node.js
- [ ] Non-root users are used in Docker images
- [ ] Kubernetes deployments have resource limits
- [ ] Liveness/readiness probes are configured
- [ ] ConfigMaps are used for environment variables
- [ ] Secrets are stored in Kubernetes Secrets
- [ ] AI tools (Gordon AI, kubectl-ai) were used as specified
- [ ] All AI commands are documented
- [ ] Technology stack matches specifications (FastAPI + Python 3.11, Next.js + Node.js 18, Neon PostgreSQL)

## Success Criteria Verification

- [ ] 99% of application deployments to Kubernetes succeed without configuration errors
- [ ] Containerized applications consume 50% less disk space compared to non-optimized images
- [ ] Both backend and frontend services achieve 99% uptime when deployed on Kubernetes with proper resource allocation
- [ ] Deployment time decreases by 40% with optimized container images and efficient package managers
- [ ] Security scan reports zero high-severity vulnerabilities in production container images