WITH base AS (
    SELECT
        player_id,
        acquisition_source
    FROM {{ ref('stg_players') }}
),

un_purchasers AS (
    SELECT DISTINCT
        player_id
    FROM {{ ref('stg_purchases') }}
),

purchasers_source AS (
    SELECT
        b.player_id,
        b.acquisition_source
    FROM base AS b
    JOIN un_purchasers AS up
        USING (player_id)
),

total_players AS (
    SELECT
        acquisition_source,
        COUNT(*) AS total_players
    FROM base
    GROUP BY 1
),

paying_players AS (
    SELECT
        acquisition_source,
        COUNT(*) AS paying_players
    FROM purchasers_source
    GROUP BY 1
)

SELECT
    acquisition_source,
    total_players,
    COALESCE(paying_players, 0) AS paying_players
FROM total_players
LEFT JOIN paying_players
    USING (acquisition_source)
