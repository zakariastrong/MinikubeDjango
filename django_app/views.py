"""
Views for django_app.
"""
from django.http import JsonResponse
from django.views.decorators.http import require_http_methods


@require_http_methods(["GET"])
def health_check(request):
    """Health check endpoint for the application."""
    return JsonResponse({
        'status': 'healthy',
        'message': 'Django application is running on Minikube'
    })
