# TaskFlow Docker Setup

This document describes the Docker containerization setup for the TaskFlow application.

## Project Structure

- `/` (root): Contains the main application files including backend API and frontend files
- `/frontend`: Contains the Next.js frontend application
- `/backend`: Contains the Python/FastAPI backend application

## Docker Configuration

### Services
- **Frontend Service**: Next.js 14.2.5 application running on port 3000
- **Backend Service**: FastAPI application running on port 8000

### Docker Compose
The `docker-compose.yml` file defines:
- `taskflow-backend`: FastAPI service with proper port mapping
- `taskflow-frontend`: Next.js service with proper port mapping
- Custom Docker network for inter-service communication

## URLs for Access

### From Host Machine:
- **Frontend UI**: http://localhost:3000 or http://127.0.0.1:3000
- **Backend API**: http://localhost:8000 or http://127.0.0.1:8000
- **Backend API Documentation**: http://localhost:8000/docs

### Between Containers (Internal):
- **Backend Service**: http://backend:8000
- **Frontend Service**: http://frontend:3000

## Running the Application

1. Ensure Docker and Docker Compose are installed
2. Navigate to the project directory
3. Run: `docker-compose up -d`
4. Access the application at the URLs above

## Key Features

- Full containerization of both frontend and backend
- Proper inter-service communication
- Port mapping for external access
- Health checks implemented
- Production-ready configurations

## Troubleshooting

- If services don't start, check logs with `docker-compose logs`
- Ensure ports 3000 and 8000 are not in use by other applications
- For frontend build issues, ensure all necessary files are in the frontend directory