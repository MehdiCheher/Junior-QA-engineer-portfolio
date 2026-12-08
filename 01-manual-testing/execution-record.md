# Manual Test Execution Record

**Application:** SauceDemo (https://www.saucedemo.com/)  
**Environment:** Opera GX on Windows 11. The exact browser version was not recorded.  
**Execution reporting:** The tester reported these results during guided execution on 7 December 2026; individual test execution dates were not recorded.

## Execution results

The statuses below reflect the results reported by the tester. The tester reported no additional observations for any case.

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

- These results are based on the tester's reported observations. A reviewer has not independently reproduced the manual tests.
- No defects were reported during this execution.
- Screenshots for all 11 test cases are uploaded in the [evidence folder](evidence/README.md).
- Environment recorded: Opera GX on Windows 11. The exact Opera GX version and individual execution dates are not available.
- The screenshots are supporting evidence; the execution statuses remain tester-reported outcomes.
