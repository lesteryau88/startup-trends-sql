-- Task 9: Investment strategy by fund activity
-- Average number of funding rounds per fund in each activity category,
-- rounded to a whole number, lowest first.

SELECT
    ROUND(AVG(investment_rounds)),
    CASE WHEN invested_companies >= 100 THEN 'high_activity'
    WHEN invested_companies >= 20 THEN 'middle_activity'
    ELSE 'low_activity'
    END AS activity
FROM
    fund
GROUP BY
    activity
ORDER BY
    AVG(investment_rounds) ASC;
