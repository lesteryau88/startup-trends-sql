-- Task 5: Finance influencers
-- People with 'money' anywhere in their Twitter username
-- whose last name starts with 'K'.

SELECT
    *
FROM
    people
WHERE
    twitter_username LIKE '%money%' AND last_name LIKE 'K%';
