/* EXPLORACION TABLA EVENTS */ 

SELECT EVENT_NAME ,COUNT( 
EVENT_NAME ) AS events_unique
FROM events 
GROUP BY EVENT_NAME; -- CUANTAS VECES SEGUN EL TIPO DE EVENTO, ESTAN REGISTRADOS EN LA TABLA 

SELECT EVENT_NAME ,
COUNT( EVENT_NAME ) AS events_unique,
COUNT( distinct NULLIF(USER_ID,'')) AS users -- USO 'NULLIF' PORQUE MYSQL ESTA LEYENDO ESPACIOS VACIOS COMO UN VALOR Y NO COMO NULO. 
FROM events 
GROUP BY EVENT_NAME;

/* EXPLORAR LOS INICIOS DE SESION*/

SELECT* ,NULLIF(USER_ID, '') AS user_id
FROM EVENTS 
ORDER BY SESSION_ID , EVENT_TIME ; 

/* DIFERENCIA ENTRE 'ITEM_VIEW' Y 'VIEW_ITEM'*/ 

SELECT * 
FROM events
WHERE EVENT_NAME IN ('item_view',  'view_item' )
ORDER BY event_name DESC;
/* ¿Qué diferencias observas entre los dos eventos respecto al identificador de usuario?
 EN VIEW_ITEM SI SE ENCUENTRA EL USER ID REGISTRADO PERO NO EN ITEM_VIEW */
 
 /*¿Cuántos registros tiene cada tipo de evento? 
 ¿Cuántos tienen un usuario identificado y cuántos corresponden a visitantes sin identificar?*/
 
 SELECT event_name,
 COUNT(NULLIF (EVENT_NAME,'')) AS total_events,
 COUNT(DISTINCT NULLIF(USER_ID,''))  AS unique_knows,
 COUNT(NULLIF ( USER_ID,''))  AS user_knows
 FROM events
 WHERE EVENT_NAME IN ('item_view', 'view_item')
 GROUP BY EVENT_NAME;
 
/* HAY 0 USUARIOS IDENTIFACDOS ASOCIADOS A ITEM_VIEW Y 0 USUARIOS CONOCIDOS 
EN VIEW ITEM HAY 3768 USUARIOS DIFERENTES IDENTIFICADOS ASOCIADOS AL EVENTO , Y 49570 USUARIOS ASOCIADOS 
A ESE EVENTO DISTINTOS O IGUALES*/

/*Se han registrado item_view y view_item durante el mismo periodo de tiempo o uno comenzó a registrarse antes que el otro?*/
SELECT *
FROM events
WHERE EVENT_NAME IN ('item_view', 'view_item')
;

SELECT 
EVENT_PROPERTIES,
COUNT(DISTINCT event_properties )
FROM events
GROUP BY event_properties ;

SELECT
    SESSION_ID,
    USER_ID,
    EVENT_NAME,
    EVENT_TIME
FROM events
WHERE EVENT_NAME IN ('login_start', 'login_success')
ORDER BY SESSION_ID, EVENT_TIME;

