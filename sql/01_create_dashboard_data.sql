DROP TABLE IF EXISTS team38.team38_taxi;

CREATE TABLE team38.team38_taxi AS
SELECT *
FROM public.taxi_small
DISTRIBUTED BY (pickup_zone_id);

ANALYZE team38.team38_taxi;

SELECT COUNT(*) AS total_rows
FROM team38.team38_taxi;
