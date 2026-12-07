# SQL for QA — Data Validation Queries

## Objective
Demonstrate how SQL can help a tester inspect relational data and identify data-quality problems.

## Contents
- `qa_validation_queries.sql`: example validation queries for duplicate emails, orphan orders, invalid quantities/prices, totals, and missing customer fields.
- `sample_schema.sql`: small illustrative schema and sample data so the queries have a defined structure to run against.

## How to use
1. Open both SQL files in a SQL client that supports standard SQL (minor syntax adjustments may be needed for your database).
2. Create the sample tables and data using `sample_schema.sql`.
3. Run the validation queries.
4. Review returned rows and explain what each query is checking.

The sample data is fictional and is provided only for learning.
