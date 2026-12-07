# API Test Automation — Python + pytest

## Objective
Practise automated API checks using Python, pytest, and Requests against JSONPlaceholder.

## Requirements
- Python 3.10 or later
- pip

## Setup
```bash
cd 04-python-pytest
python -m venv .venv
```

Activate the environment, then install dependencies:
- Windows: `.venv\\Scripts\\activate`
- macOS/Linux: `source .venv/bin/activate`

```bash
pip install -r requirements.txt
```

## Run
```bash
python -m pytest -v
```

The tests check successful retrieval, response structure, a missing resource, and simulated resource creation. Execute them yourself and record the actual results.
