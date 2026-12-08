# Manual Test Cases — SauceDemo

**Precondition:** The SauceDemo website is available. Use the current demo credentials shown on its login page.

| ID | Scenario | Steps | Expected result | Priority |
|---|---|---|---|---|
| TC-01 | Valid login | 1. Open the site. 2. Enter a valid demo username and password. 3. Select Login. | User is taken to the inventory page. | High |
| TC-02 | Invalid password | 1. Open the site. 2. Enter a valid demo username and an incorrect password. 3. Select Login. | Login is rejected and an understandable error is shown. | High |
| TC-03 | Empty login | 1. Open the site. 2. Leave username and password empty. 3. Select Login. | Login is rejected and required-field feedback is shown. | Medium |
| TC-04 | Inventory visible | 1. Log in with a valid demo account. | Inventory page and product cards are displayed. | High |
| TC-05 | Sort by name | 1. Open inventory. 2. Select Name (A to Z). | Products are ordered alphabetically by name. | Medium |
| TC-06 | Sort by price | 1. Open inventory. 2. Select Price (low to high). | Products are ordered by ascending price. | Medium |
| TC-07 | Add to cart | 1. Open inventory. 2. Add one product to the cart. | Cart badge updates and the selected product appears in the cart. | High |
| TC-08 | Remove from cart | 1. Add a product. 2. Open cart. 3. Remove that product. | Product is removed and cart contents update. | Medium |
| TC-09 | Required checkout fields | 1. Add a product and open checkout. 2. Leave required customer fields empty. 3. Continue. | Checkout does not proceed and validation feedback is shown. | High |
| TC-10 | Successful checkout | 1. Add a product. 2. Enter valid demo checkout information. 3. Continue. 4. Finish. | Order completion confirmation is displayed. | High |
| TC-11 | Logout and session access | 1. Log in and open inventory. 2. Open the menu and select Logout. 3. Verify that the login page is displayed. 4. Try to return to the protected inventory page while logged out. | User is logged out; protected inventory content is not accessible without logging in again. | High |

## Execution

Record actual results in [execution-record.md](execution-record.md). Do not mark a case Passed without executing it.
