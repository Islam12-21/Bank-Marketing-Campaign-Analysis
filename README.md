# Bank Marketing Analyst Project (Python + SQL)

**Goal:** Analyze drivers of term-deposit subscription (`y`) and propose actionable improvements for a phone campaign.

## Data
- UCI Bank Marketing `bank-additional-full.csv` (41,188 rows, 21 columns).
- Target: `y` (yes/no) → `y_bin`.

## Key insights (from analysis)
- Overall conversion rate ≈ **11.27%**.
- Channel effect: **cellular ≈ 14.74%** vs **telephone ≈ 5.23%**.
- Previous campaign outcome: **success ≈ 65.11%** vs failure ≈ 14.23% vs nonexistent ≈ 8.83%.
- Diminishing returns: conversion is highest at **1 contact (~13%)** and falls after ~3 contacts.

## SQL
SQLite queries in the notebook compute conversion rates by segment (month/job/contact/poutcome) and campaign buckets.

## Model
- Logistic regression baseline: **ROC-AUC ≈ 0.801** without `duration` (avoids leakage).
- Optional comparison with `duration` shows inflated metrics and demonstrates leakage awareness.

## Recommendation
Prioritize `poutcome=success` leads, prefer cellular contact when possible, and cap retries at ~3 contacts for most clients.


<img width="979" height="393" alt="image" src="https://github.com/user-attachments/assets/e2b2556a-d002-46a2-b503-31938359a79c" />


<img width="305" height="134" alt="image" src="https://github.com/user-attachments/assets/480acbc6-ab32-4fee-9010-919ad8e5b5c2" />
