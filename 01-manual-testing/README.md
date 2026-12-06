# 01 – Manual testing: e-commerce application

## Application under test
[ SauceDemo ](https://www.saucedemo.com/) is a demo shopping application intended for software testing practice.

This project focuses on the customer journey: signing in, browsing products, managing the cart, and completing checkout. Testing is performed against the publicly available demo application; behaviour may change over time.

## Scope

**In scope**
- Login validation
- Product listing and sorting
- Adding and removing cart items
- Cart contents and navigation
- Checkout form validation
- Order completion confirmation

**Out of scope**
- Payment-provider integration
- Real customer accounts or personal data
- Load, security, accessibility certification, or cross-browser coverage beyond explicitly recorded checks

## Project documents

- [Test plan](./test-plan.md)
- [Test scenarios](./test-scenarios.md)
- [Test cases](./test-cases.md)
- [Bug report template](./bug-report-template.md)
- [Execution record](./execution-record.md)

## Test data

The demo application provides public test accounts. Use the credentials displayed by the application or its login page. Do not use personal passwords or real customer information.

## Execution discipline

Test cases are initially marked **Not Run**. Update status, actual result, date, browser, and evidence only after executing each case. A defect report should describe an observed and reproducible issue; do not report expected demo limitations as bugs without confirming the requirement.

## Environment record

Fill this in when executing:
- Date:
- Operating system:
- Browser and version:
- Application URL:
- Tester:
- Build/version (if shown):
