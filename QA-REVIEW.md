# Portfolio Test Execution and Review Report

**Review date:** 2026-12-08  
**Latest successful CI run:** [GitHub Actions run #47831974087](https://github.com/MehdiCheher/Junior-QA-engineer-portfolio/actions/runs/47831974087)  
**Commit tested:** `cc62e7bc963026af0d8aeb40df4bd41c3e5ee65a`

## 1. Execution summary

| Area | Result | Details |
|---|---|---|
| Manual testing | **Tester-reported passed** | 11 test cases reported passed; screenshot files for all 11 cases are uploaded. See the execution record for qualifications. |
| Automation Testing Using Playwright | **Passed** | 7 passed |
| API Testing — Postman | **Passed** | 8 assertions, 0 failed |
| API Testing — Python, pytest | **Passed** | 4 passed |
| SQL | **Executed successfully** | All 5 validation queries ran |

All four automated/SQL jobs in the recorded GitHub Actions run completed successfully. The results below are from the workflow logs, not estimated or example output.

## 2. Manual Testing — SauceDemo

I have reported completing all 11 manual test cases on SauceDemo, with 11 Passed, 0 Failed, and 0 Blocked. The results and links to the corresponding screenshot files are recorded in [execution-record.md](01-manual-testing/execution-record.md).

The recorded environment is Opera GX on Windows 11. The exact browser version and individual execution dates were not recorded. No defects were reported in the 11 planned test cases.

The screenshot directory contains one uploaded PNG file for each of the 11 test cases, in addition to its README. File presence and filenames were checked against the repository listing.

A separate exploratory observation using the intentionally problematic `problem_user` demo account is documented in [BUG-001-incorrect-product-images.md](01-manual-testing/BUG-001-incorrect-product-images.md). It is separate from the 11 planned test cases.

## 3. Automation Testing Using Playwright

The GitHub Actions runner installed Chromium and ran the browser automation suite against SauceDemo.

- Valid login — Passed
- Invalid password feedback — Passed
- Inventory product cards — Passed
- Price sorting — Passed
- Add product to cart — Passed
- View product in cart — Passed
- Checkout required-field validation — Passed

**CI result:** 7 passed.

The user also executed the suite locally on Windows 11:
- Headless run: 7 passed, 0 failed
- Headed run: 7 passed, 0 failed

These results apply to the Chromium browser and the public demo application at the time of execution. They do not imply coverage of every browser, device, or application behaviour.

## 4. API Testing — Postman

Newman imported and executed the Postman collection successfully.

**CI result:** 8 assertions executed, 0 failed.

The collection includes checks for:
- Successful list retrieval and array response
- Existing post response and required fields
- Missing post response
- Simulated post creation and returned submitted values

The POST endpoint is simulated by JSONPlaceholder; it does not permanently store the created resource.

## 5. API Testing — Python, pytest

The GitHub Actions runner installed the dependencies and executed the API tests against JSONPlaceholder.

- `test_get_posts_returns_successful_response` — Passed
- `test_get_existing_post_contains_expected_fields` — Passed
- `test_get_missing_post_returns_not_found` — Passed
- `test_create_post_returns_submitted_data` — Passed

**CI result:** 4 passed.

The user also executed the tests locally in PyCharm on Windows 11:
- 4 passed
- 0 failed

The POST endpoint is simulated by JSONPlaceholder; it does not permanently store the created resource.

## 6. SQL

The sample schema and fictional data were loaded into SQLite. All five validation queries executed.

| Query | Rows returned | Interpretation |
|---|---:|---|
| Duplicate email addresses | 1 | One email value is duplicated in the sample data |
| Orders without a matching customer | 0 | No orphan order exists in the supplied sample |
| Invalid quantities or prices | 1 | One sample order has a zero quantity |
| Stored total differs from calculated total | 1 | One sample order total differs from quantity × unit price |
| Missing customer information | 1 | One sample customer has a missing full name |

The user also executed all five queries locally in DB Browser for SQLite and confirmed that the results matched expectations.

These are intentionally included data-quality examples in the fictional practice dataset, not defects discovered in a real business system.

## 7. Environment note

An initial local pytest attempt in the restricted review environment could not resolve the external JSONPlaceholder hostname. That local attempt was blocked by network/DNS access and did not evaluate the assertions. The subsequent GitHub Actions run had network access and successfully executed all four pytest tests.

An early CI attempt also exposed a setup issue: `npm ci` requires a lockfile, which the project did not yet contain. The workflow was corrected to use `npm install`; the later full CI run passed.

## 8. Conclusion

The recorded automated API and UI suites have been executed successfully in GitHub Actions. The Postman collection passed all eight assertions, the five SQL validation queries executed successfully, and the manual test execution record contains 11 tester-reported Passed outcomes supported by 11 uploaded screenshot files.
