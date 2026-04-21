-- Bucket every route into a ridership tier with CASE, then count how many fall in each.
-- A classic analyst move: turn a continuous metric into human-friendly categories.
SELECT
    CASE
        WHEN ridership >= 20000 THEN '1. Heavy (20k+)'
        WHEN ridership >= 10000 THEN '2. Medium (10k-20k)'
        WHEN ridership >=  1000 THEN '3. Light (1k-10k)'
        ELSE                        '4. Very light (<1k)'
    END AS tier,
    COUNT(*)       AS num_routes,
    SUM(ridership) AS total_ridership
FROM ridership
GROUP BY tier
ORDER BY tier;
