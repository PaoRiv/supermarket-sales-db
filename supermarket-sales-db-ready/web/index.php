<?php include "header.php"; ?>

<section class="card">
    <h2>Descripción del proyecto</h2>
    <p>
        Esta aplicación web permite visualizar información de una base de datos
        normalizada basada en el dataset <strong>Supermarket Sales</strong>.
        El sistema modela ventas de supermercado usando sucursales, clientes,
        productos, facturas, métodos de pago y detalles de factura.
    </p>
</section>

<section class="card">
    <h2>Entidades y atributos</h2>
    <table>
        <tr><th>Relación</th><th>PK</th><th>FK</th><th>Atributos</th><th>Descripción</th></tr>
        <tr><td>sucursal</td><td>id_sucursal</td><td>N/A</td><td>codigo_sucursal, nombre_sucursal, ciudad</td><td>Sucursales del supermercado.</td></tr>
        <tr><td>cliente</td><td>id_cliente</td><td>N/A</td><td>genero</td><td>Clientes que realizan compras.</td></tr>
        <tr><td>cliente_miembro</td><td>id_cliente</td><td>id_cliente</td><td>puntos_acumulados</td><td>Subclase de cliente miembro.</td></tr>
        <tr><td>cliente_normal</td><td>id_cliente</td><td>id_cliente</td><td>N/A</td><td>Subclase de cliente normal.</td></tr>
        <tr><td>categoria_producto</td><td>id_categoria</td><td>N/A</td><td>nombre_categoria, descripcion</td><td>Categorías de productos.</td></tr>
        <tr><td>producto</td><td>id_producto</td><td>id_categoria</td><td>nombre_producto, precio_unitario</td><td>Productos vendidos.</td></tr>
        <tr><td>metodo_pago</td><td>id_pago</td><td>N/A</td><td>nombre_pago</td><td>Métodos de pago.</td></tr>
        <tr><td>tiempo_venta</td><td>id_tiempo</td><td>N/A</td><td>fecha, hora, dia, mes, anio, parte_dia</td><td>Información temporal de la venta.</td></tr>
        <tr><td>factura</td><td>id_factura</td><td>id_sucursal, id_cliente, id_pago, id_tiempo</td><td>subtotal, impuesto, total, cogs, gross_income, rating</td><td>Cada venta realizada.</td></tr>
        <tr><td>detalle_factura</td><td>id_factura, id_producto</td><td>id_factura, id_producto</td><td>cantidad, precio_unitario, subtotal_linea, impuesto_linea, total_linea</td><td>Entidad asociativa entre factura y producto.</td></tr>
    </table>
</section>

<?php include "footer.php"; ?>
