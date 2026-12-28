-- CREAR METRICA DE NEGOCIO, TASA DE ACTIVACION 



SELECT
    user_id,
    MIN(CAST(event_time AS DATE)) AS first_login_time
FROM events
WHERE event_name = 'login_success'
    AND NULLIF(user_id, '') IS NOT NULL
GROUP BY user_id;
-- CTE PARA VER EL EVENTO DE ACTIVACION

-- PRIMER INICIO DE SESION POR USUARIO

WITH first_login AS (
    SELECT
        user_id,
        MIN(CAST(event_time AS DATETIME)) AS first_login_time
    FROM events
    WHERE event_name = 'login_success'
        AND NULLIF(user_id, '') IS NOT NULL
    GROUP BY user_id
),

-- ACTIVACION DEL USUARIO DENTRO DE LOS 7 DIAS

activation AS (
    SELECT
        f.user_id,
        f.first_login_time,
        MIN(CAST(e.event_time AS DATETIME)) AS first_cart_time
    FROM first_login AS f
    LEFT JOIN events AS e
        ON f.user_id = e.user_id
        AND e.event_name = 'add_to_cart'
        AND CAST(e.event_time AS DATETIME) >= f.first_login_time
        AND CAST(e.event_time AS DATETIME) <=
            DATE_ADD(f.first_login_time, INTERVAL 7 DAY)
    GROUP BY
        f.user_id,
        f.first_login_time
)
SELECT * FROM activation;

-- TASA DE ACTIVACION DIARIA

-- METRICA DE ACTIVACION DE USUARIOS EN 7 DIAS

-- 1. Fecha de registro y fecha limite de activacion

WITH user_activation AS (
    SELECT
        id AS user_id,
        CAST(created_timestamp AS DATETIME) AS created_time,
        DATE_ADD(CAST(created_timestamp AS DATETIME),
                 INTERVAL 7 DAY) AS activation_deadline
    FROM users
),

-- 2. Primera vez que cada usuario añade un articulo al carrito

first_add_to_cart AS (
    SELECT
        user_id,
        MIN(CAST(event_time AS DATETIME)) AS first_cart_time
    FROM events
    WHERE event_name = 'add_to_cart'
        AND NULLIF(user_id, '') IS NOT NULL
    GROUP BY user_id
),

-- 3. Fecha del primer pedido de cada usuario

first_order AS (
    SELECT
        user_id,
        MIN(CAST(created_timestamp AS DATETIME)) AS first_order_time
    FROM orders
    GROUP BY user_id
),

-- 4. Unimos las CTE y comprobamos si se cumplen las condiciones
-- CASE WHEN devuelve 1 si se cumple la condicion y 0 si no.

activation AS (
    SELECT
        u.user_id,
        u.created_time,
        u.activation_deadline,
        c.first_cart_time,
        o.first_order_time,

        CASE
            WHEN c.first_cart_time BETWEEN u.created_time
                                       AND u.activation_deadline
            THEN 1
            ELSE 0
        END AS cart_activation,

        CASE
            WHEN o.first_order_time BETWEEN u.created_time
                                        AND u.activation_deadline
            THEN 1
            ELSE 0
        END AS order_activation

    FROM user_activation AS u
    LEFT JOIN first_add_to_cart AS c
        ON u.user_id = c.user_id
    LEFT JOIN first_order AS o
        ON u.user_id = o.user_id
)

-- 5. Calculamos las tasas de activacion mensuales
-- AVG de valores 0 y 1 multiplicado por 100 da un porcentaje.

SELECT
    DATE_FORMAT(created_time, '%Y-%m') AS activation_month,
    COUNT(*) AS total_users,
    ROUND(AVG(cart_activation) * 100, 2) AS cart_activation_rate,
    ROUND(AVG(order_activation) * 100, 2) AS order_activation_rate
FROM activation
GROUP BY activation_month
ORDER BY activation_month;