SELECT
    acquisition_source,
    COUNT(*) AS player_count
FROM {{ ref('stg_players') }}
GROUP BY
    acquisition_source
