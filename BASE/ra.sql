-- =====================================================================
-- RINCÓN AZTECA - Base de datos 'ra'   (versión DPWEB - etapa final)
-- Motor: MySQL / MariaDB (InnoDB, utf8mb4)
-- 5 tablas: usuario, menu, reserva, tiporeserva, pagos
--
-- Uso:
--   phpMyAdmin -> pestaña Importar -> seleccionar este archivo
--   o bien:  mysql -u root -p < BASE/ra.sql
--
-- Cuentas de prueba (las contraseñas están guardadas con hash bcrypt):
--   Administrativo  admin@rinconazteca.com    Admin123
--   Administrativo  gerente@rinconazteca.com  Admin123
--   Normal          cliente@rinconazteca.com  Cliente123
--
-- Nota: en hostings donde la base ya existe (ej. Railway), omite la
-- sentencia CREATE DATABASE y el USE, y selecciona tu base antes de importar.
-- =====================================================================

CREATE DATABASE IF NOT EXISTS ra
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ra;

-- ---------------------------------------------------------------------
-- REINICIO TOTAL (opcional)
-- Si ya tenías una base 'ra' de la etapa anterior (con otras columnas),
-- descomenta estas líneas para borrarla y recrearla desde cero.
-- ¡Esto elimina todos los datos actuales!
-- ---------------------------------------------------------------------
-- DROP TABLE IF EXISTS pedido_detalle, detalle_pedido, resumen_pago;
-- DROP TABLE IF EXISTS pagos, tiporeserva, reserva, menu, usuario;

-- =====================================================================
-- TABLAS
-- =====================================================================

CREATE TABLE IF NOT EXISTS usuario (
  id_user         INT AUTO_INCREMENT PRIMARY KEY,
  nombre          VARCHAR(80)  NOT NULL,
  clave           VARCHAR(255) NOT NULL,                 -- hash de password_hash()
  correo          VARCHAR(100) NOT NULL UNIQUE,
  telefono        VARCHAR(20)  NOT NULL,
  rol             ENUM('Administrativo','Normal') NOT NULL DEFAULT 'Normal',
  fecha_registro  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS menu (
  id_plato     INT AUTO_INCREMENT PRIMARY KEY,
  nombre       VARCHAR(80)  NOT NULL,
  categoria    ENUM('Entrada','Platillo','Bebida','Postre') NOT NULL,
  descripcion  VARCHAR(255) NOT NULL,
  precio       DECIMAL(6,2) NOT NULL,
  imagen       VARCHAR(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS reserva (
  id_reserva    INT AUTO_INCREMENT PRIMARY KEY,
  nombre        VARCHAR(80)  NOT NULL,
  correo        VARCHAR(100) NOT NULL,
  telefono      VARCHAR(20)  NOT NULL,
  fecha         DATE         NOT NULL,
  hora          TIME         NOT NULL,
  preferencias  TEXT         NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS tiporeserva (
  id_reserva   INT AUTO_INCREMENT PRIMARY KEY,
  nombre       VARCHAR(80)  NOT NULL,
  correo       VARCHAR(100) NOT NULL,
  telefono     VARCHAR(20)  NOT NULL,
  fecha        DATE         NOT NULL,
  hora         TIME         NOT NULL,
  tiporeserva  VARCHAR(100) NOT NULL                     -- tipo de evento
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS pagos (
  id_pago          INT AUTO_INCREMENT PRIMARY KEY,
  primerNombre     VARCHAR(50) NOT NULL,
  primerApellido   VARCHAR(50) NOT NULL,
  numeroTarjeta    VARCHAR(16) NOT NULL,                 -- solo datos de prueba
  fechaExpiracion  VARCHAR(5)  NOT NULL,                 -- formato MM/AA
  cvv              VARCHAR(4)  NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------------------------------
-- ACTUALIZACIÓN de una tabla 'usuario' de la versión anterior (opcional)
-- Solo MariaDB (XAMPP). Si no tienes la columna 'rol', descomenta:
-- ---------------------------------------------------------------------
-- ALTER TABLE usuario ADD COLUMN IF NOT EXISTS rol ENUM('Administrativo','Normal') NOT NULL DEFAULT 'Normal';
-- ALTER TABLE usuario ADD COLUMN IF NOT EXISTS fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP;
-- ALTER TABLE usuario MODIFY clave VARCHAR(255) NOT NULL;

-- =====================================================================
-- DATOS DE PRUEBA (solo se insertan si la tabla está vacía)
-- =====================================================================

-- Usuarios
INSERT INTO usuario (nombre, clave, correo, telefono, rol)
SELECT * FROM (
  SELECT 'Administrador Rincón Azteca' AS nombre, '$2b$12$NpH2Bf.vB7gLwYbWGVmnluXHYjlr/G4O6OW1SqVh5agd2OG0AkTAy' AS clave, 'admin@rinconazteca.com' AS correo, '7507-7621' AS telefono, 'Administrativo' AS rol
  UNION ALL
  SELECT 'Gerente de Sala', '$2b$12$NpH2Bf.vB7gLwYbWGVmnluXHYjlr/G4O6OW1SqVh5agd2OG0AkTAy', 'gerente@rinconazteca.com', '2222-0001', 'Administrativo'
  UNION ALL
  SELECT 'Cliente de Prueba', '$2b$12$wCgSVp/YX7BFpCzQbaRcKOk1Ie1GEHb2I1avJuZdHOmi9L4PHyFyC', 'cliente@rinconazteca.com', '7000-0001', 'Normal'
  UNION ALL
  SELECT 'Ana Martínez', '$2b$12$wCgSVp/YX7BFpCzQbaRcKOk1Ie1GEHb2I1avJuZdHOmi9L4PHyFyC', 'ana.martinez@correo.com', '7000-0002', 'Normal'
  UNION ALL
  SELECT 'Carlos Rivas', '$2b$12$wCgSVp/YX7BFpCzQbaRcKOk1Ie1GEHb2I1avJuZdHOmi9L4PHyFyC', 'carlos.rivas@correo.com', '7000-0003', 'Normal'
  UNION ALL
  SELECT 'Lucía Hernández', '$2b$12$wCgSVp/YX7BFpCzQbaRcKOk1Ie1GEHb2I1avJuZdHOmi9L4PHyFyC', 'lucia.hernandez@correo.com', '7000-0004', 'Normal'
) AS datos
WHERE NOT EXISTS (SELECT 1 FROM usuario);

-- Menú (24 platillos)
INSERT INTO menu (nombre, categoria, descripcion, precio, imagen)
SELECT * FROM (
  SELECT 'Pan Con Ajo' AS nombre, 'Entrada' AS categoria, '7 ordenes de Panes Con Ajo con aderezos adicionales' AS descripcion, 4.90 AS precio, 'menu/Entrads/entrada1.jpg' AS imagen
  UNION ALL
  SELECT 'Papas Locas', 'Entrada', 'Papas con Carne, queso Cheddar, queso, salsa de tomate, pollo', 2.50, 'menu/Entrads/entrada2.jpg'
  UNION ALL
  SELECT 'Pan Con Carne', 'Entrada', 'Papa con Carne molida y queso Cheddar', 3.00, 'menu/Entrads/entrada3.jpg'
  UNION ALL
  SELECT 'Alitas', 'Entrada', 'Alitas Bufalo, con Adereso ranch, BBQ', 3.25, 'menu/Entrads/entrada4.jpg'
  UNION ALL
  SELECT 'Aros de Cebolla', 'Entrada', 'Aros de Cebolla con salsa Bufalo y BBQ', 2.15, 'menu/Entrads/entrada5.jpg'
  UNION ALL
  SELECT 'Chile Con Queso', 'Entrada', 'Bowl con una crema de chile y queso con trozos de tocino y verduras', 2.85, 'menu/Entrads/entrada6.jpg'
  UNION ALL
  SELECT 'Burritos', 'Platillo', 'Papas con Carne, queso Cheddar, queso, salsa de tomate, pollo', 3.50, 'menu/Platillo/menu1.jpg'
  UNION ALL
  SELECT 'Tacos de Pastor', 'Platillo', 'Tacos de Pastor con salsa roja o verde', 2.75, 'menu/Platillo/menu2.jpg'
  UNION ALL
  SELECT 'Sopa de Tortilla', 'Platillo', 'Aguacate, quesillo, tortilla frita', 2.25, 'menu/Platillo/menu3.jpg'
  UNION ALL
  SELECT 'Flautas', 'Platillo', 'Flautas de pollo, pastor o chorizo', 1.50, 'menu/Platillo/menu4.jpg'
  UNION ALL
  SELECT 'Tortas', 'Platillo', 'Tortas de pollo, carne o mixtas', 2.50, 'menu/Platillo/menu5.jpg'
  UNION ALL
  SELECT 'Pozole', 'Platillo', 'Sopa a base de maiz, con carne e ingredientes complementarios', 3.25, 'menu/Platillo/menu6.jpg'
  UNION ALL
  SELECT 'Horchata', 'Bebida', 'Horchata clasica, de mani y coco', 1.30, 'menu/Bebidas/Bebida1.jpg'
  UNION ALL
  SELECT 'Cebada', 'Bebida', 'Fresco de Cebada', 1.25, 'menu/Bebidas/Bebida2.jpg'
  UNION ALL
  SELECT 'Tamarindo', 'Bebida', 'Fresco de Tamarindo', 1.00, 'menu/Bebidas/Bebida3.jpg'
  UNION ALL
  SELECT 'Michelada', 'Bebida', 'Tajin, Cerveza a eleccion, limon', 2.60, 'menu/Bebidas/Bebida4.jpg'
  UNION ALL
  SELECT 'Gaseosas', 'Bebida', 'Fresa, Uva, Fanta, Pepsi, Sprite, Coca Cola', 1.35, 'menu/Bebidas/Bebida5.jpg'
  UNION ALL
  SELECT 'Fresco de Jamaica', 'Bebida', 'Fresco de Jamaica', 1.20, 'menu/Bebidas/Bebida6.jpg'
  UNION ALL
  SELECT 'Cheesecake', 'Postre', 'Tarta de Queso con Jalea de Fresa', 3.25, 'menu/Postre/postres1.jpg'
  UNION ALL
  SELECT 'Brownie', 'Postre', 'Brownie de Chocolate con Helado de vainilla', 2.50, 'menu/Postre/postres2.jpg'
  UNION ALL
  SELECT 'Flan', 'Postre', 'Flan de Caramelo', 1.50, 'menu/Postre/postres4.jpg'
  UNION ALL
  SELECT 'Helado', 'Postre', 'Bowl de Helado de vainilla, fresa y chocolates con frutas', 3.75, 'menu/Postre/postres3.jpg'
  UNION ALL
  SELECT 'Pastel de Oreo', 'Postre', 'Pastel de Helado con Galletas Oreo', 2.75, 'menu/Postre/postres5.jpg'
  UNION ALL
  SELECT 'Crepas', 'Postre', 'Crepas con Chocolate o Caramelo y frutas', 3.25, 'menu/Postre/postres6.jpg'
) AS datos
WHERE NOT EXISTS (SELECT 1 FROM menu);

-- Reservaciones de mesa
INSERT INTO reserva (nombre, correo, telefono, fecha, hora, preferencias)
SELECT * FROM (
  SELECT 'Ana Martínez' AS nombre, 'ana.martinez@correo.com' AS correo, '7000-0002' AS telefono, '2026-12-06' AS fecha, '12:30:00' AS hora, 'Mesa cerca de la ventana' AS preferencias
  UNION ALL
  SELECT 'Carlos Rivas', 'carlos.rivas@correo.com', '7000-0003', '2026-12-06', '19:00:00', 'Sin picante'
  UNION ALL
  SELECT 'Lucía Hernández', 'lucia.hernandez@correo.com', '7000-0004', '2026-12-07', '13:00:00', NULL
  UNION ALL
  SELECT 'Cliente de Prueba', 'cliente@rinconazteca.com', '7000-0001', '2026-12-12', '20:00:00', 'Silla para bebé'
  UNION ALL
  SELECT 'Mariano Alvarenga', 'mariano@correo.com', '7000-0005', '2026-12-13', '14:15:00', 'Mesa para 6 personas'
  UNION ALL
  SELECT 'Diego Guerra', 'diego@correo.com', '7000-0006', '2026-12-14', '18:30:00', NULL
) AS datos
WHERE NOT EXISTS (SELECT 1 FROM reserva);

-- Reservaciones de eventos
INSERT INTO tiporeserva (nombre, correo, telefono, fecha, hora, tiporeserva)
SELECT * FROM (
  SELECT 'Ana Martínez' AS nombre, 'ana.martinez@correo.com' AS correo, '7000-0002' AS telefono, '2026-12-19' AS fecha, '15:00:00' AS hora, 'Cumpleaños' AS tiporeserva
  UNION ALL
  SELECT 'Carlos Rivas', 'carlos.rivas@correo.com', '7000-0003', '2026-12-20', '18:00:00', 'Reunión de empresa'
  UNION ALL
  SELECT 'Lucía Hernández', 'lucia.hernandez@correo.com', '7000-0004', '2026-12-21', '12:00:00', 'Graduación'
  UNION ALL
  SELECT 'Cesar Guardado', 'cesar@correo.com', '7000-0007', '2026-12-26', '19:30:00', 'Aniversario'
  UNION ALL
  SELECT 'Leonardo Vásquez', 'leonardo@correo.com', '7000-0008', '2026-12-31', '20:00:00', 'Fiesta de fin de año'
) AS datos
WHERE NOT EXISTS (SELECT 1 FROM tiporeserva);

-- Pagos (números de tarjeta de ejemplo, no reales)
INSERT INTO pagos (primerNombre, primerApellido, numeroTarjeta, fechaExpiracion, cvv)
SELECT * FROM (
  SELECT 'Ana' AS primerNombre, 'Martínez' AS primerApellido, '4111111111111111' AS numeroTarjeta, '12/28' AS fechaExpiracion, '123' AS cvv
  UNION ALL
  SELECT 'Carlos', 'Rivas', '4242424242424242', '11/27', '123'
  UNION ALL
  SELECT 'Lucía', 'Hernández', '5555555555554444', '10/29', '123'
  UNION ALL
  SELECT 'Mariano', 'Alvarenga', '5105105105105100', '09/28', '123'
  UNION ALL
  SELECT 'Diego', 'Guerra', '4012888888881881', '08/27', '123'
) AS datos
WHERE NOT EXISTS (SELECT 1 FROM pagos);
