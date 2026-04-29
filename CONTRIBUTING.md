# Contributing to everything-drawio-mind

Thank you for your interest in contributing to everything-drawio-mind! This document provides guidelines for contributing to the project.

## Getting Started

### Prerequisites

- Git
- Node.js (>= 14.x)
- Python (>= 3.8)
- draw.io or diagrams.net

### Setup

1. Fork the repository
2. Clone your fork:
   ```bash
   git clone https://github.com/your-username/everything-drawio-mind.git
   cd everything-drawio-mind
   ```
3. Create a new branch:
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Development Guidelines

### Code Style

- Follow existing code formatting and structure
- Use clear, descriptive variable and function names
- Add comments for complex logic
- Keep functions focused and modular

### Documentation

- Update README.md for user-facing changes
- Update inline code comments for complex logic
- Add examples in SKILL.md when adding new features
- Maintain both English and Chinese documentation

### Testing

- Test your changes thoroughly before submitting
- Ensure XML output is well-formed (use xmllint for validation)
- Verify generated diagrams render correctly in draw.io

## Submitting Changes

1. Commit your changes with a clear message:
   ```bash
   git commit -m "Add: your feature description"
   ```

2. Push to your branch:
   ```bash
   git push origin feature/your-feature-name
   ```

3. Create a Pull Request:
   - Provide a clear description of your changes
   - Reference any related issues
   - Include screenshots for visual changes

## Pull Request Process

- All PRs must pass automated checks
- At least one approval is required before merging
- Address all review comments before final approval

## Reporting Issues

When reporting issues, please include:
- Clear description of the problem
- Steps to reproduce
- Expected behavior
- Actual behavior
- Screenshots if applicable
- Environment details (OS, versions, etc.)

## Questions?

Feel free to open an issue for questions or discussions.