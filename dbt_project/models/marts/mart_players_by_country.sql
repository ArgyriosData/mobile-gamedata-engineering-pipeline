SELECT
    country,
    COUNT(*) AS player_count
FROM {{ ref('stg_players') }}
GROUP BY
    country
ORDER BY
    player_count DESC
