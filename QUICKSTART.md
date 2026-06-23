# Quick Start Guide

## 🚀 Option 1: Local Development with Docker Compose

Fastest way to get started locally with PostgreSQL included.

```bash
# Copy environment file
cp .env.example .env

# Start services
docker-compose up

# In another terminal, run migrations
docker-compose exec django python manage.py migrate

# Create superuser
docker-compose exec django python manage.py createsuperuser

# Access the app
# http://localhost:8000/
# Admin: http://localhost:8000/admin/
```

To stop:
```bash
docker-compose down
```

---

## 🏃 Option 2: Local Development Without Docker

For pure Python development.

```bash
# Run setup script
bash setup.sh

# This will:
# - Create virtual environment
# - Install dependencies
# - Run migrations
# - Optionally create superuser

# Start development server
python manage.py runserver

# Access the app at http://localhost:8000/
```

---

## ☸️ Option 3: Deploy to Minikube

Production-like deployment on local Kubernetes.

```bash
# Make scripts executable
chmod +x deploy.sh cleanup.sh

# Deploy
bash deploy.sh

# In another terminal, forward the port
kubectl port-forward svc/django-service 8000:8000 -n django-app

# Access the app at http://localhost:8000/

# View logs
kubectl logs -f deployment/django-deployment -n django-app

# Cleanup when done
bash cleanup.sh
```

---

## 📋 Useful Commands

### Django Management

```bash
# Run migrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Run tests
python manage.py test

# Collect static files
python manage.py collectstatic --noinput

# Create a new app
python manage.py startapp myapp

# Open Django shell
python manage.py shell

# Run development server on specific port
python manage.py runserver 0.0.0.0:8001
```

### Docker

```bash
# Build image
docker build -t django-app:latest .

# Run container
docker run -p 8000:8000 \
  -e DEBUG=False \
  -e SECRET_KEY=your-secret \
  django-app:latest

# View image layers
docker history django-app:latest

# Remove image
docker rmi django-app:latest
```

### Kubernetes (Minikube)

```bash
# Get cluster info
kubectl cluster-info

# View all resources
kubectl get all -n django-app

# View pod logs
kubectl logs pod/django-deployment-xxx -n django-app

# Describe pod (useful for debugging)
kubectl describe pod/django-deployment-xxx -n django-app

# Execute command in pod
kubectl exec -it pod/django-deployment-xxx -n django-app -- bash

# Port forward
kubectl port-forward svc/django-service 8000:8000 -n django-app

# Scale deployment
kubectl scale deployment/django-deployment --replicas=3 -n django-app

# Watch deployments
kubectl get deployment -n django-app -w

# Delete specific resource
kubectl delete pod/django-deployment-xxx -n django-app

# View resource usage
kubectl top nodes
kubectl top pod -n django-app
```

### GitHub Actions (CI/CD)

```bash
# View workflow runs
gh run list -R your-repo

# View specific run details
gh run view <run-id> -R your-repo

# View logs of specific job
gh run view <run-id> --log -R your-repo

# Trigger workflow manually
gh workflow run ci-cd.yaml -R your-repo
```

---

## 🐛 Troubleshooting

### Database connection errors
```bash
# Check database service
kubectl describe svc postgres-service -n django-app

# View PostgreSQL logs
kubectl logs deployment/postgres-deployment -n django-app

# Connect to database pod
kubectl exec -it deployment/postgres-deployment -n django-app -- \
  psql -U django_user -d django_db
```

### Pod won't start
```bash
# Check pod status
kubectl describe pod <pod-name> -n django-app

# View pod logs
kubectl logs <pod-name> -n django-app

# Check events
kubectl get events -n django-app
```

### Minikube issues
```bash
# Check Minikube status
minikube status

# SSH into Minikube
minikube ssh

# View Minikube logs
minikube logs

# Delete and recreate cluster
minikube delete
minikube start
```

---

## 📚 Additional Resources

- [Django Docs](https://docs.djangoproject.com/)
- [Kubernetes Docs](https://kubernetes.io/docs/)
- [Minikube Docs](https://minikube.sigs.k8s.io/)
- [Docker Docs](https://docs.docker.com/)
