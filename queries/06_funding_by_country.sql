-- Task 6: Geographic investment analysis
-- Total funding raised by companies in each country, highest first.

SELECT
    country_code,
    SUM(funding_total)
FROM
    company
GROUP BY
    country_code
ORDER BY
    SUM(funding_total) DESC;
