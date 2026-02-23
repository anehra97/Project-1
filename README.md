# Real-Time SQL Analytics Case Pack (Q1–Q10)

## Overview
This project contains a set of 10 “real-time” SQL business analysis requirements and their corresponding SQL solutions.  
The questions focus on customer performance, product revenue, demand patterns, city/category contribution, and monthly trends — using practical filtering rules and CASE-based classification.

## Repository Structure
- `requirement.sql` → Problem statements (Q1–Q10) and business rules
- `data.sql` → Dataset / table creation + inserts (source data to run queries)
- `Solution.sql` → SQL answers to Q1–Q10

## Skills Demonstrated
- Aggregations: `SUM`, `COUNT`, `AVG`
- Grouping and reporting at different grains (city, customer type, category, product, month)
- Business segmentation using `CASE WHEN` (Elite/Valuable, High/Medium/Low demand, Platinum/Gold/Silver, etc.)
- Filtering using `LIKE`, `IN`, date ranges, and numeric thresholds
- Ordering and output formatting for business reporting
- Multi-condition logic (e.g., “more than 1 order”, “total quantity thresholds”, “metro vs non-metro”)

## Business Questions Covered (Q1–Q10)
1. Customer performance by city & customer type + customer tiering (Elite/Valuable/Normal)
2. Product revenue and demand classification (High/Medium/Low demand) for Jan–Feb 2024
3. Premium customer contribution by city + spending tier (Platinum/Gold/Silver)
4. Category sales health check + AOV health (Excellent/Good/Needs Improvement)
5. Customer frequency & value segmentation (Frequent High-Value / Frequent Low-Value / Occasional)
6. Monthly & category sales trend for 2024 + performance tiering
7. Metro vs Non-Metro revenue analysis by category
8. Customer loyalty by type & city using quantity-based tiers
9. City-wise product sales contribution for Regular customers
10. Customer & category profitability overview using amount/quantity thresholds

## How to Run
1. Run `data.sql` to create/populate tables
2. Review requirements in `requirement.sql`
3. Run queries in `Solution.sql` (Q1 → Q10)

## Notes
- The classifications are rule-based using CASE logic to simulate real business reporting needs.
- This repo is designed as a practice + portfolio project to demonstrate structured SQL analysis.
