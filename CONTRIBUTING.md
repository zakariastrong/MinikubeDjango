# Contributing to MinikubeDjango

Thanks for your interest in contributing! Here are some guidelines to help you get started.

## Getting Started

1. Fork the repository
2. Clone your fork: `git clone https://github.com/YOUR-USERNAME/MinikubeDjango.git`
3. Create a new branch: `git checkout -b feature/your-feature-name`
4. Set up development environment: `bash setup.sh`

## Development

### Running Tests

```bash
python manage.py test
```

### Code Style

We follow PEP 8. You can check your code with:

```bash
pip install flake8
flake8 .
```

### Linting

```bash
pip install pylint
pylint django_app/
```

## Making Changes

1. Make your changes in a new branch
2. Write or update tests as needed
3. Ensure all tests pass: `python manage.py test`
4. Commit with clear messages: `git commit -m "Add feature description"`
5. Push to your fork: `git push origin feature/your-feature-name`
6. Open a Pull Request with a clear description

## Pull Request Process

1. Update README.md with any new features or changes
2. Update requirements.txt if you've added new dependencies
3. Ensure CI/CD pipeline passes (GitHub Actions)
4. Request review from maintainers

## Reporting Issues

- Use GitHub Issues for bug reports and feature requests
- Include a clear title and description
- Add relevant labels (bug, enhancement, documentation, etc.)
- Provide reproduction steps for bugs

## Code of Conduct

- Be respectful and inclusive
- No harassment or discrimination
- Focus on constructive feedback
- Help others learn and grow

## Questions?

Feel free to open an issue with your question or contact the maintainers.

Thank you for contributing! 🎉
