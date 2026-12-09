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
Medium — the incorrect images reduce the accuracy of product information and affect the shopping experience, but do not prevent the user from completing a purchase.

## Priority
High — the mismatch could mislead customers when choosing products and should be addressed promptly.

## Evidence
Screenshot uploaded: [BUG-001-incorrect-products-images.png](evidence/BUG-001-incorrect-products-images.png)

![BUG-001 screenshot evidence](evidence/BUG-001-incorrect-products-images.png)

## Reproducibility
Occurs in every test session (100% reproducible).

## Status
Open

## Notes
This exploratory observation was made using the intentionally problematic `problem_user` demo account. It is separate from the 11 planned manual test cases, which were executed using the standard demo account and reported as Passed.
