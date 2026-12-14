<?php
require_once __DIR__ . '/sesion.php';
require_once __DIR__ . '/conexion.php';
requiere_login();

if ($_SERVER['REQUEST_METHOD'] == "POST" && isset($_POST['reserva'])) {
    $nombre   = trim($_POST['name']);
    $correo   = trim($_POST['email']);
    $telefono = trim($_POST['tel']);
    $fecha    = $_POST['date'];
    $hora     = $_POST['time'];

    $stmt = mysqli_prepare($conexion, 'INSERT INTO reserva (nombre, correo, telefono, fecha, hora) VALUES (?,?,?,?,?)');
    mysqli_stmt_bind_param($stmt, 'sssss', $nombre, $correo, $telefono, $fecha, $hora);

    if (mysqli_stmt_execute($stmt)) {
        echo '<script>alert("Reserva Exitosa"); location.href="indexuser.html";</script>';
    } else {
        error_log('Error al registrar reserva: ' . mysqli_stmt_error($stmt));
        echo '<script>alert("No se pudo completar la reserva. Intenta de nuevo."); location.href="indexuser.html";</script>';
    }
    mysqli_stmt_close($stmt);
}
