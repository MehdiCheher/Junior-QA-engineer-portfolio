# UI Test Automation — Playwright + TypeScript

## Objective
Practise browser-based functional testing against the SauceDemo demo store using Playwright Test and TypeScript.

## Requirements
- Node.js (LTS)
- npm
- Playwright browsers

## Setup
```bash
cd 03-playwright-typescript
npm install
npx playwright install
```

## Run tests
```bash
npx playwright test
npx playwright test --project=chromium
npx playwright show-report
```

## Test coverage
The starter suite covers login, invalid login, inventory display, sorting, cart interaction, and checkout navigation. Tests must be run locally; this repository does not claim that they have passed.

## Learning notes
- A test describes an expected user-visible behaviour.
- Locators identify elements on the page.
- Assertions verify expected outcomes.
- Each test should be independent and use its own browser context.
