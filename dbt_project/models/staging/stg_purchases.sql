SELECT
    transaction_id,
    player_id,
    purchase_timestamp,
    purchase_amount,
    currency
FROM {{ source('raw', 'purchases') }}
