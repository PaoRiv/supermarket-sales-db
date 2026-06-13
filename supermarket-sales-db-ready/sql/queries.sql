USE supermarket_sales_db;

-- Query 1: JOIN de 3 o más tablas
SELECT 
    s.nombre_sucursal,
    s.ciudad,
    c.genero,
    COUNT(f.id_factura) AS cantidad_facturas,
    ROUND(SUM(f.total), 2) AS total_ventas
FROM factura f
JOIN sucursal s ON f.id_sucursal = s.id_sucursal
JOIN cliente c ON f.id_cliente = c.id_cliente
GROUP BY s.nombre_sucursal, s.ciudad, c.genero;

-- Query 2: GROUP BY
SELECT 
    mp.nombre_pago,
    COUNT(f.id_factura) AS cantidad_facturas,
    ROUND(SUM(f.total), 2) AS total_ventas
FROM factura f
JOIN metodo_pago mp ON f.id_pago = mp.id_pago
GROUP BY mp.nombre_pago;

-- Query 3: GROUP BY + HAVING
SELECT 
    cp.nombre_categoria,
    ROUND(SUM(df.total_linea), 2) AS ingreso_categoria
FROM detalle_factura df
JOIN producto p ON df.id_producto = p.id_producto
JOIN categoria_producto cp ON p.id_categoria = cp.id_categoria
GROUP BY cp.nombre_categoria
HAVING SUM(df.total_linea) > 5000;

-- Query 4: Subconsulta
SELECT 
    id_factura,
    total,
    rating
FROM factura
WHERE total > (
    SELECT AVG(total)
    FROM factura
);

-- Query 5: RANK
SELECT 
    cp.nombre_categoria,
    ROUND(SUM(df.total_linea), 2) AS ingreso_total,
    RANK() OVER (ORDER BY SUM(df.total_linea) DESC) AS ranking_categoria
FROM detalle_factura df
JOIN producto p ON df.id_producto = p.id_producto
JOIN categoria_producto cp ON p.id_categoria = cp.id_categoria
GROUP BY cp.nombre_categoria;
