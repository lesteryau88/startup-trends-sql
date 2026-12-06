-- Task 1: Startup landscape
-- How many companies have closed down?

SELECT
    COUNT(*)
FROM
    company
WHERE
    status = 'closed';
