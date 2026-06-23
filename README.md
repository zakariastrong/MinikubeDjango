# MinikubeDjango

Django application deployed on Minikube with automated CI/CD pipeline.

## 📋 Project Structure

```
.
├── .github/workflows/          # GitHub Actions CI/CD pipeline
├── django_app/                 # Django project configuration
│   ├── settings.py            # Django settings
│   ├── urls.py                # URL routing
│   ├── views.py               # Application views
│   ├── wsgi.py                # WSGI entry point
│   └── asgi.py                # ASGI entry point
├── Dockerfile                 # Docker image definition
├── requirements.txt           # Python dependencies
├── manage.py                  # Django management script
├── django-deployment.yaml     # Kubernetes deployment manifest
├── django-service.yaml        # Kubernetes service manifest
└── django-secret.yaml         # Kubernetes secrets manifest
```

## 🚀 Features

- **Django 4.2** - Latest stable Django version
- **Kubernetes Ready** - Complete K8s manifests with health checks
- **CI/CD Pipeline** - Automated testing and deployment on Minikube
- **Docker Support** - Production-ready Dockerfile with security best practices
- **Health Checks** - Liveness and readiness probes for reliability
- **Secrets Management** - Secure environment variables handling

## 🛠️ Prerequisites

- Docker
- Minikube
- kubectl
- Python 3.11+
- Git

## 📦 Installation

### 1. Clone the repository
```bash
git clone <repository-url>
cd MinikubeDjango
```

### 2. Create virtual environment
```bash
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

### 3. Install dependencies
```bash
pip install -r requirements.txt
```

## 🏃 Running Locally

### Start the development server
```bash
python manage.py runserver
```

The application will be available at `http://localhost:8000/`

### Access the API
```bash
curl http://localhost:8000/
```

Response:
```json
{
  "status": "healthy",
  "message": "Django application is running on Minikube"
}
```

## 🐳 Docker

### Build the image
```bash
docker build -t django-app:latest .
```

### Run the container
```bash
docker run -p 8000:8000 \
  -e DEBUG=False \
  -e SECRET_KEY=your-secret-key \
  django-app:latest
```

## ☸️ Kubernetes Deployment

### 1. Start Minikube
```bash
minikube start
```

### 2. Set up Docker context
```bash
eval $(minikube docker-env)
```

### 3. Build the image in Minikube
```bash
docker build -t django-app:latest .
```

### 4. Apply secrets
```bash
kubectl apply -f django-secret.yaml
```

### 5. Deploy to Kubernetes
```bash
kubectl apply -f django-deployment.yaml
kubectl apply -f django-service.yaml
```

### 6. Verify deployment
```bash
kubectl get deployments
kubectl get pods
kubectl get svc
```

### 7. Access the application
```bash
kubectl port-forward svc/django-service 8000:8000
```

Then access `http://localhost:8000/`

## 🔄 CI/CD Pipeline

The GitHub Actions workflow automatically:
1. Builds Docker image with unique tag based on commit SHA
2. Deploys to Minikube
3. Runs health checks to verify the application is responding

### Workflow file: `.github/workflows/ci-cd.yaml`

The pipeline is triggered on every push to the `main` branch.

## 📊 Monitoring

### Check pod status
```bash
kubectl describe pod <pod-name>
```

### View logs
```bash
kubectl logs deployment/django-deployment
```

### Stream live logs
```bash
kubectl logs -f deployment/django-deployment
```

## 🔐 Security Considerations

- Django `DEBUG` is set to `False` in production
- Secrets are stored in Kubernetes Secrets (not in code)
- Database credentials are managed securely
- Container runs with non-root user (UID 1000)
- Resource limits are enforced

## 🧪 Testing

```bash
python manage.py test
```

## 📝 Configuration

Environment variables are used for configuration:

- `DEBUG` - Django debug mode (default: False)
- `SECRET_KEY` - Django secret key
- `DB_HOST` - Database host (default: postgres-service)
- `DB_NAME` - Database name (default: django_db)
- `DB_USER` - Database user
- `DB_PASSWORD` - Database password
- `ALLOWED_HOSTS` - Comma-separated list of allowed hosts

## 🛑 Cleanup

### Remove Kubernetes resources
```bash
kubectl delete deployment django-deployment
kubectl delete service django-service
kubectl delete secret django-secrets
```

### Stop Minikube
```bash
minikube stop
```

## 📚 Resources

- [Django Documentation](https://docs.djangoproject.com/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [Minikube Documentation](https://minikube.sigs.k8s.io/)

## 📝 License

MIT

## 👨‍💻 Author

Created with ❤️ for learning Kubernetes and Django
