#!/bin/bash
# Cleanup script for MinikubeDjango on Minikube

set -e

echo "🧹 Starting cleanup..."

NAMESPACE="django-app"

# Delete deployments
echo "Deleting Django deployment..."
kubectl delete deployment django-deployment -n $NAMESPACE 2>/dev/null || true

echo "Deleting PostgreSQL deployment..."
kubectl delete deployment postgres-deployment -n $NAMESPACE 2>/dev/null || true

# Delete services
echo "Deleting services..."
kubectl delete service django-service -n $NAMESPACE 2>/dev/null || true
kubectl delete service postgres-service -n $NAMESPACE 2>/dev/null || true

# Delete PVC
echo "Deleting persistent volumes..."
kubectl delete pvc postgres-pvc -n $NAMESPACE 2>/dev/null || true

# Delete secrets
echo "Deleting secrets..."
kubectl delete secret django-secrets -n $NAMESPACE 2>/dev/null || true

# Delete configmap
echo "Deleting configmaps..."
kubectl delete configmap postgres-config -n $NAMESPACE 2>/dev/null || true

# Delete namespace
echo "Deleting namespace..."
kubectl delete namespace $NAMESPACE 2>/dev/null || true

echo "✅ Cleanup complete!"
