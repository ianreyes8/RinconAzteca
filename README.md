# 🌮 Rincón Azteca

Sitio web de restaurante de comida mexicana con sistema de usuarios, reservaciones y carrito de compras. Desarrollado con HTML, CSS, JavaScript y PHP, con base de datos MySQL.

---

## 📋 Tabla de Contenidos

- [Descripción](#descripción)
- [Características](#características)
- [Tecnologías](#tecnologías)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Base de Datos](#base-de-datos)
- [Instalación](#instalación)
- [Uso](#uso)
- [Advertencias de Seguridad](#advertencias-de-seguridad)

---

## Descripción

**Rincón Azteca** es una aplicación web para un restaurante mexicano que permite a los visitantes explorar el menú, realizar reservaciones, ver la galería del lugar y gestionar su cuenta de usuario. Incluye un sistema de autenticación, carrito de compras y modo oscuro.

- 📞 Contacto: +503 7507 7621 | rinconazteca0@gmail.com
- 🕒 Horario: Lun – Vie 9:00–20:00 | Sáb – Dom 10:00–22:00

---

## Características

- **Página principal** con carrusel de imágenes y animaciones AOS
- **Menú interactivo** con categorías: Platillos, Entradas, Bebidas y Postres
- **Carrito de compras** con contador en tiempo real
- **Sistema de reservaciones** con fecha, hora y tipo de reserva
- **Registro e inicio de sesión** de usuarios
- **Galería** de imágenes del restaurante con lightbox
- **Modo oscuro** activable desde la barra de navegación
- **Sección de eventos** y contacto con enlaces a redes sociales
- **Integración con pasarela de pagos** (formulario básico)

---

## Tecnologías

| Capa | Tecnología |
|---|---|
| Frontend | HTML5, CSS3, JavaScript |
| Backend | PHP |
| Base de datos | MySQL / MariaDB |
| Librerías UI | Boxicons, Font Awesome, AOS, Owl Carousel, LightGallery |

---

## Estructura del Proyecto

```
RinconAzteca/
├── index.html           # Página principal (visitantes)
├── indexuser.html       # Página principal (usuarios autenticados)
├── index3.html          # Página de inicio de sesión / registro
├── index4.html          # Página auxiliar
├── indexreservas.html   # Vista de reservaciones
├── style.css            # Estilos principales
├── style2.css           # Estilos secundarios
├── style3.css           # Estilos de login/registro
├── style4.css           # Estilos adicionales
├── script.js            # Lógica principal (carrito, modo oscuro, etc.)
├── script2.js           # Lógica auxiliar
├── scriptuser.js        # Lógica para usuario autenticado
├── conexion.php         # Configuración de conexión a la BD
├── iniciarsesion.php    # Lógica de autenticación
├── registro.php         # Lógica de registro de usuario
├── reserva.php          # Lógica de reservaciones
├── tiporeserva.php      # Lógica de tipo de reserva
├── pagos.php            # Lógica de pagos
├── principal.php        # Redirección post-login
├── LOGOO.ico            # Favicon del sitio
├── img/                 # Imágenes de fondo y generales
├── Galeria/             # Imágenes de la galería del restaurante
├── menu/
│   ├── Bebidas/         # Imágenes de bebidas
│   ├── Entrads/         # Imágenes de entradas
│   ├── Platillo/        # Imágenes de platillos principales
│   └── Postre/          # Imágenes de postres
└── BASE/
    └── ra.sql           # Script de creación de la base de datos
```

---

## Base de Datos

El archivo `BASE/ra.sql` contiene el esquema completo. Las tablas son:

| Tabla | Descripción |
|---|---|
| `usuario` | Datos de usuarios registrados (nombre, correo, clave, teléfono) |
| `reserva` | Reservaciones realizadas (nombre, correo, teléfono, fecha, hora) |
| `tiporeserva` | Reservaciones con tipo de evento especificado |
| `pagos` | Información de pagos (nombre, tarjeta, expiración, CVV) |

---

## Instalación

### Requisitos

- Servidor web con soporte PHP (ej. XAMPP, WAMP, Laragon)
- MySQL / MariaDB
- PHP 7.4 o superior

### Pasos

1. **Clona el repositorio:**
   ```bash
   git clone https://github.com/ianreyes8/RinconAzteca.git
   ```

2. **Copia los archivos** a la carpeta raíz de tu servidor (ej. `htdocs` en XAMPP).

3. **Importa la base de datos** desde phpMyAdmin o consola:
   ```bash
   mysql -u root -p < BASE/ra.sql
   ```

4. **Configura la conexión** en `conexion.php`:
   ```php
   $dbhost = "localhost";
   $dbuser = "tu_usuario";
   $dbpass = "tu_contraseña";
   $dbname = "ra";
   ```

5. **Abre el sitio** en tu navegador:
   ```
   http://localhost/RinconAzteca/index.html
   ```

---

## Uso

- Visita `index.html` para ver el sitio como visitante.
- Usa `index3.html` para registrarte o iniciar sesión.
- Una vez autenticado, serás redirigido a `indexuser.html` con acceso a reservaciones y carrito.

---

## ⚠️ Advertencias de Seguridad

> Este proyecto fue desarrollado con fines educativos. Antes de cualquier despliegue en producción, se recomienda corregir los siguientes puntos:

- **Credenciales expuestas:** el archivo `conexion.php` contiene usuario y contraseña de la BD en texto plano. Usa variables de entorno (`.env`) en su lugar.
- **SQL Injection:** las consultas en `iniciarsesion.php` y `registro.php` concatenan directamente los valores del usuario. Migrar a **consultas preparadas** (`mysqli_prepare`).
- **Contraseñas sin cifrar:** las claves se guardan y comparan en texto plano. Usar `password_hash()` y `password_verify()` de PHP.
- **Datos de pago:** no almacenar datos de tarjetas sin un sistema PCI-DSS certificado.

---

##  Para DPWEB
> Para ejecutar la base de datos local, alojar el proyecto en la carpeta xampp / htdocs para poder ejecutar el proyecto en localhost
-- http://localhost/RinconAzteca/
-- http://localhost/RinconAzteca/instalar.php

---

## 🧩 Etapa Final (DPWEB) — Sistema de gestión con roles

Sobre la base del sitio anterior, esta etapa agrega un backend en PHP con conexión real a la base de datos, autenticación con sesiones y 4 módulos de mantenimiento (CRUD), cada uno con permisos distintos según el rol del usuario.

### Cómo funciona

- **Instalación de la base de datos:** al abrir `instalar.php`, el sistema crea la base de datos, las 5 tablas (`usuario`, `menu`, `reserva`, `tiporeserva`, `pagos`) y las llena con datos de prueba (mínimo 5 registros por tabla). Es seguro ejecutarlo varias veces: solo crea lo que falta y solo llena las tablas que estén vacías. También muestra ahí mismo las cuentas de prueba generadas (ver abajo).
- **Login y sesiones:** `index3.html` → `iniciarsesion.php` valida el correo y la contraseña contra la tabla `usuario` (con `password_hash`/`password_verify`, sin contraseñas en texto plano) y abre una sesión PHP (`auth.php`) con cierre automático tras 30 minutos de inactividad.
- **Roles del sistema:** cada usuario tiene un rol, `Administrativo` o `Normal`, guardado en la tabla `usuario`:
  - **Administrativo:** acceso completo — puede agregar, modificar, eliminar y consultar en los 4 mantenimientos (Menú, Reservas, Eventos y Usuarios), viendo todos los registros del sistema.
  - **Normal:** solo puede consultar el menú y gestionar (agregar/modificar/eliminar) sus propias reservaciones y eventos; no ve los de otros usuarios ni tiene acceso a la gestión de usuarios.
- **Panel según el rol:** tras iniciar sesión, `panel.php` muestra las tarjetas de acceso a cada módulo. La tarjeta "Usuarios" solo aparece si el usuario autenticado es Administrativo.

### 🔑 Cómo acceder con permisos de administrador

1. Ejecuta primero `instalar.php` (si la base de datos aún no existe o está vacía) para crear las tablas y las cuentas de prueba.
   -- http://localhost/RinconAzteca/instalar.php
2. Ve a `index3.html` e inicia sesión con una cuenta de rol **Administrativo**:
   -- http://localhost/RinconAzteca/index3.html

   | Rol | Correo | Contraseña |
   |---|---|---|
   | Administrativo | `admin@rinconazteca.com` | `Admin123` |
   | Administrativo | `gerente@rinconazteca.com` | `Admin123` |
   | Normal (referencia) | `cliente@rinconazteca.com` | `Cliente123` |

3. Tras iniciar sesión serás dirigido a `panel.php`, ya con las 4 tarjetas visibles (Menú, Reservas, Eventos y **Usuarios**).
   -- http://localhost/RinconAzteca/panel.php
4. Desde `usuarios.php` puedes agregar, modificar, eliminar y consultar cualquier usuario del sistema, incluyendo su rol.
   -- http://localhost/RinconAzteca/usuarios.php

> ⚠️ Estas credenciales son datos de prueba para fines académicos (igual que el resto de datos sembrados por `instalar.php`). En un entorno real, cámbialas o elimina esas cuentas antes de exponer el sitio.

### Archivos clave de esta etapa

| Archivo | Función |
|---|---|
| `instalar.php` | Crea la base de datos, tablas y datos de prueba |
| `auth.php` | Sesiones PHP y control de acceso por rol (`requiere_login`, `requiere_rol`, `es_admin`) |
| `iniciarsesion.php` / `registro.php` | Login y registro de usuarios |
| `panel.php` | Panel principal, adaptado según el rol |
| `crud.php` | Motor reutilizable de los 4 mantenimientos (tabla, búsqueda, alta/baja/cambio, validaciones, CSRF, consultas preparadas) |
| `usuarios.php` | Mantenimiento de usuarios (solo Administrativo) |
| `gestion_menu.php` / `gestion_reservas.php` / `gestion_eventos.php` | Mantenimientos de menú, reservas y eventos |
| `logout.php` | Cierre de sesión |
