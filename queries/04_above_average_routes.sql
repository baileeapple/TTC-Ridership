-- Routes that carry more than double the system-wide average ridership.
-- Demonstrates a scalar subquery in the WHERE clause.
SELECT
    rank,
    route_number,
    route_name,
    route_type,
    ridership,
    ROUND(ridership / (SELECT AVG(ridership) FROM ridership), 2)
        AS times_average
FROM ridership
WHERE ridership > 2 * (SELECT AVG(ridership) FROM ridership)
ORDER BY ridership DESC;
