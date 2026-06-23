#!/bin/bash
# Local development setup script

set -e

echo "🛠️  Setting up MinikubeDjango for local development..."

# Check Python version
PYTHON_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
echo "✓ Python version: $PYTHON_VERSION"

# Create virtual environment
if [ ! -d "venv" ]; then
    echo "📦 Creating virtual environment..."
    python3 -m venv venv
else
    echo "✓ Virtual environment already exists"
fi

# Activate virtual environment
echo "🔌 Activating virtual environment..."
source venv/bin/activate

# Install dependencies
echo "📥 Installing dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

# Copy environment file
if [ ! -f ".env" ]; then
    echo "📝 Creating .env file from template..."
    cp .env.example .env
    echo "⚠️  Remember to update .env with your configuration"
fi

# Run migrations
echo "🔄 Running Django migrations..."
python manage.py migrate

# Create superuser prompt
echo ""
echo "👤 Create a Django superuser?"
read -p "Do you want to create a superuser? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    python manage.py createsuperuser
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "🚀 To start the development server, run:"
echo "   python manage.py runserver"
echo ""
echo "🔗 Access the application at: http://localhost:8000/"
echo "🔑 Admin panel at: http://localhost:8000/admin/"
