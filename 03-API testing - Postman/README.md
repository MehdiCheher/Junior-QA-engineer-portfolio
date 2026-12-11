# API Testing — JSONPlaceholder

## Objective
Demonstrate basic REST API testing with Postman against the public JSONPlaceholder practice API.

## Base URL
https://jsonplaceholder.typicode.com

## Included requests
- GET /posts — retrieve the posts collection
- GET /posts/1 — retrieve one existing post
- GET /posts/999999 — check a not-found response
- POST /posts — practise sending a JSON request body (JSONPlaceholder simulates writes; it does not persist them)

## How to run
1. Import `JSONPlaceholder-Portfolio.postman_collection.json` into Postman.
2. Send each request.
3. Review status codes, response bodies, and the basic test scripts.
4. Record your own execution results; do not assume a response is successful without running it.

This is a public practice API, not a production service.
