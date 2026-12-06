-- Task 7: Funding round volatility
-- Smallest and largest round on each date, keeping only dates where the
-- smallest round is non-zero and differs from the largest.

SELECT
    funded_at,
    MIN(raised_amount),
    MAX(raised_amount)
FROM
    funding_round
GROUP BY
    funded_at
HAVING
    MIN(raised_amount) <> MAX(raised_amount) AND MIN(raised_amount) <> 0;
