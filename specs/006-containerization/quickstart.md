# Quickstart Guide: Phase IV Containerization

## Prerequisites
- Docker installed and running
- Kubernetes cluster (Minikube or similar for local development)
- Helm 3 installed
- kubectl installed and configured

## Local Development Setup

### 1. Clone and Navigate
```bash
git clone [repository-url]
cd [repository-directory]
```

### 2. Start Minikube
```bash
minikube start
eval $(minikube docker-env)
```

### 3. Build Docker Images
```bash
# Build backend image
docker build -t todo-backend:v1 ./backend

# Build frontend image
docker build -t todo-frontend:v1 ./frontend
```

### 4. Verify Images
```bash
docker images | grep todo-
```

### 5. Deploy with Helm
```bash
helm install todo-app ./charts/todo-app/
```

### 6. Verify Deployment
```bash
# Check pods
kubectl get pods

# Check services
kubectl get svc

# Check deployments
kubectl get deployments
```

### 7. Access the Application
```bash
minikube service todo-frontend
```

## Alternative: Docker Compose for Local Development

### 1. Build and Run
```bash
docker-compose up --build
```

### 2. Access the Application
- Frontend: http://localhost:3000
- Backend: http://localhost:8000

## Troubleshooting

### Common Issues

1. **Images not found in Minikube**
   - Ensure you ran `eval $(minikube docker-env)` before building images
   
2. **Pods stuck in Pending state**
   - Check resource limits in deployment YAML
   - Verify sufficient resources in Kubernetes cluster

3. **Service not accessible**
   - Check if pods are running and healthy
   - Verify service configuration and selectors

### Useful Commands

```bash
# Check pod logs
kubectl logs -f deployment/todo-backend
kubectl logs -f deployment/todo-frontend

# Scale deployments
kubectl scale deployment todo-backend --replicas=5
kubectl scale deployment todo-frontend --replicas=5

# Check resource usage
kubectl top nodes
kubectl top pods
```

## Cleanup

```bash
# Uninstall Helm release
helm uninstall todo-app

# Stop Minikube
minikube stop
```