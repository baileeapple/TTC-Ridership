-- Head-to-head: how do streetcars compare to regular buses on ridership?
-- Filters to just two categories, then shows distribution stats side by side.
SELECT
    route_type,
    COUNT(*)                  AS routes,
    MIN(ridership)            AS min_riders,
    ROUND(AVG(ridership))     AS avg_riders,
    quantile_cont(ridership, 0.5) :: INT AS median_riders,
    MAX(ridership)            AS max_riders
FROM ridership
WHERE route_type IN ('Streetcar', 'Bus')
GROUP BY route_type
ORDER BY avg_riders DESC;
