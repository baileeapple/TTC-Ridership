-- The 10 busiest TTC surface routes by typical weekday boardings.
-- A classic "top N" query: ORDER BY on a numeric column, LIMIT to cut the tail.
SELECT
    rank,
    route_number,
    route_name,
    route_type,
    ridership
FROM ridership
ORDER BY ridership DESC
LIMIT 10;
