-- Task 4: Industry influencers
-- People whose Twitter username starts with 'Silver'.

SELECT
    first_name,
    last_name,
    twitter_username
FROM
    people
WHERE
    twitter_username LIKE 'Silver%';
