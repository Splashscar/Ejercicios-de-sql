-- select
SELECT *
FROM customer_dim;


SELECT customer_key, name, contact_no
FROM customer_dim;


SELECT item_name, unit_price, supplier
FROM item_dim;


SELECT payment_key, customer_key, item_key, quantity, total_price
FROM fact_table;


SELECT 
    f.payment_key,
    f.customer_key,
    f.item_key,
    i.item_name,
    f.quantity,
    f.total_price
FROM fact_table f
INNER JOIN item_dim i
    ON f.item_key = i.item_key;


SELECT 
    c.name AS customer_name,
    t.date AS sale_date,
    f.item_key,
    f.quantity,
    f.total_price
FROM fact_table f
INNER JOIN customer_dim c
    ON f.customer_key = c.customer_key
INNER JOIN time_dim t
    ON f.time_key = t.time_key;


SELECT 
    c.name AS customer_name,
    i.item_name AS product_name,
    p.bank_name AS bank,
    f.total_price
FROM fact_table f
INNER JOIN customer_dim c
    ON f.customer_key = c.customer_key
INNER JOIN item_dim i
    ON f.item_key = i.item_key
INNER JOIN payment_dim p
    ON f.payment_key = p.payment_key;

SELECT 
    c.name AS customer_name,
    i.item_name AS product_name,
    p.bank_name AS bank,
    s.division,
    s.district,
    s.upazila,
    t.date,
    t.hour,
    f.quantity,
    f.total_price
FROM fact_table f
INNER JOIN customer_dim c
    ON f.customer_key = c.customer_key
INNER JOIN item_dim i
    ON f.item_key = i.item_key
INNER JOIN payment_dim p
    ON f.payment_key = p.payment_key
INNER JOIN store_dim s
    ON f.store_key = s.store_key
INNER JOIN time_dim t
    ON f.time_key = t.time_key;


--insert
INSERT INTO customer_dim (customer_key, name, contact_no, nid)
VALUES (2001, 'Carlos Pérez', '3001234567', 'NID987654');


INSERT INTO item_dim (
    item_key, item_name, description, unit_price, man_country, supplier, unit
)
VALUES (
    3001,
    'Laptop Nova X15',
    'Laptop de alto rendimiento para desarrollo',
    4500.00,
    'China',
    'TechGroup',
    'pcs'
);


INSERT INTO payment_dim (payment_key, trans_type, bank_name)
VALUES (4001, 'Digital Wallet', 'Nequi');


INSERT INTO store_dim (store_key, division, district, upazila)
VALUES (5001, 'Andina', 'Bogotá', 'Suba');


INSERT INTO time_dim (
    time_key, date, hour, day, week, month, quarter, year
)
VALUES (
    6001,
    '2025-11-19',
    14,
    19,
    47,
    11,
    4,
    2025
);



INSERT INTO fact_table (
    payment_key, customer_key, time_key, item_key, store_key,
    quantity, unit, unit_price, total_price
)
VALUES (
    4001, 2001, 6001, 3001, 5001,
    2, 'pcs', 4500, 2 * 4500
);



INSERT INTO fact_table (
    payment_key, customer_key, time_key, item_key, store_key,
    quantity, unit, unit_price, total_price
)
VALUES
(4001, 2001, 6001, 3001, 5001, 1, 'pcs', 4500, 1 * 4500),
(4001, 2001, 6001, 3002, 5001, 3, 'pcs', 1200, 3 * 1200),
(4001, 2001, 6001, 3003, 5001, 2, 'pcs', 800,  2 * 800);



INSERT INTO time_dim (time_key, date, hour, day, week, month, quarter, year)
VALUES (7001, '2025-11-20', 10, 20, 47, 11, 4, 2025);

INSERT INTO store_dim (store_key, division, district, upazila)
VALUES (7001, 'Caribe', 'Barranquilla', 'Riomar');

INSERT INTO payment_dim (payment_key, trans_type, bank_name)
VALUES (7001, 'Card', 'Davivienda');

INSERT INTO fact_table (
    payment_key, customer_key, time_key, item_key, store_key,
    quantity, unit, unit_price, total_price
)
VALUES
(7001, 2001, 7001, 3001, 7001, 1, 'pcs', 4500, 1 * 4500),
(7001, 2001, 7001, 3003, 7001, 4, 'pcs', 800, 4 * 800),
(7001, 2001, 7001, 3002, 7001, 2, 'pcs', 1200, 2 * 1200);


--update
UPDATE customer_dim
SET contact_no = '3009876543'
WHERE customer_key = 2001;


UPDATE item_dim
SET unit_price = 5200
WHERE item_key = 3001;


UPDATE item_dim
SET unit_price = unit_price * 1.10
WHERE supplier = 'TechGroup';


UPDATE payment_dim
SET bank_name = 'Bancolombia Neo'
WHERE bank_name = 'Bancolombia';


UPDATE store_dim
SET district = 'Nuevo Distrito'
WHERE division = 'Andina';


UPDATE fact_table
SET 
    quantity = 5,
    total_price = 5 * unit_price
WHERE 
    payment_key = 4001
    AND customer_key = 2001
    AND item_key = 3001;


UPDATE fact_table f
SET 
    unit_price = 1500,
    total_price = quantity * 1500
FROM time_dim t
WHERE 
    f.item_key = 3002
    AND f.time_key = t.time_key
    AND t.date BETWEEN '2025-11-01' AND '2025-11-30';


UPDATE fact_table f
SET total_price = total_price * 1.08
FROM store_dim s
JOIN time_dim t
    ON f.time_key = t.time_key
WHERE 
    f.store_key = s.store_key
    AND s.division IN ('Andina', 'Caribe')
    AND t.date BETWEEN '2025-11-15' AND '2025-11-20';


--delete
DELETE FROM customer_dim
WHERE name = 'Cliente Prueba';


DELETE FROM item_dim
WHERE item_name = 'Producto Prueba';


DELETE FROM store_dim
WHERE store_key NOT IN (
    SELECT DISTINCT store_key FROM fact_table
)
AND store_name = 'Tienda Prueba';


DELETE FROM time_dim
WHERE date_value BETWEEN '2023-01-01' AND '2023-01-15';


DELETE FROM fact_table
WHERE quantity < 0 OR total_price < 0;


DELETE FROM fact_table
WHERE time_key IN (
    SELECT time_key FROM time_dim
    WHERE is_test_day = 1
);


DELETE FROM fact_table
WHERE customer_key = 9999;
DELETE FROM customer_dim
WHERE customer_key = 9999;


DELETE FROM fact_table
WHERE item_key NOT IN (
    SELECT item_key FROM item_dim
);


--where
SELECT *
FROM fact_table
WHERE quantity > 10;   


SELECT *
FROM fact_table
WHERE total_price > 0
  AND total_price < 5000;   

  
SELECT *
FROM item_dim
WHERE supplier_name = 'Proveedor XYZ'
  AND country_of_origin = 'Colombia';


SELECT *
FROM fact_table
WHERE customer_key = 101
  AND store_key = 5
  AND time_key IN (
        SELECT time_key
        FROM time_dim
        WHERE date_value BETWEEN '2024-01-01' AND '2024-01-31'
    );


--group by
SELECT 
    customer_key,
    SUM(total_price) AS total_sales
FROM fact_table
GROUP BY customer_key;


SELECT 
    item_key,
    SUM(quantity) AS total_quantity
FROM fact_table
GROUP BY item_key;


SELECT 
    f.store_key,
    t.year,
    SUM(f.total_price) AS total_sales
FROM fact_table f
JOIN time_dim t ON f.time_key = t.time_key
GROUP BY f.store_key, t.year;


SELECT 
    f.store_key,
    t.year,
    f.payment_key,
    SUM(f.total_price) AS total_revenue,
    COUNT(*) AS transaction_count
FROM fact_table f
JOIN time_dim t ON f.time_key = t.time_key
GROUP BY 
    f.store_key,
    t.year,
    f.payment_key;


--having
SELECT 
    customer_key,
    SUM(total_price) AS total_sales
FROM fact_table
GROUP BY customer_key
HAVING SUM(total_price) > 5000;  


SELECT 
    item_key,
    SUM(quantity) AS total_quantity
FROM fact_table
GROUP BY item_key
HAVING SUM(quantity) > 100;  


SELECT 
    f.store_key,
    t.year,
    SUM(f.total_price) AS total_sales
FROM fact_table f
JOIN time_dim t ON f.time_key = t.time_key
GROUP BY 
    f.store_key,
    t.year
HAVING SUM(f.total_price) > 20000;  


SELECT 
    t.year,
    f.payment_key,
    COUNT(*) AS total_transactions,
    SUM(f.total_price) AS total_revenue
FROM fact_table f
JOIN time_dim t ON f.time_key = t.time_key
GROUP BY 
    t.year,
    f.payment_key
HAVING 
    COUNT(*) > 50      
    AND SUM(total_price) > 10000;  

--order by
SELECT *
FROM item_dim
ORDER BY unit_price ASC;


SELECT *
FROM customer_dim
ORDER BY name ASC;


SELECT 
    payment_key,
    customer_key,
    item_key,
    quantity,
    total_price
FROM fact_table
ORDER BY total_price DESC;


SELECT 
    i.item_key,
    i.item_name,
    SUM(f.total_price) AS total_sales
FROM fact_table f
JOIN item_dim i ON f.item_key = i.item_key
GROUP BY 
    i.item_key,
    i.item_name
ORDER BY 
    total_sales DESC,
    i.item_name ASC;


--limit
SELECT *
FROM customer_dim
LIMIT 5;


SELECT f.*
FROM fact_table f
JOIN time_dim t ON f.time_key = t.time_key
ORDER BY t.date DESC
LIMIT 10;
SELECT *
FROM fact_table
ORDER BY time_key DESC
LIMIT 10;


SELECT *
FROM item_dim
ORDER BY unit_price DESC
LIMIT 3;


SELECT *
FROM fact_table
ORDER BY total_price DESC
LIMIT 20;


--offset
SELECT *
FROM customer_dim
LIMIT 5
OFFSET 5;


SELECT *
FROM fact_table
LIMIT 10
OFFSET 10;


SELECT *
FROM item_dim
LIMIT 20
OFFSET 40;


SELECT *
FROM fact_table
LIMIT 15
OFFSET (4 - 1) * 15;


--distinct
SELECT DISTINCT trans_type
FROM payment_dim;


SELECT DISTINCT division, district
FROM store_dim;


SELECT DISTINCT year
FROM time_dim
ORDER BY year;


SELECT DISTINCT customer_key, item_key
FROM fact_table;


--with (CTE)
WITH ventas_por_cliente AS (
    SELECT 
        customer_key,
        SUM(total_price) AS total_ventas
    FROM fact_table
    GROUP BY customer_key
)
SELECT *
FROM ventas_por_cliente;


WITH ventas_ultimo_anio AS (
    SELECT 
        f.item_key,
        SUM(f.total_price) AS total_ventas
    FROM fact_table f
    JOIN time_dim t ON f.time_key = t.time_key
    WHERE t.year = EXTRACT(YEAR FROM CURRENT_DATE)
    GROUP BY f.item_key
)
SELECT *
FROM ventas_ultimo_anio
ORDER BY total_ventas DESC;


WITH ventas_diarias AS (
    SELECT 
        t.date,
        SUM(f.total_price) AS total_ventas
    FROM fact_table f
    JOIN time_dim t ON f.time_key = t.time_key
    GROUP BY t.date
)
SELECT *
FROM ventas_diarias
WHERE total_ventas > 1000;  -- tu umbral


WITH ventas_cliente AS (
    SELECT 
        customer_key,
        SUM(total_price) AS total_cliente
    FROM fact_table
    GROUP BY customer_key
),
ventas_tienda AS (
    SELECT 
        store_key,
        SUM(total_price) AS total_tienda
    FROM fact_table
    GROUP BY store_key
)
SELECT 
    vc.customer_key,
    vc.total_cliente,
    vt.store_key,
    vt.total_tienda
FROM ventas_cliente vc
CROSS JOIN ventas_tienda vt;


--inner join
SELECT 
    c.name AS customer_name,
    f.total_price
FROM fact_table f
INNER JOIN customer_dim c 
    ON f.customer_key = c.customer_key;


SELECT 
    i.item_name,
    f.quantity
FROM fact_table f
INNER JOIN item_dim i
    ON f.item_key = i.item_key;


SELECT 
    c.name AS customer_name,
    t.date AS sale_date,
    f.total_price
FROM fact_table f
INNER JOIN customer_dim c 
    ON f.customer_key = c.customer_key
INNER JOIN time_dim t 
    ON f.time_key = t.time_key;


SELECT 
    c.name AS customer_name,
    i.item_name,
    s.division,
    s.district,
    s.upazila,
    t.date,
    t.hour,
    p.trans_type,
    p.bank_name,
    f.quantity,
    f.unit_price,
    f.total_price
FROM fact_table f
INNER JOIN customer_dim c 
    ON f.customer_key = c.customer_key
INNER JOIN item_dim i 
    ON f.item_key = i.item_key
INNER JOIN store_dim s 
    ON f.store_key = s.store_key
INNER JOIN time_dim t 
    ON f.time_key = t.time_key
INNER JOIN payment_dim p 
    ON f.payment_key = p.payment_key;


--left join
SELECT 
    s.store_key,
    s.division,
    s.district,
    s.upazila,
    f.total_price
FROM store_dim s
LEFT JOIN fact_table f 
    ON s.store_key = f.store_key;


SELECT 
    c.customer_key,
    c.name,
    c.contact_no,
    f.total_price
FROM customer_dim c
LEFT JOIN fact_table f
    ON c.customer_key = f.customer_key;


SELECT 
    i.item_key,
    i.item_name,
    SUM(f.quantity) AS total_quantity
FROM item_dim i
LEFT JOIN fact_table f
    ON i.item_key = f.item_key
GROUP BY i.item_key, i.item_name;
SELECT 
    i.item_key,
    i.item_name,
    COALESCE(SUM(f.quantity), 0) AS total_quantity
FROM item_dim i
LEFT JOIN fact_table f
    ON i.item_key = f.item_key
GROUP BY i.item_key, i.item_name;


SELECT 
    s.store_key,
    s.division,
    s.district,
    s.upazila,
    t.year,
    SUM(f.total_price) AS total_sales
FROM store_dim s
CROSS JOIN time_dim t
LEFT JOIN fact_table f
    ON f.store_key = s.store_key
   AND f.time_key = t.time_key
GROUP BY 
    s.store_key, s.division, s.district, s.upazila, t.year
ORDER BY 
    s.store_key, t.year;


--right join
SELECT 
    f.*,
    s.division,
    s.district,
    s.upazila
FROM store_dim s
RIGHT JOIN fact_table f
    ON s.store_key = f.store_key;


SELECT 
    f.item_key,
    i.item_name,
    i.supplier,
    f.quantity,
    f.total_price
FROM item_dim i
RIGHT JOIN fact_table f
    ON i.item_key = f.item_key;


SELECT
    f.customer_key,
    c.name AS customer_name,
    c.contact_no,
    f.total_price
FROM customer_dim c
RIGHT JOIN fact_table f
    ON c.customer_key = f.customer_key;


SELECT
    f.time_key,
    t.date,
    t.hour,
    t.year,
    f.total_price
FROM time_dim t
RIGHT JOIN fact_table f
    ON t.time_key = f.time_key;


--full join
SELECT 
    c.customer_id,
    c.customer_name,
    f.transaction_id,
    f.total_price
FROM customer_dim c
FULL JOIN fact_table f
    ON c.customer_id = f.customer_id;


SELECT
    i.item_id,
    i.item_name,
    f.transaction_id,
    f.quantity
FROM item_dim i
FULL JOIN fact_table f
    ON i.item_id = f.item_id;


SELECT
    s.store_id,
    s.store_name,
    f.transaction_id,
    f.total_price
FROM store_dim s
FULL JOIN fact_table f
    ON s.store_id = f.store_id;


SELECT
    COALESCE(i.item_id, f.item_id) AS item_id,
    i.item_name,
    f.transaction_id,
    CASE
        WHEN i.item_id IS NULL AND f.item_id IS NOT NULL THEN 'Producto faltante en item_dim'
        WHEN i.item_id IS NOT NULL AND f.item_id IS NULL THEN 'Venta sin referencia en fact_table'
        ELSE 'Datos consistentes'
    END AS data_status
FROM item_dim i
FULL JOIN fact_table f
    ON i.item_id = f.item_id;


--cross join
SELECT
    s.store_id,
    s.store_name,
    i.item_id,
    i.item_name
FROM store_dim s
CROSS JOIN item_dim i;


SELECT
    s.store_id,
    s.store_name,
    p.payment_id,
    p.payment_method
FROM store_dim s
CROSS JOIN payment_dim p;


SELECT
    t.year,
    i.item_id,
    i.item_name
FROM (
    SELECT DISTINCT year
    FROM time_dim
    WHERE year IN (2023, 2024, 2025)   -- ejemplo
) t
CROSS JOIN item_dim i;


SELECT
    s.store_id,
    s.store_name,
    i.item_id,
    i.item_name
FROM store_dim s
CROSS JOIN item_dim i
WHERE s.division = 'Norte'
  AND i.provider = 'Proveedor_X';


--self join
SELECT
    s1.store_id AS store_a,
    s1.store_name AS store_name_a,
    s2.store_id AS store_b,
    s2.store_name AS store_name_b,
    s1.division
FROM store_dim s1
JOIN store_dim s2
    ON s1.division = s2.division
   AND s1.store_id <> s2.store_id;


SELECT
    c1.customer_id AS customer_a,
    c1.customer_name AS name_a,
    c2.customer_id AS customer_b,
    c2.customer_name AS name_b,
    c1.nid
FROM customer_dim c1
JOIN customer_dim c2
    ON c1.nid = c2.nid
   AND c1.customer_id <> c2.customer_id;


SELECT
    i1.item_id AS item_a,
    i1.item_name AS name_a,
    i2.item_id AS item_b,
    i2.item_name AS name_b,
    i1.provider,
    i1.unit_price AS price_a,
    i2.unit_price AS price_b
FROM item_dim i1
JOIN item_dim i2
    ON i1.provider = i2.provider
   AND i1.item_id <> i2.item_id
   AND i1.unit_price <> i2.unit_price;


SELECT
    p1.item_id AS superior_item,
    p1.item_name AS superior_name,
    p1.unit_price AS superior_price,
    p2.item_id AS inferior_item,
    p2.item_name AS inferior_name,
    p2.unit_price AS inferior_price,
    p1.provider
FROM item_dim p1
JOIN item_dim p2
    ON p1.provider = p2.provider
   AND p1.item_id <> p2.item_id
   AND p1.unit_price > p2.unit_price;


--natural join
SELECT *
FROM customer_dim
NATURAL JOIN fact_table;


SELECT item_name, unit_price, quantity, total_price
FROM fact_table
NATURAL JOIN item_dim;


SELECT *
FROM fact_table
NATURAL JOIN store_dim;


SELECT *
FROM fact_table
NATURAL JOIN item_dim;


--COUNT, SUM, AVG, MIN, MAX, STRING_AGG
SELECT COUNT(*) AS total_transacciones
FROM fact_table;


SELECT SUM(total_price) AS ingresos_totales
FROM fact_table;


SELECT 
    provider,
    AVG(unit_price) AS precio_promedio,
    MIN(unit_price) AS precio_minimo,
    MAX(unit_price) AS precio_maximo
FROM item_dim
GROUP BY provider;


SELECT 
    provider,
    STRING_AGG(item_name, ', ') AS productos
FROM item_dim
GROUP BY provider;


--NOW(), CURRENT_DATE, AGE(), DATE_PART(), EXTRACT(), DATE_ADD(), DATE_SUB()
SELECT 
    f.fact_key,
    t.date,
    AGE(NOW(), t.date) AS tiempo_transcurrido
FROM fact_table f
JOIN time_dim t ON f.time_key = t.time_key;


SELECT 
    date,
    EXTRACT(MONTH FROM date) AS mes,
    EXTRACT(YEAR FROM date) AS anio
FROM time_dim;


SELECT 
    EXTRACT(YEAR FROM t.date) AS anio,
    EXTRACT(MONTH FROM t.date) AS mes,
    SUM(f.total_price) AS total_ventas
FROM fact_table f
JOIN time_dim t ON f.time_key = t.time_key
GROUP BY anio, mes
ORDER BY anio, mes;


SELECT 
    date AS fecha_original,
    DATE_ADD(date, INTERVAL 15 DAY) AS fecha_futura,
    DATE_SUB(date, INTERVAL 15 DAY) AS fecha_pasada
FROM time_dim;


--ROUND(), CEIL(), FLOOR(), ABS(), MOD(), POWER()
SELECT 
    item_name,
    unit_price,
    ROUND(unit_price, 2) AS unit_price_redondeado
FROM item_dim;


SELECT 
    total_price,
    total_price * 0.88 AS precio_con_descuento,
    CEIL(total_price * 0.88)  AS redondeado_arriba,
    FLOOR(total_price * 0.88) AS redondeado_abajo
FROM fact_table;


SELECT 
    item_name,
    unit_price,
    ABS(unit_price - 50) AS diferencia_absoluta
FROM item_dim;


SELECT 
    fact_table.*,
    MOD(quantity, 5) AS grupo_mod,
    POWER(total_price, 1.05) AS total_price_crecido
FROM fact_table;


--UPPER(), LOWER(), CONCAT(), SUBSTRING(), TRIM(), LENGTH(), REPLACE()
SELECT
    name,
    UPPER(name) AS name_upper,
    LOWER(name) AS name_lower
FROM customer_dim;


SELECT
    division,
    district,
    upazila,
    CONCAT(division, ' - ', district, ' - ', upazila) AS full_address
FROM store_dim;


SELECT
    name,
    nid,
    LENGTH(nid) AS nid_length,
    CASE 
        WHEN LENGTH(nid) = 10 THEN 'Válido'
        ELSE 'Inválido'
    END AS nid_validacion,
    SUBSTRING(nid, 1, 4) AS primeros_4
FROM customer_dim;


SELECT
    item_name,
    TRIM(item_name) AS item_name_limpio,
    REPLACE(TRIM(item_name), 'Ltd', 'Limited') AS item_name_reemplazado
FROM item_dim;


--COALESCE(), NULLIF(), CASE, GREATEST(), LEAST()
SELECT
    customer_key,
    name,
    COALESCE(contact_no, 'SIN TELÉFONO') AS contact_no_resuelto
FROM customer_dim;


SELECT
    total_price,
    quantity,
    total_price / NULLIF(quantity, 0) AS precio_por_unidad_seguro
FROM fact_table;


SELECT
    item_name,
    unit_price,
    CASE 
        WHEN unit_price < 20 THEN 'Barato'
        WHEN unit_price BETWEEN 20 AND 100 THEN 'Medio'
        ELSE 'Caro'
    END AS categoria_precio
FROM item_dim;


SELECT
    item_name,
    unit_price,
    GREATEST(unit_price, 10)   AS dentro_del_minimo,
    LEAST(unit_price, 200)     AS dentro_del_maximo,
    CASE
        WHEN unit_price < 10 THEN 'Por debajo del mínimo'
        WHEN unit_price > 200 THEN 'Por encima del máximo'
        ELSE 'Dentro del rango'
    END AS estado_precio
FROM item_dim;


--Operadores (=, >, <, >=, <=, <>)
SELECT *
FROM fact_table
WHERE total_price > 1000;   -- Cambia 1000 por tu valor


SELECT *
FROM item_dim
WHERE unit_price <= 50;   -- Cambia 50 por tu límite


SELECT *
FROM fact_table
WHERE quantity <> 1;


SELECT *
FROM customer_dim
WHERE name = 'Juan Pérez'   -- Nombre exacto
  AND contact_no IS NOT NULL;


--BETWEEN AND
SELECT *
FROM fact_table f
JOIN time_dim t ON f.time_id = t.time_id
WHERE t.date BETWEEN '2024-01-01' AND '2024-01-31';


SELECT *
FROM product p
WHERE p.unit_price BETWEEN 10 AND 50;


SELECT *
FROM fact_table
WHERE quantity BETWEEN 2 AND 10;


SELECT 
    t.year,
    SUM(f.total_price) AS total_sales
FROM fact_table f
JOIN time_dim t ON f.time_id = t.time_id
WHERE t.year BETWEEN 2022 AND 2024
  AND f.total_price BETWEEN 10000 AND 50000
GROUP BY t.year
ORDER BY t.year;


--LIKE / ILIKE
SELECT *
FROM customer_dim
WHERE name LIKE 'Juan%';


SELECT *
FROM item_dim
WHERE description ILIKE '%gamer%';


SELECT *
FROM store_dim
WHERE district ILIKE '%central%';


SELECT *
FROM payment_dim
WHERE bank_name ILIKE '%bank';


--IN / NOT IN
SELECT *
FROM fact_table
WHERE payment_key IN (1, 3, 5);


SELECT *
FROM item_dim
WHERE supplier IN ('Samsung', 'LG', 'Xiaomi');


SELECT *
FROM customer_dim
WHERE customer_key NOT IN (101, 205, 309);


SELECT f.*
FROM fact_table f
JOIN store_dim s ON f.store_key = s.store_key
WHERE s.division IN ('Dhaka', 'Chattogram', 'Khulna');


--EXISTS / NOT EXISTS
SELECT c.*
FROM customer_dim c
WHERE EXISTS (
    SELECT 1
    FROM fact_table f
    WHERE f.customer_key = c.customer_key
);


SELECT i.*
FROM item_dim i
WHERE NOT EXISTS (
    SELECT 1
    FROM fact_table f
    WHERE f.item_key = i.item_key
);


SELECT s.*
FROM store_dim s
WHERE EXISTS (
    SELECT 1
    FROM fact_table f
    JOIN time_dim t ON f.time_key = t.time_key
    WHERE f.store_key = s.store_key
      AND t.date BETWEEN '2024-01-01' AND '2024-12-31'
);


SELECT DISTINCT s.division
FROM store_dim s
WHERE NOT EXISTS (
    SELECT 1
    FROM fact_table f
    WHERE f.store_key = s.store_key
);


--ANY / ALL / SOME
SELECT *
FROM item_dim i
WHERE i.unit_price > ANY (
    SELECT unit_price
    FROM item_dim
    WHERE provider <> i.provider
);


SELECT *
FROM fact_table f
WHERE f.total_price > ANY (
    SELECT total_price
    FROM fact_table
    WHERE customer_key = 150
);


SELECT f.*
FROM fact_table f
WHERE f.quantity > ANY (
    SELECT f2.quantity
    FROM fact_table f2
    JOIN store_dim s ON f2.store_key = s.store_key
    WHERE s.division = 'Dhaka'
);


SELECT *
FROM item_dim i
WHERE i.unit_price > ALL (
    SELECT unit_price
    FROM item_dim
    WHERE provider = 77
);


--IS NULL / IS NOT NULL
SELECT customer_key, name, contact_no
FROM customer_dim
WHERE contact_no IS NULL;


SELECT item_key, name, description
FROM item_dim
WHERE description IS NOT NULL;


SELECT *
FROM fact_table
WHERE payment_key IS NULL;


SELECT 
    store_key,
    division,
    district,
    upazila,
    postal_code,
    CASE 
        WHEN division IS NOT NULL
         AND district IS NOT NULL
         AND upazila IS NOT NULL
         AND postal_code IS NOT NULL
        THEN 'Completa'
        ELSE 'Incompleta'
    END AS estado_localizacion
FROM store_dim;


--UNION, UNION ALL, INTERSECT, EXCEPT
SELECT customer_key, name
FROM customer_dim
WHERE name ILIKE 'A%'

UNION

SELECT customer_key, name
FROM customer_dim
WHERE name ILIKE 'B%';


SELECT item_key, name, unit_price
FROM item_dim
WHERE unit_price < 10

UNION ALL

SELECT item_key, name, unit_price
FROM item_dim
WHERE unit_price BETWEEN 10 AND 20;


SELECT customer_key
FROM fact_table f
JOIN time_dim t ON f.time_key = t.time_key
WHERE t.year = 2023

INTERSECT

SELECT customer_key
FROM fact_table f
JOIN time_dim t ON f.time_key = t.time_key
WHERE t.year = 2024;


SELECT store_key
FROM store_dim

EXCEPT

SELECT DISTINCT store_key
FROM fact_table;
