# Portfolio Test Execution and Review Report

**Review date:** 2026-12-07  
**Purpose:** Record checks actually performed during the initial portfolio review.

## Summary

| Area | Review status | Result |
|---|---|---|
| SQL sample schema and validation queries | Executed locally with SQLite | Completed: all 5 queries ran |
| Python + pytest API suite | Attempted locally | Blocked: environment could not resolve the external API host |
| Postman collection | Not executed | Pending an environment with network access and Newman/Postman |
| Playwright + TypeScript UI suite | Not executed | Pending browser installation and access to SauceDemo |
| Manual test cases | Not executed | Requires manual browser interaction and observation |
| GitHub Actions workflow | Added to repository | Workflow file is active, but no workflow run was returned at review time |

## 1. SQL validation — executed

The sample schema and fictional data were loaded into an in-memory SQLite database. All five validation queries executed successfully.

Observed query outputs:

| Query | Rows returned | Interpretation |
|---|---:|---|
| Duplicate email addresses | 1 | The sample data contains one duplicated email value |
| Orders without a matching customer | 0 | No orphan order exists in the supplied sample |
| Invalid quantities or prices | 1 | One sample order has a zero quantity |
| Stored total differs from calculated total | 1 | One sample order total does not match quantity × unit price |
| Missing customer information | 1 | One sample customer has a missing full name |

These are intentional data-quality examples in the fictional practice dataset, not defects discovered in a real business system.

## 2. Python + pytest API suite — attempted, blocked by network

The four pytest tests were collected and attempted. Each test stopped while trying to connect to `https://jsonplaceholder.typicode.com`.

The execution environment returned a DNS name-resolution error for `jsonplaceholder.typicode.com`. Therefore:
- The four tests did **not** reach the API.
- Their assertions were **not** evaluated against real API responses.
- The result is classified as **Blocked by environment/network**, not as four confirmed application or assertion failures.

Environment during this attempt:
- Python 3.13.5
- pytest 9.0.2
- Requests 2.32.5

Re-run from a computer with internet access:

```bash
cd 04-python-pytest
python -m pip install -r requirements.txt
python -m pytest -v
```

## 3. Postman collection — pending

The collection file was fetched from GitHub and parsed as valid JSON. This validates the collection's JSON syntax only; it does not prove that its requests or Postman test scripts pass.

Run it in Postman by importing `02-api-testing/JSONPlaceholder-Portfolio.postman_collection.json`, then send each request. Alternatively, use Newman after installing it:

```bash
npm install --global newman
newman run 02-api-testing/JSONPlaceholder-Portfolio.postman_collection.json
```

## 4. Playwright + TypeScript — pending

The test files and configuration are present in the repository. Browser tests have not yet been executed in this review environment. Run them on a computer with internet access:

```bash
cd 03-playwright-typescript
npm install
npx playwright install
npx playwright test
```

Record the actual report and investigate any failures before describing the suite as passing.

## 5. Manual testing — pending

Manual test cases have not been executed. Use the current SauceDemo application, record the browser and date, and update `01-manual-testing/execution-record.md` only after observing each result.

## 6. Continuous integration

A GitHub Actions workflow is available at `.github/workflows/qa-portfolio-checks.yml`. It is configured to run the Python API tests, Newman collection, Playwright UI tests, and SQL validation on pushes and pull requests.

At the time of this report, the GitHub Actions workflow was visible and active, but the repository returned no workflow-run records. Therefore, no CI pass/fail result is claimed. Check the repository's **Actions** tab after a push or use the workflow's manual run option if enabled.

## Conclusion and next actions

The SQL examples have been executed successfully as SQL statements, and the Postman collection JSON is syntactically valid. The Python API test run was blocked by DNS/network restrictions. Postman, Playwright, and manual execution remain pending.

This report deliberately separates completed checks from blocked and pending work. Do not present the unexecuted suites as passing in a CV or interview. After the pending runs are completed, update this report with the real run date, environment, totals, and evidence.
