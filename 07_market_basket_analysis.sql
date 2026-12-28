/* Market Basket Analysis (análisis de la cesta de compra)Productos que se venden conjuntamente*/
-- Identificar los productos que pertenecen al mismo pedido mediante un SELF JOIN.

SELECT a.order_id ,
a.item_id AS main_product, -- PRODUCTO PRINCIPAL
b.item_id AS second_product -- PRODUCTO RELACIONADO
FROM line_items AS a 
INNER JOIN  line_items AS b
ON a.order_id=b.order_id 
AND a.item_id<>b.item_id -- QUE LOS ITEMS NO SEAN IGUALES 
;

-- CREAMOS UNA CTE  CON WITH 

WITH coordered_item AS (
SELECT a.item_id AS ordered_item, 
b.item_id AS coordered_item,
COUNT(*) AS times_ordered  
FROM line_items AS a 
INNER JOIN  line_items AS b
ON a.order_id=b.order_id 
AND a.item_id<>b.item_id 
GROUP BY a.item_id,
        b.item_id)
        
-- ordered_item: producto principal.
-- coordered_item: producto que se compró conjuntamente.
-- times_ordered: número de veces que aparece esa combinación.
    

-- ROW_NUMBER(): función de ventana que asigna una posición
-- consecutiva a cada fila según un criterio de ordenación.
-- PARTITION BY permite reiniciar la numeración para cada grupo.
-- Útil para generar rankings y seleccionar los Top N de cada grupo.

SELECT 
ordered_item, 
coordered_item,
times_ordered ,
ROW_NUMBER() OVER (PARTITION BY ordered_item -- crea un rankin independiente para cada item principal
ORDER BY times_ordered DESC ,coordered_item) AS item_rank -- ordenamos de manera DESC y coordered despues para resolver empates
FROM coordered_item
; 

