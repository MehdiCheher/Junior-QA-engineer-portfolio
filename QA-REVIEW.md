# Portfolio Test Execution and Review Report

**Review date:** 2026-12-07  
**Latest successful CI run:** [GitHub Actions run #47831974087](https://github.com/MehdiCheher/Junior-QA-engineer-portfolio/actions/runs/47831974087)  
**Commit tested:** `cc62e7bc963026af0d8aeb40df4bd41c3e5ee65a`

## 1. Execution summary

| Area | Result | Details |
|---|---|---|
| Python + pytest API tests | **Passed** | 4 passed |
| Playwright + TypeScript UI tests | **Passed** | 7 passed |
| Postman + Newman API collection | **Passed** | 8 assertions, 0 failed |
| SQL validation | **Executed successfully** | All 5 queries ran |
| Manual testing | **Reported as passed** | 11 manual test cases reported passed; see execution record for qualification and evidence follow-up |

All four automated/SQL jobs in the latest GitHub Actions run completed successfully. The results below are from the workflow logs, not estimated or example output.

## 2. Python + pytest — 4 passed

The GitHub Actions runner installed the dependencies and executed the API tests against JSONPlaceholder.

- `test_get_posts_returns_successful_response` — Passed
- `test_get_existing_post_contains_expected_fields` — Passed
- `test_get_missing_post_returns_not_found` — Passed
- `test_create_post_returns_submitted_data` — Passed

**Result:** 4 passed in 0.29 seconds.

The POST endpoint is simulated by JSONPlaceholder; it does not permanently store the created resource.

## 3. Playwright + TypeScript — 7 passed

The GitHub Actions runner installed Chromium and ran the browser automation suite against SauceDemo.

- Valid login — Passed
- Invalid password feedback — Passed
- Inventory product cards — Passed
- Price sorting — Passed
- Add product to cart — Passed
- View product in cart — Passed
- Checkout required-field validation — Passed

**Result:** 7 passed in 4.0 seconds.

These results apply to the Chromium browser and the public demo application at the time of execution. They do not imply coverage of every browser, device, or application behaviour.

## 4. Postman + Newman — 8 assertions passed

Newman imported and executed the Postman collection successfully.

**Result:** 8 assertions executed, 0 failed.

The collection includes checks for:
- Successful list retrieval and array response
- Existing post response and required fields
- Missing post response
- Simulated post creation and returned submitted values

## 5. SQL validation — 5 queries executed

The sample schema and fictional data were loaded into SQLite. All five validation queries executed.

| Query | Rows returned | Interpretation |
|---|---:|---|
| Duplicate email addresses | 1 | One email value is duplicated in the sample data |
| Orders without a matching customer | 0 | No orphan order exists in the supplied sample |
| Invalid quantities or prices | 1 | One sample order has a zero quantity |
| Stored total differs from calculated total | 1 | One sample order total differs from quantity × unit price |
| Missing customer information | 1 | One sample customer has a missing full name |

These are intentionally included data-quality examples in the fictional practice dataset, not defects discovered in a real business system.

## 6. Manual testing — tester-reported results

The tester has reported completing all 11 manual test cases on SauceDemo, with 11 Passed, 0 Failed, and 0 Blocked. The results are recorded in `01-manual-testing/execution-record.md`.

The execution record identifies these as tester-reported outcomes, not independently reproduced or reviewer-observed results. Browser name/version, operating system, and individual execution dates were not recorded. Screenshot evidence has not yet been added to the repository. Add genuine screenshots and the missing environment details when available. No defects were reported.

## 7. Environment note

An initial local pytest attempt in the restricted review environment could not resolve the external JSONPlaceholder hostname. That local attempt was blocked by network/DNS access and did not evaluate the assertions. The subsequent GitHub Actions run had network access and successfully executed all four pytest tests.

An early CI attempt also exposed a setup issue: `npm ci` requires a lockfile, which the project did not yet contain. The workflow was corrected to use `npm install`; the later full CI runs passed.

## 8. Conclusion

The automated API and UI suites have been executed successfully in GitHub Actions, the Postman collection has passed all eight assertions, and the SQL validation queries have run successfully.

The remaining portfolio activity is manual test execution and evidence capture. Until that is completed, the manual test section should continue to show Not Run. No real application defects are claimed by this report.
