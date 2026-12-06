-- Task 2: Sector analysis for a US investor
-- Funding raised by news-related companies in the USA, largest first.

SELECT
    funding_total
FROM
    company
WHERE
    category_code = 'news' AND country_code = 'USA'
ORDER BY
    funding_total DESC;
