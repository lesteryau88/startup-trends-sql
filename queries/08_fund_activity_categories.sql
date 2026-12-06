-- Task 8: Fund activity classification
-- high_activity:   100+ portfolio companies
-- middle_activity: 20-99 portfolio companies
-- low_activity:    fewer than 20

SELECT
    *,
    CASE WHEN invested_companies >= 100 THEN 'high_activity'
    WHEN invested_companies >= 20 THEN 'middle_activity'
    ELSE 'low_activity'
    END AS activity
FROM
    fund;
