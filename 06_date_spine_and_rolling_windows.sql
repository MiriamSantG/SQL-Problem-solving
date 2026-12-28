WITH RECURSIVE view_events AS (
    SELECT
        CAST(event_time AS DATE) AS event_date,
        NULLIF(user_id, '') AS user_id
    FROM events
    WHERE event_name = 'view_item'
),

date_limits AS (
    SELECT
        MIN(event_date) AS first_date,
        MAX(event_date) AS last_date
    FROM view_events
),

dates AS (
    SELECT first_date AS ds
    FROM date_limits

    UNION ALL

    SELECT DATE_ADD(ds, INTERVAL 1 DAY)
    FROM dates
    CROSS JOIN date_limits
    WHERE ds < last_date
)

SELECT
    d.ds AS report_date,

    COUNT(DISTINCT CASE
        WHEN e.event_date >= DATE_SUB(d.ds, INTERVAL 6 DAY)
        THEN e.user_id
    END) AS unique_users_7_days,

    COUNT(DISTINCT e.user_id) AS unique_users_28_days

FROM dates AS d
LEFT JOIN view_events AS e
    ON e.event_date BETWEEN
        DATE_SUB(d.ds, INTERVAL 27 DAY) AND d.ds

GROUP BY d.ds
ORDER BY d.ds;


