/* COMO CREAR UNA METRICA QUE NECEISTAMOS UTILIZAR*/

-- METRIC: Daily logged-in item view events
-- Objetivo: calcular las visualizaciones diarias
-- de productos por usuarios identificados.
-- Excluimos las cuentas con correo corporativo.
-- METRIC: Daily logged-in item viewing events
-- Visualizaciones diarias de productos por usuarios identificados.

WITH logged_in_view_events AS (
    SELECT
        id AS event_id,
        CAST(event_time AS DATE) AS event_date,
        user_id
    FROM events
    WHERE event_name = 'view_item'
),

real_users AS (
    SELECT *
    FROM users
    WHERE LOWER(email_address) NOT LIKE '%@hypotheticalwidgetshop.com'
),

item_viewing_metric AS (
    SELECT
        event_date,
        COUNT(event_id) AS logged_in_item_viewing_events
    FROM logged_in_view_events
    INNER JOIN real_users
        ON real_users.id = logged_in_view_events.user_id
    GROUP BY event_date
)

SELECT *
FROM item_viewing_metric
ORDER BY event_date DESC;

/*logged_in_view_events	Filtra los eventos view_item y convierte las fechas.
real_users	Excluye los usuarios con correos corporativos.
item_viewing_metric	Une las dos CTE anteriores mediante INNER JOIN, cuenta los eventos y agrupa por fecha.*/


