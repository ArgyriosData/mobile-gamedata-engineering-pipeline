SELECT
    event_id,
    player_id,
    event_timestamp,
    session_id,
    event_type
FROM {{ source('raw', 'events') }}
