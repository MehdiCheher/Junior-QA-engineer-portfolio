# BUG-001 — Product images do not match product names

## Environment
- Application: SauceDemo (https://www.saucedemo.com/)
- Test account: `problem_user`
- Browser: Opera GX version 157.0.8103.79
- Operating system: Windows 11

## Preconditions
- Open the SauceDemo application.
- Sign in using the `problem_user` demo account.

## Steps to reproduce
1. Open https://www.saucedemo.com/.
2. Sign in with the `problem_user` account.
3. Open the inventory page.
4. Compare each product image with its displayed product name.

## Expected result
Each product image should correspond to the product name displayed beside it.

## Actual result
I have observed that all product images on the inventory page appeared incorrect and did not correspond to their respective product names.

## Severity
To be assessed. The issue affects the accuracy of product visuals; assess its impact before assigning a final severity.

## Priority
To be assessed based on product impact and the team's release priorities.

## Evidence
Screenshot uploaded: [BUG-001-incorrect-products-images.png](evidence/BUG-001-incorrect-products-images.png)

![BUG-001 screenshot evidence](evidence/BUG-001-incorrect-products-images.png)

## Reproducibility
Observed during this test session. Repeat attempts have not yet been recorded.

## Status
Open — reproduced by the tester; screenshot evidence attached.

## Notes
This exploratory observation was made using the intentionally problematic `problem_user` demo account. It is separate from the 11 planned manual test cases, which were executed using the standard demo account and reported as Passed.
