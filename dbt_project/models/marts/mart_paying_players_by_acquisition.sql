WITH base AS (
    SELECT DISTINCT
        p.player_id,
        p.acquisition_source
    FROM {{ ref('stg_purchases') }} AS pu
    JOIN {{ ref('stg_players') }} AS p
        USING (player_id)
)

SELECT
    acquisition_source,
    COUNT(*) AS paying_players
FROM base
GROUP BY 1
ORDER BY 2 DESC
