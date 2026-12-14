<?php
require_once __DIR__ . '/sesion.php';
require_once __DIR__ . '/conexion.php';
requiere_login();

if ($_SERVER['REQUEST_METHOD'] == "POST" && isset($_POST['tiporeserva'])) {
    $nombre      = trim($_POST['nombreuser']);
    $correo      = trim($_POST['email']);
    $telefono    = trim($_POST['telefono']);
    $fecha       = $_POST['date'];
    $hora        = $_POST['time'];
    $tiporeserva = $_POST['tipo_evento'];

    $stmt = mysqli_prepare($conexion, 'INSERT INTO tiporeserva (nombre, correo, telefono, fecha, hora, tiporeserva) VALUES (?,?,?,?,?,?)');
    mysqli_stmt_bind_param($stmt, 'ssssss', $nombre, $correo, $telefono, $fecha, $hora, $tiporeserva);

    if (mysqli_stmt_execute($stmt)) {
        echo '<script>alert("Reserva Exitosa"); window.location.href="indexuser.html";</script>';
    } else {
        error_log('Error al registrar tipo de reserva: ' . mysqli_stmt_error($stmt));
        echo '<script>alert("No se pudo completar la reserva. Intenta de nuevo."); window.location.href="indexuser.html";</script>';
    }
    mysqli_stmt_close($stmt);
}
