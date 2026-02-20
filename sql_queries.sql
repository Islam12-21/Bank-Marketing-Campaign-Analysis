-- 01_month_ranking
SELECT
  month,
  COUNT(*) AS n,
  ROUND(100.0 * AVG(CASE WHEN y='yes' THEN 1 ELSE 0 END), 2) AS conv_rate_pct
FROM bank
GROUP BY month
ORDER BY conv_rate_pct DESC;

-- 02_job_ranking
SELECT
  job,
  COUNT(*) AS n,
  ROUND(100.0 * AVG(CASE WHEN y='yes' THEN 1 ELSE 0 END), 2) AS conv_rate_pct
FROM bank
GROUP BY job
ORDER BY conv_rate_pct DESC;

-- 03_contact_channel
SELECT
  contact,
  COUNT(*) AS n,
  ROUND(100.0 * AVG(CASE WHEN y='yes' THEN 1 ELSE 0 END), 2) AS conv_rate_pct
FROM bank
GROUP BY contact
ORDER BY conv_rate_pct DESC;

-- 04_poutcome
SELECT
  poutcome,
  COUNT(*) AS n,
  ROUND(100.0 * AVG(CASE WHEN y='yes' THEN 1 ELSE 0 END), 2) AS conv_rate_pct
FROM bank
GROUP BY poutcome
ORDER BY conv_rate_pct DESC;

-- 05_campaign_buckets
SELECT
  CASE
    WHEN campaign = 1 THEN '1'
    WHEN campaign BETWEEN 2 AND 3 THEN '2-3'
    WHEN campaign BETWEEN 4 AND 5 THEN '4-5'
    ELSE '6+'
  END AS campaign_bucket,
  COUNT(*) AS n,
  ROUND(100.0 * AVG(CASE WHEN y='yes' THEN 1 ELSE 0 END), 2) AS conv_rate_pct
FROM bank
GROUP BY campaign_bucket
ORDER BY
  CASE campaign_bucket
    WHEN '1' THEN 1
    WHEN '2-3' THEN 2
    WHEN '4-5' THEN 3
    ELSE 4
  END;

-- 06_best_segments_job_poutcome
SELECT
  job,
  poutcome,
  COUNT(*) AS n,
  ROUND(100.0 * AVG(CASE WHEN y='yes' THEN 1 ELSE 0 END), 2) AS conv_rate_pct
FROM bank
GROUP BY job, poutcome
HAVING n >= 50
ORDER BY conv_rate_pct DESC
LIMIT 20;

