#!/bin/bash
# Deployment script for MinikubeDjango on Minikube

set -e

NAMESPACE="django-app"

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
kubectl create namespace $NAMESPACE --dry-run=client -o yaml | kubectl apply -f -

# Apply secrets
echo "🔐 Applying secrets..."
kubectl apply -f django-secret.yaml -n $NAMESPACE

# Deploy PostgreSQL
echo "🗄️  Deploying PostgreSQL..."
kubectl apply -f postgres-deployment.yaml -n $NAMESPACE

# Wait for PostgreSQL to be ready
echo "⏳ Waiting for PostgreSQL to be ready..."
kubectl wait --for=condition=ready pod -l app=postgres -n $NAMESPACE --timeout=120s 2>/dev/null || true
sleep 5

# Deploy Django
echo "🎯 Deploying Django application..."
kubectl apply -f django-deployment.yaml -n $NAMESPACE
kubectl apply -f django-service.yaml -n $NAMESPACE

# Wait for deployment to be ready
echo "⏳ Waiting for Django deployment to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/django-deployment -n $NAMESPACE 2>/dev/null || true

# Run migrations
echo "🔄 Running Django migrations..."
POD=$(kubectl get pod -l app=django-app -n $NAMESPACE -o jsonpath='{.items[0].metadata.name}' 2>/dev/null || echo "")
if [ ! -z "$POD" ]; then
    echo "Pod found: $POD"
    kubectl exec -n $NAMESPACE $POD -- python manage.py migrate || true
else
    echo "⚠️  No Django pod found yet, migrations will run in the pod startup"
fi

# Get service info
echo ""
echo "✅ Deployment complete!"
echo ""
echo "📊 Service Information:"
kubectl get svc django-service -n $NAMESPACE
echo ""
echo "📋 Pods Status:"
kubectl get pods -n $NAMESPACE
echo ""
echo "🔗 To access the application:"
echo "kubectl port-forward svc/django-service 8000:8000 -n $NAMESPACE"
echo ""
echo "🌐 Then visit: http://localhost:8000/"
echo ""
echo "📊 To view logs:"
echo "kubectl logs -f deployment/django-deployment -n $NAMESPACE"
