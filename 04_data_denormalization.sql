/* DESNORMALIZAR DATOS: Cuando queremos tener los mismos datos en una sola vez (tabla) todos juntos*/

SELECT
orders.id AS order_id, 
items.display_name,
line_items.price,
orders.created_timestamp,
users.email_address

FROM orders
INNER JOIN users 
ON orders.user_id= users.id
INNER JOIN line_items
 ON orders.id= line_items.order_id
INNER JOIN items 
ON line_items.item_id= items.id;
/* SI ESTA CONSULTA LA QUEREMOS UTILIZAR CADA DIA UTILIZARIAMOS UN 
CREATE VIEW AL PRINCIPIO Y SOLO TENDRIAMOS QUE EJECUTAR NUESTRA VISTA Y NO LA CONSULTA COMPLETA*/
-- --------------------------------------------------

