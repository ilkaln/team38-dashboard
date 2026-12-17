SELECT
    COUNT(*) AS total_trips,
    ROUND(SUM(amount_cents)::numeric / 100, 2) AS total_revenue,
    ROUND(AVG(trip_distance)::numeric, 2) AS avg_distance
FROM team38.team38_taxi;


SELECT
    vendor_id,
    COUNT(*) AS trip_count,
    ROUND(SUM(amount_cents)::numeric / 100, 2) AS revenue
FROM team38.team38_taxi
GROUP BY vendor_id
ORDER BY vendor_id;


SELECT
    pickup_day,
    COUNT(*) AS trip_count
FROM team38.team38_taxi
WHERE pickup_day >= DATE '2024-01-01'
  AND pickup_day < DATE '2024-02-01'
GROUP BY pickup_day
ORDER BY pickup_day;
