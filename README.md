# Exploring Startup Trends with SQL

SQL analysis of a startup and venture-capital database: company outcomes, funding by sector and country, acquisitions, investor activity and founder education. Each task answers a business question from a (fictional) investment research firm's clients.

TripleTen AI/ML Engineering program, Sprint 7: Data Collection and Storage (SQL). Written for PostgreSQL.

## Database

| Table | Contents |
|---|---|
| `company` | Startups: name, category, status (operating / acquired / closed), country, total funding |
| `funding_round` | Individual funding rounds: company, date, amount raised, first/last-round flags |
| `fund` | Venture funds: number of portfolio companies and funding rounds participated in |
| `acquisition` | Acquisitions: price, payment type (cash / stock), date |
| `people` | Employees: name, company, Twitter username |
| `education` | Degrees held by each person |

The database was hosted on TripleTen's platform, so the data is not included; the queries are.

## Queries

| # | Business question | SQL concepts | File |
|---|---|---|---|
| 1 | How many startups have closed down? | `COUNT`, `WHERE` | [01](queries/01_closed_companies.sql) |
| 2 | How much have US news companies raised? | multiple conditions, `ORDER BY` | [02](queries/02_us_news_funding.sql) |
| 3 | Total value of cash acquisitions, 2011–2013 | `SUM`, date ranges | [03](queries/03_cash_acquisitions_2011_2013.sql) |
| 4 | Who has a Twitter handle starting with "Silver"? | `LIKE` prefix match | [04](queries/04_silver_twitter_handles.sql) |
| 5 | Finance influencers: "money" in the handle, last name starting with K | `LIKE` with wildcards, `AND` | [05](queries/05_finance_influencers.sql) |
| 6 | Which countries attract the most funding? | `GROUP BY`, `SUM`, sorting by aggregate | [06](queries/06_funding_by_country.sql) |
| 7 | Which dates show the widest spread between small and large rounds? | `MIN`/`MAX`, `HAVING` | [07](queries/07_funding_round_volatility.sql) |
| 8 | Classify funds as high / middle / low activity | `CASE` | [08](queries/08_fund_activity_categories.sql) |
| 9 | Do more active funds join more rounds? | `CASE` + `GROUP BY`, `ROUND(AVG())` | [09](queries/09_rounds_by_activity.sql) |
| 10 | How educated were employees at startups that closed after one round? | nested subqueries, `JOIN`, derived table | [10](queries/10_education_at_failed_startups.sql) |

### Highlight: task 10

The hardest task combines three levels of nesting:

```sql
SELECT AVG(t.total_degree_type)
FROM (SELECT p.id,
      COUNT(e.degree_type) AS total_degree_type
      FROM people AS p JOIN education AS e ON p.id = e.person_id
      WHERE company_id IN (SELECT id
                           FROM company
                           WHERE id IN (SELECT company_id
                                        FROM funding_round
                                        WHERE is_first_round = 1 AND is_last_round = 1)
                           AND status = 'closed')
      GROUP BY p.id) AS t;
```

1. **Innermost:** companies whose only funding round was both their first and last.
2. **Middle:** of those, the ones that closed down.
3. **Outer:** count each employee's degrees, then average across employees.

Because this uses an inner `JOIN`, employees with no education records are left out, so the result is the average among employees who have at least one degree on file. Using a `LEFT JOIN` would count them as zero and give a lower average.

## Key findings

| # | Result |
|---|---|
| 1 | **2,584 companies** in the database have closed down |
| 3 | Cash acquisitions from 2011 to 2013 totalled about **$137.8 billion** |
| 4 | **3 people** have a Twitter handle starting with "Silver" |
| 5 | **1 person** matches both "money" in the handle and a last name starting with K |
| 9 | Average funding rounds per fund: **2** (low activity), **51** (middle), **252** (high) |
| 10 | Employees at startups that closed after one round held **1.23 degrees** on average |

**Fund strategy (task 9):** more active funds don't just invest in more companies, they take part in vastly more rounds: high-activity funds average about 125× as many rounds as low-activity funds. That points to a follow-on strategy, where large funds keep backing their portfolio companies round after round, while small funds tend to make one-off bets.

**Education (task 10):** 1.23 degrees per employee is a baseline for failed startups; the natural next query is the same calculation for acquired or still-operating companies, to test whether education levels actually differ.

Results for tasks 2, 6, 7 and 8 are row-level tables and are not reproduced here.

## Notes

- **Task 5 correction:** the original condition was `last_name LIKE '%K%'`, which matches a capital K anywhere in the name (e.g. "McKay"). The task asks for last names *starting* with K, so it is now `LIKE 'K%'`. On this database both versions return the same single person, so the result is unchanged.
- **Task 3:** the date filter `acquired_at <= '2013-12-31'` is correct for a `date` column. If the column held timestamps, `acquired_at < '2014-01-01'` would be needed to include deals made during the day on December 31.
- All queries were checked against a mock PostgreSQL database with the same table structure, to confirm they run and return the expected shape of results.
