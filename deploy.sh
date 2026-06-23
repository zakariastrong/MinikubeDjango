#!/bin/bash
# Deployment script for MinikubeDjango on Minikube

set -e

echo "🚀 Starting MinikubeDjango deployment..."

# Check if Minikube is running
if ! minikube status > /dev/null 2>&1; then
    echo "❌ Minikube is not running. Starting Minikube..."
    minikube start
fi

# Set Docker environment
echo "🐳 Setting up Docker environment..."
eval $(minikube docker-env)

# Build Docker image
echo "🔨 Building Docker image..."
docker build -t django-app:latest .

# Create namespace
echo "📦 Creating namespace..."
kubectl create namespace django-app --dry-run=client -o yaml | kubectl apply -f -

# Apply secrets
echo "🔐 Applying secrets..."
kubectl apply -f django-secret.yaml -n django-app

# Deploy PostgreSQL
echo "🗄️  Deploying PostgreSQL..."
kubectl apply -f postgres-deployment.yaml -n django-app

# Wait for PostgreSQL to be ready
echo "⏳ Waiting for PostgreSQL to be ready..."
kubectl wait --for=condition=ready pod -l app=postgres -n django-app --timeout=120s 2>/dev/null || true

# Deploy Django
echo "🎯 Deploying Django application..."
kubectl apply -f django-deployment.yaml -n django-app
kubectl apply -f django-service.yaml -n django-app

# Wait for deployment to be ready
echo "⏳ Waiting for Django deployment to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/django-deployment -n django-app 2>/dev/null || true

# Get service info
echo ""
echo "✅ Deployment complete!"
echo ""
echo "📊 Service Information:"
kubectl get svc django-service -n django-app
echo ""
echo "🔗 To access the application:"
echo "kubectl port-forward svc/django-service 8000:8000 -n django-app"
echo ""
echo "🌐 Then visit: http://localhost:8000/"
