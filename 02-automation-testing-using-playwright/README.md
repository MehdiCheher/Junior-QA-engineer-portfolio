# Automation Testing Using Playwright

## Objective
Practise browser-based functional testing against the SauceDemo demo store using Playwright Test and TypeScript.

## Requirements
- Node.js
- npm
- Playwright browsers

## Setup
```bash
cd 02-automation-testing-using-playwright
npm install
npx playwright install chromium
```

## Run tests
Run the complete suite in headless mode:
```bash
npx playwright test
```

Run the suite with the browser visible:
```bash
npx playwright test --headed
```

Run only the login test:
```bash
npx playwright test -g "user can log in with valid demo credentials"
```

Open the HTML report after a test run:
```bash
npx playwright show-report
```

## Test coverage
The seven-test suite covers:
- Successful login
- Invalid login
- Inventory product display
- Sorting products by price (low to high)
- Adding a product to the cart
- Viewing a product in the cart
- Checkout validation when customer information is missing

## Local execution
Executed locally on Windows 11 using Chromium:
- Headless run: 7 passed, 0 failed
- Headed run: 7 passed, 0 failed

A deliberate test-script change was also used as a learning exercise: changing the expected login URL caused the login test to fail, while the actual application correctly navigated to the inventory page. The original assertion was restored, the login test passed, and the complete suite passed again.

## Learning notes
- A test describes an expected user-visible behaviour.
- Locators identify elements on the page.
- Assertions verify expected outcomes.
- Each test should be independent and use its own browser context.
- A failed test does not automatically mean the application has a defect; the test script and its expectations must also be investigated.
