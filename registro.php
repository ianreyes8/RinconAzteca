<?php
require_once __DIR__ . '/sesion.php';
require_once __DIR__ . '/conexion.php';

function volver_al_registro(string $mensaje): void
{
    echo '<script>alert(' . json_encode($mensaje) . '); window.location.href = "index3.html";</script>';
    exit();
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST' || !isset($_POST['Registrarse'])) {
    header('Location: index3.html');
    exit();
}

$nombre   = trim($_POST['nombreuser'] ?? '');
$telefono = trim($_POST['telefono'] ?? '');
$correo   = trim($_POST['email'] ?? '');
$clave    = $_POST['pass'] ?? '';

if ($nombre === '' || $telefono === '' || $correo === '' || $clave === '') {
    volver_al_registro('Todos los campos son obligatorios.');
}
if (!filter_var($correo, FILTER_VALIDATE_EMAIL)) {
    volver_al_registro('El correo electrónico no es válido.');
}
if (strlen($clave) < 6) {
    volver_al_registro('La contraseña debe tener al menos 6 caracteres.');
}

// ¿El correo ya está registrado?
$stmt = mysqli_prepare($conexion, 'SELECT 1 FROM usuario WHERE correo = ?');
mysqli_stmt_bind_param($stmt, 's', $correo);
mysqli_stmt_execute($stmt);
$existe = mysqli_stmt_get_result($stmt)->num_rows > 0;
mysqli_stmt_close($stmt);
if ($existe) {
    volver_al_registro('Ese correo ya está registrado.');
}

$hash = password_hash($clave, PASSWORD_DEFAULT);

$stmt = mysqli_prepare($conexion, 'INSERT INTO usuario (nombre, clave, correo, telefono) VALUES (?, ?, ?, ?)');
mysqli_stmt_bind_param($stmt, 'ssss', $nombre, $hash, $correo, $telefono);
if (mysqli_stmt_execute($stmt)) {
    mysqli_stmt_close($stmt);
    header('Location: principal.php');
    exit();
}

error_log('Error al registrar usuario: ' . mysqli_stmt_error($stmt));
mysqli_stmt_close($stmt);
volver_al_registro('No se pudo completar el registro. Intenta de nuevo.');
