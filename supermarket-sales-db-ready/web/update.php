<?php
include "db.php";
$message = "";
$messageClass = "";

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $id = intval($_POST["id_sucursal"]);
    $nombre = trim($_POST["nombre_sucursal"]);
    $ciudad = trim($_POST["ciudad"]);

    $stmt = $conn->prepare(
        "UPDATE sucursal
         SET nombre_sucursal = ?, ciudad = ?
         WHERE id_sucursal = ?"
    );
    $stmt->bind_param("ssi", $nombre, $ciudad, $id);

    if ($stmt->execute()) {
        if ($stmt->affected_rows > 0) {
            $message = "Sucursal modificada correctamente.";
            $messageClass = "success";
        } else {
            $message = "No se modificó ningún registro. Verifica el ID.";
            $messageClass = "error";
        }
    } else {
        $message = "Error al modificar: " . $stmt->error;
        $messageClass = "error";
    }
}
include "header.php";
?>

<section class="card">
    <h2>Modificar datos</h2>
    <form method="POST">
        <label>ID de sucursal:</label>
        <input type="number" name="id_sucursal" required>
        <label>Nuevo nombre:</label>
        <input type="text" name="nombre_sucursal" required>
        <label>Nueva ciudad:</label>
        <input type="text" name="ciudad" required>
        <button type="submit">Modificar sucursal</button>
    </form>

    <?php if ($message): ?>
        <p class="<?php echo $messageClass; ?>"><?php echo htmlspecialchars($message); ?></p>
    <?php endif; ?>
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
