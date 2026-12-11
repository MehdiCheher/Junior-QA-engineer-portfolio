# API Test Automation — Python + pytest

## Objective
Practise automated API checks using Python, pytest, and Requests against JSONPlaceholder.

## Requirements
- Python 3.10 or later
- pip

## Setup from the command line
From the repository root, open the Python project folder:

```bash
cd "04-API testing - Python, pytest"
python -m venv .venv
```

Activate the environment, then install dependencies:
- Windows: `.venv\\Scripts\\activate`

```bash
python -m pip install -r requirements.txt
```

## Setup and run in PyCharm
1. Open the repository in PyCharm.
2. Open the `04-API testing - Python, pytest` folder as the project, or keep the full repository open.
3. Configure a project interpreter using a new Virtualenv environment.
4. Set the virtual environment location to `04-API testing - Python, pytest/.venv` and select an installed Python interpreter.
5. Open the PyCharm Terminal and make sure it is in the `04-API testing - Python, pytest` directory.
6. Install the project dependencies:

```bash
python -m pip install -r requirements.txt
```

## Run
Run the tests from the `04-API testing - Python, pytest` directory:

```bash
python -m pytest -v
```

## Local execution
Executed locally in PyCharm on Windows 11:
- 4 passed
- 0 failed

## Test coverage
The tests check successful retrieval, response structure, a missing resource, and simulated resource creation. The POST request is simulated by JSONPlaceholder; it does not permanently save the new resource.

