# Ride-Hailing Data Analysis (SQL Server)

SQL Server analysis of a synthetic Uber-style ride-hailing dataset: 44 labelled queries answering 25 business questions on trips, riders, drivers, revenue and payments.

## Dataset

- About 20,000 trips and 2,000 users
- 8 tables: `trips`, `users`, `riders`, `drivers`, `payments`, `locations`, `reviews`, `cancellations`
- Four cities: Chicago, Houston, Los Angeles, New York
- The data is synthetic, not from a real company

## What the queries answer

**Trips and operations.** Trip counts by status (completed, cancelled, in progress), trips under high surge, busiest hours of the day, the hour with the worst cancellation rate, top pickup and drop-off zones and cities, and the most common cancellation reasons.

**Revenue and payments.** Average fare by payment method (cash, card, wallet), total revenue, refunded amount per month, monthly trips and revenue.

**Riders.** Riders who joined in 2023, first and most recent trip per rider, top and bottom 10 by rating, riders above and below the average rating, riders per city.

**Drivers.** Top 10 by revenue, top and bottom 10 by rating, drivers above and below the average rating, inactive drivers, and the most common vehicle make among active drivers.

**Quality.** Latest reviews with rating and comment, plus average fare, duration and distance per trip.

## Tools and techniques

SQL Server (T-SQL): joins across the 8 tables, subqueries, `GROUP BY`, `CASE WHEN`, and date functions. The data was cleaned, transformed and validated in SQL, and each query is kept short and readable so it can be reused.

## How to run it

1. Load the dataset into a database on SQL Server.
2. The script starts with `use company;`, which is the database name in the original environment. Change it to yours.
3. Run `ride_hailing_analysis.sql`. Every query has a comment above it saying what it answers.

## Post

Write-up with four highlighted queries: https://lnkd.in/p/dbZnWXcH
