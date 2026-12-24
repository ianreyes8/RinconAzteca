<?php
// Pago simulado: no recibe datos de tarjeta ni usa la base de datos.
require_once __DIR__ . '/sesion.php';
requiere_login();

if ($_SERVER['REQUEST_METHOD'] == "POST") {
    echo '<script>alert("Pago Exitoso (demo)"); window.location.href="indexuser.html";</script>';
}
