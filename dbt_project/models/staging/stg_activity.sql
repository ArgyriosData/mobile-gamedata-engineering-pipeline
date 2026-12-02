SELECT
    player_id,
    activity_date,
    session_count,
    session_duration_minutes
FROM {{ source('raw', 'activity') }}
