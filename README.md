# User Service - Test Repository

A simple user management service for testing the autonomous defect-to-draft-PR workflow.

## Overview

This is a minimal Python service designed to test the autonomous agent. It includes:
- User validation logic
- Unit tests with pytest
- GitHub Actions CI workflow
- Intentional bugs for testing defect remediation

## Setup

```bash
# Install dependencies
pip install -r requirements.txt

# Run tests
pytest

# Run with coverage
pytest --cov=src --cov-report=html
```

## Project Structure

```
.
├── src/
│   └── user_service/
│       ├── __init__.py
│       ├── validator.py      # User validation logic
│       └── models.py          # User data models
├── tests/
│   └── test_validator.py     # Unit tests
├── .github/
│   └── workflows/
│       └── ci.yml             # GitHub Actions CI
├── requirements.txt           # Python dependencies
└── README.md                  # This file
```

## Known Issues (For Testing)

This repository intentionally contains bugs that can be fixed by the autonomous agent:

1. **Null Email Handling** - Validator doesn't handle null email properly
2. **Phone Number Validation** - Missing validation for phone number format
3. **Age Validation** - Accepts negative ages

These issues are perfect for testing the autonomous defect-to-PR workflow!

## Testing the Autonomous Agent

### Example Defect 1: Null Email

```json
{
  "jira_id": "USER-101",
  "repository": "your-username/user-service",
  "summary": "Fix null pointer exception in email validation",
  "description": "The validator throws NullPointerException when email is null. Should return validation error instead.",
  "acceptance_criteria": [
    "When email is null, return validation error",
    "Error message indicates email is required",
    "Existing validation continues to work"
  ]
}
```

### Example Defect 2: Phone Validation

```json
{
  "jira_id": "USER-102",
  "repository": "your-username/user-service",
  "summary": "Add phone number format validation",
  "description": "Phone numbers should follow E.164 format. Currently accepts any string.",
  "acceptance_criteria": [
    "Validate phone number format (E.164)",
    "Return validation error for invalid format",
    "Accept valid international phone numbers"
  ]
}
```

### Example Defect 3: Age Validation

```json
{
  "jira_id": "USER-103",
  "repository": "your-username/user-service",
  "summary": "Reject negative ages",
  "description": "The age validation accepts negative numbers. Should only accept ages 0-150.",
  "acceptance_criteria": [
    "Reject ages less than 0",
    "Reject ages greater than 150",
    "Accept valid ages 0-150"
  ]
}
```

## CI/CD

GitHub Actions runs on every push and PR:
- Installs dependencies
- Runs pytest
- Reports test results

## License

MIT License - Free to use for testing purposes
