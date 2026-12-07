# Test Plan — SauceDemo

## 1. Purpose
Define the scope, approach, resources, and completion criteria for a manual functional test of the SauceDemo demonstration store.

## 2. Test objectives
- Verify that a user can sign in with valid credentials.
- Check that invalid login attempts produce understandable feedback.
- Verify product listing, sorting, and cart interactions.
- Check required checkout fields and the order completion flow.
- Record reproducible defects with clear expected and actual results.

## 3. Application under test
- Application: SauceDemo
- URL: https://www.saucedemo.com/
- Environment: Public web demo; test in a current desktop browser.
- Test data: Use only the demo credentials and accounts documented by SauceDemo.

## 4. In scope
- Login and logout
- Inventory display and product sorting
- Add/remove products from cart
- Checkout information validation
- Checkout overview and completion

## 5. Out of scope
- Payment processing with real money
- Security penetration testing
- Load, stress, and performance testing
- Production systems or real customer data
- Browser/device combinations not actually tested

## 6. Test approach
Manual black-box functional testing. Follow the documented test cases, compare actual behaviour with expected results, and record evidence where practical. Include positive, negative, and boundary-oriented checks.

## 7. Entry criteria
- Demo site is reachable.
- A supported browser is available.
- Test cases and demo credentials are available.

## 8. Exit criteria
- All planned cases have an execution status.
- Failed or blocked cases include notes.
- Any observed defect has reproducible steps and supporting evidence.
- The execution record accurately reflects the work performed.

## 9. Risks and assumptions
- The public demo may change or become temporarily unavailable.
- Demo accounts may have intentionally different behaviours.
- Network or browser issues may affect results.
- Expected behaviour should be checked against the current application, not assumed.

## 10. Deliverables
Test scenarios, test cases, execution record, and bug reports for issues actually reproduced.

## 11. Approval
This is a personal learning project. It has no formal client or stakeholder approval.
