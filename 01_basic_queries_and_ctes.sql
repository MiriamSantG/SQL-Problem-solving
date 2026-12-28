-- FILTRAR PRODUCTOS POR CATEGORIA 
SELECT DISTINCT category , id 
From items
;

-- CONTAR PRODUCTOS POR DIA 
SELECT COUNT(id) AS total_orders, DATE(created_timestamp) AS date
FROM orders
Group by DATE(created_timestamp) ;

-- CLASIFICAR PRODUCTOS CON CASE O IF

SELECT id, list_price , -- HATY QUE PONER COMA DESPUES DE SELECT PARA CASE 
CASE 
WHEN list_price < 25 THEN 'low'
WHEN list_price  >= 25 AND list_price  <= 50 THEN 'medium'
WHEN list_price > 50 AND list_price <= 100 THEN 'high'
ELSE 'super-high'
END bucket_price
FROM items
ORDER BY list_price
;

-- CALCULAR PARA CADA USER LA MEDIA SEGUN PEDIDOS POR ORDEN
-- USANDO CTE 
WITH  user_productos AS -- COMO QUIERO LLAMAR MI TABLA
(SELECT o.user_id ,  
COUNT(l.id) AS total_items, -- CONTAR TODOS LOS PRODUCTOS
o.id   -- EL ID DE CADA ORDER
FROM orders o -- PORQUE ME INTERESAN TODOS LOS CLIENTES 
LEFT JOIN  line_items l  
ON l.order_id = o.id
GROUP BY o.user_id, o.id) 

SELECT
    user_id,
    AVG(total_items) AS items_avg
FROM user_productos
GROUP BY user_id; -- ESTA SERIA NUESTRA SUBTABLA CON LA QUE TRABAJARÇÇ

-- SOLUCION 

WITH ItemCount AS ( -- CTE: cuenta los productos de cada pedido
    SELECT
        order_id,
        COUNT(*) AS items_ordered
    FROM line_items
    GROUP BY order_id
)

SELECT
    u.id AS user_id,
    AVG(ic.items_ordered) AS avg_items_ordered
FROM users u
LEFT JOIN orders o
    ON u.id = o.user_id
LEFT JOIN ItemCount ic
    ON o.id = ic.order_id
GROUP BY u.id;
