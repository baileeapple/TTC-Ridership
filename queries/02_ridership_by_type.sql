-- Ridership summary grouped by route type.
-- Shows how many routes exist per category and what share of total ridership each carries.
-- Uses a window function (SUM OVER ()) to compute the grand total inline.
SELECT
    route_type,
    COUNT(*)                                           AS route_count,
    SUM(ridership)                                     AS total_ridership,
    ROUND(AVG(ridership))                              AS avg_ridership,
    MAX(ridership)                                     AS max_ridership,
    ROUND(100.0 * SUM(ridership) / SUM(SUM(ridership)) OVER (), 1)
                                                       AS pct_of_system
FROM ridership
GROUP BY route_type
ORDER BY total_ridership DESC;
