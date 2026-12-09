# Manual Test Execution Record

**Application:** SauceDemo (https://www.saucedemo.com/)  
**Environment:** Opera GX version 157.0.8103.79 on Windows 11.  

## Execution results



| Test case | Status | Actual result / notes | Evidence |
|---|---|---|---|
| TC-01 | Passed | Valid login completed; no additional observations reported. | [Screenshot](evidence/TC-01-valid-login.png) |
| TC-02 | Passed | Invalid-password login was rejected; no additional observations reported. | [Screenshot](evidence/TC-02-invalid-password.png) |
| TC-03 | Passed | Login with both fields empty was rejected; no additional observations reported. | [Screenshot](evidence/TC-03-empty-login-fields.png) |
| TC-04 | Passed | Inventory page checks completed; no additional observations reported. | [Screenshot](evidence/TC-04-inventory-visible.png) |
| TC-05 | Passed | Products were reported sorted by name A–Z; no additional observations reported. | [Screenshot](evidence/TC-05-sort-products-a-z.png) |
| TC-06 | Passed | Products were reported sorted by price, low to high; no additional observations reported. | [Screenshot](evidence/TC-06-sort-price-low-to-high.png) |
| TC-07 | Passed | Product was reported successfully added to the cart; no additional observations reported. | [Screenshot](evidence/TC-07-add-product-to-cart.png) |
| TC-08 | Passed | Product was reported successfully removed from the cart; no additional observations reported. | [Screenshot](evidence/TC-08-remove-product-from-cart.png) |
| TC-09 | Passed | Checkout with required information fields empty was reported blocked as expected; no additional observations reported. | [Screenshot](evidence/TC-09-empty-checkout-fields.png) |
| TC-10 | Passed | Checkout was reported completed and a confirmation displayed; no additional observations reported. | [Screenshot](evidence/TC-10-complet-checkout.png) |
| TC-11 | Passed | Logout and restricted access to inventory while logged out were reported successful; no additional observations reported. | [Screenshot](evidence/TC-11-logout.png) |

## Summary

- Passed: 11
- Failed: 0
- Blocked: 0
- Not Run: 0

## Notes and limitations

- These results are based on my reported observations. A reviewer has not independently reproduced the manual tests.
- No defects were reported during the 11 planned test cases executed with the standard demo account.
- The screenshots are supporting evidence.


## Exploratory testing — problem_user

- Observation: All product images on the inventory page appeared not to match their displayed product names.
- Result: Reproduced by the tester during exploratory testing with the `problem_user` demo account.
- Bug report: [BUG-001 — Product images do not match product names](BUG-001-incorrect-product-images.md).
- Screenshot evidence: Pending upload; see the bug report.
- This exploratory observation is separate from the 11 planned test cases above.
