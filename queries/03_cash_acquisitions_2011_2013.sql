-- Task 3: Cash acquisitions in the post-recession period
-- Total value (USD) of cash-only acquisitions from 2011 to 2013, inclusive.

SELECT
    SUM(price_amount)
FROM
    acquisition
WHERE
    term_code = 'cash'
    AND (acquired_at >= '2011-01-01' AND acquired_at <= '2013-12-31');
