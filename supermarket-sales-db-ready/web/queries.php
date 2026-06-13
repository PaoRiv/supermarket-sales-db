<?php
include "db.php";
include "header.php";

$queries = [
    "JOIN de 3 o más tablas: ventas por sucursal y género" => "
        SELECT s.nombre_sucursal, s.ciudad, c.genero,
               COUNT(f.id_factura) AS cantidad_facturas,
               ROUND(SUM(f.total), 2) AS total_ventas
        FROM factura f
        JOIN sucursal s ON f.id_sucursal = s.id_sucursal
        JOIN cliente c ON f.id_cliente = c.id_cliente
        GROUP BY s.nombre_sucursal, s.ciudad, c.genero
    ",
    "GROUP BY: ventas por método de pago" => "
        SELECT mp.nombre_pago,
               COUNT(f.id_factura) AS cantidad_facturas,
               ROUND(SUM(f.total), 2) AS total_ventas
        FROM factura f
        JOIN metodo_pago mp ON f.id_pago = mp.id_pago
        GROUP BY mp.nombre_pago
    ",
    "HAVING: categorías con ingresos mayores a 5000" => "
        SELECT cp.nombre_categoria,
               ROUND(SUM(df.total_linea), 2) AS ingreso_categoria
        FROM detalle_factura df
        JOIN producto p ON df.id_producto = p.id_producto
        JOIN categoria_producto cp ON p.id_categoria = cp.id_categoria
        GROUP BY cp.nombre_categoria
        HAVING SUM(df.total_linea) > 5000
    ",
    "Subconsulta: facturas mayores al promedio" => "
        SELECT id_factura, total, rating
        FROM factura
        WHERE total > (SELECT AVG(total) FROM factura)
        LIMIT 20
    ",
    "RANK: ranking de categorías por ingresos" => "
        SELECT cp.nombre_categoria,
               ROUND(SUM(df.total_linea), 2) AS ingreso_total,
               RANK() OVER (ORDER BY SUM(df.total_linea) DESC) AS ranking_categoria
        FROM detalle_factura df
        JOIN producto p ON df.id_producto = p.id_producto
        JOIN categoria_producto cp ON p.id_categoria = cp.id_categoria
        GROUP BY cp.nombre_categoria
    "
];

function printTable($result) {
    if (!$result || $result->num_rows === 0) {
        echo "<p>No hay resultados.</p>";
        return;
    }
    echo "<table><tr>";
    while ($field = $result->fetch_field()) {
        echo "<th>" . htmlspecialchars($field->name) . "</th>";
    }
    echo "</tr>";
    while ($row = $result->fetch_assoc()) {
        echo "<tr>";
        foreach ($row as $value) {
            echo "<td>" . htmlspecialchars($value ?? "") . "</td>";
        }
        echo "</tr>";
    }
    echo "</table>";
}
?>

<section class="card">
    <h2>Consultas SQL requeridas</h2>
    <p>Incluye JOIN, GROUP BY, HAVING, subconsulta y RANK().</p>
</section>

<?php foreach ($queries as $title => $sql): ?>
    <section class="card">
        <h3><?php echo htmlspecialchars($title); ?></h3>
        <pre><?php echo htmlspecialchars(trim($sql)); ?></pre>
        <?php
        $result = $conn->query($sql);
        if (!$result) {
            echo "<p class='error'>Error SQL: " . htmlspecialchars($conn->error) . "</p>";
        } else {
            printTable($result);
        }
        ?>
    </section>
<?php endforeach; ?>

<?php include "footer.php"; ?>
