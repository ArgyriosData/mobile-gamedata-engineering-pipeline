SELECT
    player_id,
    install_date,
    country,
    acquisition_source,
    device
FROM {{ source('raw', 'players') }}
