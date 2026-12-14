<?php
/**
 * Seguridad lógica: inicio de sesión seguro y control de acceso.
 * No maneja roles (eso vive aparte, para la integración con Power BI);
 * aquí solo se garantiza que la sesión del usuario esté bien protegida.
 */
const SESION_INACTIVIDAD = 1800; // 30 minutos

function iniciar_sesion_segura(): void
{
    if (session_status() === PHP_SESSION_NONE) {
        session_set_cookie_params([
            'lifetime' => 0,
            'path'     => '/',
            'httponly' => true,
            'samesite' => 'Lax',
        ]);
        session_start();
    }

    // Cierra la sesión si estuvo inactiva demasiado tiempo
    if (isset($_SESSION['correo'], $_SESSION['ultimo_acceso'])
        && (time() - $_SESSION['ultimo_acceso']) > SESION_INACTIVIDAD) {
        cerrar_sesion();
        session_start();
    }
    if (isset($_SESSION['correo'])) {
        $_SESSION['ultimo_acceso'] = time();
    }
}

function cerrar_sesion(): void
{
    $_SESSION = [];
    if (ini_get('session.use_cookies')) {
        $p = session_get_cookie_params();
        setcookie(session_name(), '', time() - 42000, $p['path'], $p['domain'], $p['secure'], $p['httponly']);
    }
    session_destroy();
}

function usuario_logueado(): bool
{
    return isset($_SESSION['correo']);
}

/** Obliga a tener sesión iniciada; si no, manda al login. */
function requiere_login(): void
{
    if (!usuario_logueado()) {
        header('Location: index3.html');
        exit();
    }
}

iniciar_sesion_segura();
