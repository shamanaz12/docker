#!/bin/bash
# Test script for Docker containers

echo "====== Docker Container Test ======"
echo ""

# Check if containers are running
echo "1. Checking running containers..."
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo ""

# Test backend health endpoint
echo "2. Testing backend health endpoint..."
curl -s http://localhost:8000/health || echo "Backend not responding"
echo ""

# Test backend API docs
echo "3. Backend API docs available at: http://localhost:8000/docs"
echo ""

# Test frontend
echo "4. Testing frontend..."
curl -s -o /dev/null -w "%{http_code}" http://localhost:3000 || echo "Frontend not responding"
echo ""

echo "5. Frontend available at: http://localhost:3000"
echo ""

echo "====== Test Complete ======"
