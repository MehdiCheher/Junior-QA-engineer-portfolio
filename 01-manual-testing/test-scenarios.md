# Test Scenarios — SauceDemo

| ID | Area | Scenario | Type |
|---|---|---|---|
| TS-01 | Login | Sign in with valid demo credentials | Positive |
| TS-02 | Login | Attempt to sign in with an incorrect password | Negative |
| TS-03 | Login | Submit the login form with both required fields empty | Negative |
| TS-04 | Inventory | Verify that the inventory page and product cards are displayed after login | Positive |
| TS-05 | Inventory | Sort products by name from A to Z | Functional |
| TS-06 | Inventory | Sort products by price from low to high | Functional |
| TS-07 | Cart | Add a product to the shopping cart | Positive |
| TS-08 | Cart | Remove a product from the shopping cart | Positive |
| TS-09 | Checkout | Attempt to continue checkout with required customer information missing | Negative |
| TS-10 | Checkout | Complete checkout using valid demo information | Positive |
| TS-11 | Navigation / Session | Log out and verify that protected inventory content is not accessible while logged out | Positive / access control |

Each scenario is covered by the corresponding detailed test case in [test-cases.md](test-cases.md). The scenario IDs and test-case IDs are intentionally aligned.

These scenarios describe the planned checks. Execution outcomes are recorded separately in [execution-record.md](execution-record.md).
