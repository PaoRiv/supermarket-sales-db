<?php
include "db.php";
$message = "";
$messageClass = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $codigo = trim($_POST["codigo_sucursal"]);
    $nombre = trim($_POST["nombre_sucursal"]);
    $ciudad = trim($_POST["ciudad"]);

    $stmt = $conn->prepare(
        "INSERT INTO sucursal (codigo_sucursal, nombre_sucursal, ciudad)
         VALUES (?, ?, ?)"
    );
    $stmt->bind_param("sss", $codigo, $nombre, $ciudad);

    if ($stmt->execute()) {
        $message = "Sucursal insertada correctamente.";
        $messageClass = "success";
    } else {
        $message = "Error de integridad o inserción: " . $stmt->error;
        $messageClass = "error";
    }
}
include "header.php";
?>

<section class="card">
    <h2>Insertar datos</h2>
    <p>Inserta una nueva sucursal. Si se repite el código, aparece una alerta de integridad.</p>

    <?php if ($message): ?>
        <p class="<?php echo $messageClass; ?>"><?php echo htmlspecialchars($message); ?></p>
    <?php endif; ?>

    <form method="POST">
        <label>Código de sucursal:</label>
        <input type="text" name="codigo_sucursal" required placeholder="Ej: D">
        <label>Nombre de sucursal:</label>
        <input type="text" name="nombre_sucursal" required placeholder="Ej: Sucursal D">
        <label>Ciudad:</label>
        <input type="text" name="ciudad" required placeholder="Ej: San Juan">
        <button type="submit">Insertar sucursal</button>
    </form>
</section>

<section class="card">
    <h3>Sucursales actuales</h3>
    <?php
    $result = $conn->query("SELECT * FROM sucursal ORDER BY id_sucursal");
    if ($result && $result->num_rows > 0) {
        echo "<table><tr><th>ID</th><th>Código</th><th>Nombre</th><th>Ciudad</th></tr>";
        while ($row = $result->fetch_assoc()) {
            echo "<tr><td>" . htmlspecialchars($row["id_sucursal"]) . "</td><td>" .
                 htmlspecialchars($row["codigo_sucursal"]) . "</td><td>" .
                 htmlspecialchars($row["nombre_sucursal"]) . "</td><td>" .
                 htmlspecialchars($row["ciudad"]) . "</td></tr>";
        }
        echo "</table>";
    }
    ?>
</section>

<?php include "footer.php"; ?>
