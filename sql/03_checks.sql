SELECT
    'public.taxi_small' AS table_name,
    COUNT(*) AS row_count
FROM public.taxi_small

UNION ALL

SELECT
    'team38.team38_taxi',
    COUNT(*)
FROM team38.team38_taxi;


SELECT
    gp_segment_id,
    COUNT(*) AS row_count
FROM team38.team38_taxi
GROUP BY gp_segment_id
ORDER BY gp_segment_id;


SELECT
    MIN(row_count) AS min_rows,
    MAX(row_count) AS max_rows,
    ROUND(
        MAX(row_count)::numeric / NULLIF(MIN(row_count), 0),
        2
    ) AS max_min_ratio
FROM (
    SELECT
        gp_segment_id,
        COUNT(*) AS row_count
    FROM team38.team38_taxi
    GROUP BY gp_segment_id
) AS segment_counts;


SELECT
    sotdschemaname AS schema_name,
    sotdtablename AS table_name,
    pg_size_pretty(
        (
            COALESCE(sotdsize, 0)
            + COALESCE(sotdtoastsize, 0)
            + COALESCE(sotdadditionalsize, 0)
        )::bigint
    ) AS table_size
FROM gp_toolkit.gp_size_of_table_disk
WHERE
    (sotdschemaname = 'public' AND sotdtablename = 'taxi_small')
    OR
    (sotdschemaname = 'team38' AND sotdtablename = 'team38_taxi')
ORDER BY schema_name, table_name;


SELECT
    sodddatname AS database_name,
    pg_size_pretty(sodddatsize::bigint) AS database_size
FROM gp_toolkit.gp_size_of_database
WHERE sodddatname = current_database();
