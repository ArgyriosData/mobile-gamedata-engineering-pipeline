WITH base AS (
    SELECT
        player_id,
        acquisition_source
    FROM {{ ref('stg_players') }}
),

purchasers AS (
    SELECT
        player_id,
        SUM(purchase_amount) AS purchase_amount
    FROM {{ ref('stg_purchases') }}
    GROUP BY 1
),

purchasers_source AS (
    SELECT
        b.player_id,
        b.acquisition_source,
        p.purchase_amount
    FROM base AS b
    JOIN purchasers AS p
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
        COUNT(*) AS paying_players,
        SUM(purchase_amount) AS total_revenue
    FROM purchasers_source
    GROUP BY 1
),

summary AS (
    SELECT
        acquisition_source,
        total_players,
        COALESCE(paying_players, 0) AS paying_players,
        COALESCE(total_revenue, 0) AS total_revenue
    FROM total_players
    LEFT JOIN paying_players
        USING (acquisition_source)
)

SELECT
    acquisition_source,
    paying_players,
    total_revenue,
    ROUND(total_revenue / NULLIF(paying_players, 0), 2) AS ARPPU
FROM summary
ORDER BY 4 DESC
