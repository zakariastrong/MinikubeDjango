FROM python:3.11-slim

WORKDIR /app

# Installer les dépendances système
RUN apt-get update && apt-get install -y --no-install-recommends \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# Copier requirements et installer les dépendances Python
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copier le code de l'application
COPY . .

# Copier le script d'attente DB
COPY wait-for-db.sh .
RUN chmod +x wait-for-db.sh

# Créer un utilisateur non-root
RUN useradd -m -u 1000 appuser && chown -R appuser:appuser /app
USER appuser

# Démarrer le serveur avec gunicorn (les migrations sont lancées lors du déploiement)
CMD ["gunicorn", "django_app.wsgi:application", "--bind", "0.0.0.0:8000"]
