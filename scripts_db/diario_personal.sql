-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 27-11-2026 a las 20:58:59
-- Versión del servidor: 8.4.7
-- Versión de PHP: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `diario_personal`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_spanish_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_spanish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add Categoría', 1, 'add_categoria'),
(2, 'Can change Categoría', 1, 'change_categoria'),
(3, 'Can delete Categoría', 1, 'delete_categoria'),
(4, 'Can view Categoría', 1, 'view_categoria'),
(5, 'Can add Perfil de acceso', 2, 'add_perfilacceso'),
(6, 'Can change Perfil de acceso', 2, 'change_perfilacceso'),
(7, 'Can delete Perfil de acceso', 2, 'delete_perfilacceso'),
(8, 'Can view Perfil de acceso', 2, 'view_perfilacceso'),
(9, 'Can add Entrada', 3, 'add_entrada'),
(10, 'Can change Entrada', 3, 'change_entrada'),
(11, 'Can delete Entrada', 3, 'delete_entrada'),
(12, 'Can view Entrada', 3, 'view_entrada'),
(13, 'Can add Adjunto', 4, 'add_adjunto'),
(14, 'Can change Adjunto', 4, 'change_adjunto'),
(15, 'Can delete Adjunto', 4, 'delete_adjunto'),
(16, 'Can view Adjunto', 4, 'view_adjunto'),
(17, 'Can add Usuario', 5, 'add_usuario'),
(18, 'Can change Usuario', 5, 'change_usuario'),
(19, 'Can delete Usuario', 5, 'delete_usuario'),
(20, 'Can view Usuario', 5, 'view_usuario'),
(21, 'Can add Historial de estado', 6, 'add_historialestado'),
(22, 'Can change Historial de estado', 6, 'change_historialestado'),
(23, 'Can delete Historial de estado', 6, 'delete_historialestado'),
(24, 'Can view Historial de estado', 6, 'view_historialestado'),
(25, 'Can add Comentario', 7, 'add_comentario'),
(26, 'Can change Comentario', 7, 'change_comentario'),
(27, 'Can delete Comentario', 7, 'delete_comentario'),
(28, 'Can view Comentario', 7, 'view_comentario'),
(29, 'Can add Sesión / actividad', 8, 'add_sesionactividad'),
(30, 'Can change Sesión / actividad', 8, 'change_sesionactividad'),
(31, 'Can delete Sesión / actividad', 8, 'delete_sesionactividad'),
(32, 'Can view Sesión / actividad', 8, 'view_sesionactividad'),
(33, 'Can add log entry', 9, 'add_logentry'),
(34, 'Can change log entry', 9, 'change_logentry'),
(35, 'Can delete log entry', 9, 'delete_logentry'),
(36, 'Can view log entry', 9, 'view_logentry'),
(37, 'Can add permission', 10, 'add_permission'),
(38, 'Can change permission', 10, 'change_permission'),
(39, 'Can delete permission', 10, 'delete_permission'),
(40, 'Can view permission', 10, 'view_permission'),
(41, 'Can add group', 11, 'add_group'),
(42, 'Can change group', 11, 'change_group'),
(43, 'Can delete group', 11, 'delete_group'),
(44, 'Can view group', 11, 'view_group'),
(45, 'Can add user', 12, 'add_user'),
(46, 'Can change user', 12, 'change_user'),
(47, 'Can delete user', 12, 'delete_user'),
(48, 'Can view user', 12, 'view_user'),
(49, 'Can add content type', 13, 'add_contenttype'),
(50, 'Can change content type', 13, 'change_contenttype'),
(51, 'Can delete content type', 13, 'delete_contenttype'),
(52, 'Can view content type', 13, 'view_contenttype'),
(53, 'Can add session', 14, 'add_session'),
(54, 'Can change session', 14, 'change_session'),
(55, 'Can delete session', 14, 'delete_session'),
(56, 'Can view session', 14, 'view_session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_spanish_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_spanish_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1000000$QusZ75O4Zd1AamebRJjxqr$F3+9Aq9g9Xa3ghLoe9S7V/xreBktbihTYonWBca3BgI=', NULL, 1, 'bends', '', '', '', 1, 1, '2026-10-01 19:03:31.287109'),
(2, 'pbkdf2_sha256$1000000$xjuSGMuiyJUcFzKvRzfAaP$AGH2A37jwxmPvjPteI3E55dtxByLLylzSkJZmTlGLMg=', NULL, 1, 'ben', '', '', 'benjaminaravena999@gmail.com', 1, 1, '2026-10-01 19:10:32.765070'),
(3, 'pbkdf2_sha256$1000000$8xo0cfD2Xxq4sf1BrfaqXj$ovty4kqjnYl54E58gIPdZ9eLh7DNov39Nwq/9GuxxgY=', NULL, 1, 'jarad', '', '', 'jarad999@gmail.com', 1, 1, '2026-10-01 16:13:35.406079'),
(4, 'pbkdf2_sha256$1000000$zNjvD9QOGa5ciJo8BTe1ow$mDP/i2MuD1Svw2irmeqfvVEvYvwOZfpaoRY0R/Fy/7Q=', '2026-10-22 16:01:23.761396', 1, 'benja', '', '', '', 1, 1, '2026-10-02 18:10:43.907853'),
(5, 'pbkdf2_sha256$1000000$Y8ipgjEGEcL1reVdZ4ZyUL$JtTtMgw0Z2x1c4uobC/iP31QAOzlv19Yo7glRKi4YIQ=', NULL, 0, 'benjamin', '', '', '', 0, 1, '2026-10-02 18:14:11.408304');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_adjunto`
--

DROP TABLE IF EXISTS `diario_personal_adjunto`;
CREATE TABLE IF NOT EXISTS `diario_personal_adjunto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tipo` varchar(20) COLLATE utf8mb4_spanish_ci NOT NULL,
  `archivo` varchar(100) COLLATE utf8mb4_spanish_ci NOT NULL,
  `tamano_bytes` int UNSIGNED DEFAULT NULL,
  `fecha_subida` datetime(6) NOT NULL,
  `entrada_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `diario_personal_adjunto_entrada_id_505fde81` (`entrada_id`)
) ;

--
-- Volcado de datos para la tabla `diario_personal_adjunto`
--

INSERT INTO `diario_personal_adjunto` (`id`, `tipo`, `archivo`, `tamano_bytes`, `fecha_subida`, `entrada_id`) VALUES
(1, 'imagen', 'adjuntos/2026/10/caminata-matutina.jpg', 245760, '2026-10-05 08:00:00.000000', 2),
(2, 'documento', 'adjuntos/2026/10/plan-del-proyecto.pdf', 512000, '2026-10-07 11:45:00.000000', 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_categoria`
--

DROP TABLE IF EXISTS `diario_personal_categoria`;
CREATE TABLE IF NOT EXISTS `diario_personal_categoria` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_spanish_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_spanish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `diario_personal_categoria`
--

INSERT INTO `diario_personal_categoria` (`id`, `nombre`, `descripcion`) VALUES
(1, 'Reflexiones', 'Ideas y aprendizajes personales.'),
(2, 'Bienestar', 'Notas sobre salud y autocuidado..'),
(3, 'Lecturas', 'Libros, artículos y recomendaciones.'),
(4, 'Proyectos', 'Seguimiento de ideas y objetivos.'),
(5, 'Salud', 'Hábitos, bienestar y consultas médicas.'),
(6, 'Viajes', 'Recuerdos y planes de viaje.'),
(7, 'Emociones', 'Pensamientos y estados de ánimo.'),
(8, 'Metas', 'Objetivos y seguimiento de proyectos personales.'),
(9, 'Deporte', 'Todo lo relacionado con Deporte, estilo de vida Fitness'),
(10, 'test', 'testcategoria'),
(11, 'test2', 'test2');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_comentario`
--

DROP TABLE IF EXISTS `diario_personal_comentario`;
CREATE TABLE IF NOT EXISTS `diario_personal_comentario` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `contenido` longtext COLLATE utf8mb4_spanish_ci NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `entrada_id` bigint NOT NULL,
  `autor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `diario_personal_comentario_entrada_id_4935ff59` (`entrada_id`),
  KEY `diario_personal_comentario_autor_id_95437155` (`autor_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `diario_personal_comentario`
--

INSERT INTO `diario_personal_comentario` (`id`, `contenido`, `fecha`, `entrada_id`, `autor_id`) VALUES
(1, 'Me gusto la idea de reservar un momento sin Pantallas.', '2026-10-05 13:20:00.000000', 2, 3),
(2, 'Los objetivos estan claros. Mucho exito con el proyecto.', '2026-10-07 14:10:00.000000', 4, 1),
(3, 'Beber al menos 2 litros de Agua al día.', '2026-10-22 16:02:11.971388', 2, 4),
(4, 'No dejar para mañana lo que podemos hacer hoy', '2026-11-06 18:01:48.800755', 2, 4),
(5, 'test', '2026-11-27 17:24:33.848834', 5, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_entrada`
--

DROP TABLE IF EXISTS `diario_personal_entrada`;
CREATE TABLE IF NOT EXISTS `diario_personal_entrada` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `titulo` varchar(200) COLLATE utf8mb4_spanish_ci NOT NULL,
  `contenido` longtext COLLATE utf8mb4_spanish_ci NOT NULL,
  `estado` varchar(20) COLLATE utf8mb4_spanish_ci NOT NULL,
  `visibilidad` varchar(10) COLLATE utf8mb4_spanish_ci NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `fecha_modificacion` datetime(6) NOT NULL,
  `autor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `diario_pers_autor_i_6ae52b_idx` (`autor_id`,`estado`),
  KEY `diario_pers_visibil_6524f3_idx` (`visibilidad`,`estado`),
  KEY `diario_personal_entrada_estado_ba9457f8` (`estado`),
  KEY `diario_personal_entrada_visibilidad_10510c6b` (`visibilidad`),
  KEY `diario_personal_entrada_fecha_creacion_0084a1f7` (`fecha_creacion`),
  KEY `diario_personal_entrada_autor_id_3addb250` (`autor_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `diario_personal_entrada`
--

INSERT INTO `diario_personal_entrada` (`id`, `titulo`, `contenido`, `estado`, `visibilidad`, `fecha_creacion`, `fecha_modificacion`, `autor_id`) VALUES
(1, 'Una pausa para ordenar las ideas', 'Hoy reserve unos minutos para escribir con calma y definir mis prioridades de la semana.', 'borrador', 'privada', '2026-10-04 09:00:00.000000', '2026-10-04 09:00:00.000000', 1),
(2, 'Pequenos habitos para una semana mejor', 'Caminar al aire libre y desconectarme un rato de las pantallas me ayudo a recuperar energia.', 'publicada', 'publica', '2026-10-04 11:30:00.000000', '2026-10-05 08:10:00.000000', 1),
(3, 'Notas de una lectura reciente', 'Anote algunas ideas del libro que estoy leyendo para revisarlas mas adelante.', 'archivada', 'privada', '2026-10-05 14:00:00.000000', '2026-10-06 16:45:00.000000', 2),
(4, 'Objetivos para el nuevo proyecto', 'Defini tres objetivos iniciales y los pasos que necesito completar durante este mes.', 'publicada', 'publica', '2026-10-06 10:00:00.000000', '2026-10-07 12:20:00.000000', 3),
(5, 'Diario de vida', 'Esta es mi primera publicación en este diario Online.', 'publicada', 'privada', '2026-10-08 16:38:33.355326', '2026-11-27 17:32:26.265313', 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_entrada_categorias`
--

DROP TABLE IF EXISTS `diario_personal_entrada_categorias`;
CREATE TABLE IF NOT EXISTS `diario_personal_entrada_categorias` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `entrada_id` bigint NOT NULL,
  `categoria_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `diario_personal_entrada__entrada_id_categoria_id_a686d197_uniq` (`entrada_id`,`categoria_id`),
  KEY `diario_personal_entrada_categorias_entrada_id_897ae828` (`entrada_id`),
  KEY `diario_personal_entrada_categorias_categoria_id_381fd49c` (`categoria_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `diario_personal_entrada_categorias`
--

INSERT INTO `diario_personal_entrada_categorias` (`id`, `entrada_id`, `categoria_id`) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 2, 2),
(4, 3, 1),
(5, 3, 3),
(6, 4, 4),
(7, 5, 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_historialestado`
--

DROP TABLE IF EXISTS `diario_personal_historialestado`;
CREATE TABLE IF NOT EXISTS `diario_personal_historialestado` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `estado_anterior` varchar(20) COLLATE utf8mb4_spanish_ci NOT NULL,
  `estado_nuevo` varchar(20) COLLATE utf8mb4_spanish_ci NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `motivo` longtext COLLATE utf8mb4_spanish_ci NOT NULL,
  `entrada_id` bigint NOT NULL,
  `usuario_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `diario_personal_historialestado_fecha_647353c3` (`fecha`),
  KEY `diario_personal_historialestado_entrada_id_a9b251c1` (`entrada_id`),
  KEY `diario_personal_historialestado_usuario_id_628e4255` (`usuario_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `diario_personal_historialestado`
--

INSERT INTO `diario_personal_historialestado` (`id`, `estado_anterior`, `estado_nuevo`, `fecha`, `motivo`, `entrada_id`, `usuario_id`) VALUES
(1, 'borrador', 'publicada', '2026-10-05 08:10:00.000000', 'Entrada revisada y publicada por su autora.', 2, 1),
(2, 'borrador', 'publicada', '2026-10-05 15:00:00.000000', 'Publicacion inicial de la nota.', 3, 2),
(3, 'publicada', 'archivada', '2026-10-06 16:45:00.000000', 'Se archivo despues de completar su revision.', 3, 2),
(4, 'borrador', 'publicada', '2026-10-07 12:20:00.000000', 'Objetivos compartidos para recibir comentarios.', 4, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_perfilacceso`
--

DROP TABLE IF EXISTS `diario_personal_perfilacceso`;
CREATE TABLE IF NOT EXISTS `diario_personal_perfilacceso` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) COLLATE utf8mb4_spanish_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_spanish_ci NOT NULL,
  `puede_administrar` tinyint(1) NOT NULL,
  `puede_auditar` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `diario_personal_perfilacceso`
--

INSERT INTO `diario_personal_perfilacceso` (`id`, `nombre`, `descripcion`, `puede_administrar`, `puede_auditar`) VALUES
(1, 'Administrador', 'Gestiona usuarios y contenido del diario.', 1, 1),
(2, 'Auditor', 'Consulta los registros de auditoría.', 0, 1),
(3, 'Usuario', 'Escribe y consulta sus entradas personales.', 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_sesionactividad`
--

DROP TABLE IF EXISTS `diario_personal_sesionactividad`;
CREATE TABLE IF NOT EXISTS `diario_personal_sesionactividad` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `accion` varchar(100) COLLATE utf8mb4_spanish_ci NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `ip_address` char(39) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `detalle` json NOT NULL,
  `usuario_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `diario_personal_sesionactividad_fecha_19cad5b9` (`fecha`),
  KEY `diario_personal_sesionactividad_usuario_id_6daa2fe1` (`usuario_id`),
  KEY `diario_pers_usuario_d75a57_idx` (`usuario_id`,`fecha`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `diario_personal_sesionactividad`
--

INSERT INTO `diario_personal_sesionactividad` (`id`, `accion`, `fecha`, `ip_address`, `detalle`, `usuario_id`) VALUES
(1, 'crear_entrada', '2026-10-04 09:00:00.000000', '192.0.2.10', '{\"origen\": \"web\", \"entrada_id\": 1}', 1),
(2, 'consultar_entrada', '2026-10-05 08:10:00.000000', '192.0.2.20', '{\"origen\": \"web\", \"entrada_id\": 2}', 2),
(3, 'comentar_entrada', '2026-10-05 13:20:00.000000', NULL, '{\"entrada_id\": 2, \"comentario_id\": 1}', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_usuario`
--

DROP TABLE IF EXISTS `diario_personal_usuario`;
CREATE TABLE IF NOT EXISTS `diario_personal_usuario` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_spanish_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_spanish_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `diario_personal_usuario`
--

INSERT INTO `diario_personal_usuario` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`, `fecha_registro`, `activo`) VALUES
(1, '!', NULL, 0, 'Ana', 'Ana', 'Rojas', 'ana.rojas9@example.com', 0, 1, '2026-10-01 09:00:00.000000', '2026-10-01 09:00:00.000000', 1),
(2, '!', NULL, 0, 'carlos', 'Carlos', 'Mendez', 'carlos.mendez@example.com', 0, 1, '2026-10-02 10:30:00.000000', '2026-10-02 10:30:00.000000', 1),
(3, '!', NULL, 0, 'sofia', 'Sofia', 'Vega', 'sofia.vega@example.com', 0, 1, '2026-10-03 08:15:00.000000', '2026-10-03 08:15:00.000000', 1),
(4, '12345678', NULL, 0, 'Benjamín', 'Benjamín', 'Aravena', 'benjamin@gmail.com', 0, 1, '2026-10-08 16:30:13.000000', '2026-10-08 16:33:18.229783', 1),
(5, '123', NULL, 0, 'usuario_test', 'Usuario', 'Test', 'usuariotest@gmail.com', 0, 1, '2026-10-29 16:00:45.000000', '2026-10-29 16:01:30.519051', 1),
(6, 'pbkdf2_sha256$1000000$HHxh0FBV2DAbwt93UPfMRl$dnKTstfrmgD8hb/LbLSo869NqabrIqgLbOyWN1H1jf0=', NULL, 0, 'wrld_999', 'wrld', '999', 'wrld@gmail.com', 0, 1, '2026-11-05 16:23:16.701218', '2026-11-05 16:23:17.193090', 1),
(7, 'pbkdf2_sha256$1000000$4o8nz1oKOxmbnZh3Tc5PmP$/BQ9YxNVB4NNJgLo6iqvAw3FTYz2cMoSMxjuYMvLj6w=', NULL, 0, 'usuario2', 'usuario', '2', 'usuario2@gmail.com', 0, 1, '2026-11-06 17:22:01.038353', '2026-11-06 17:22:01.478753', 1),
(8, 'pbkdf2_sha256$1000000$OXTVr2HpgyT8KP4Gugqum8$OAy+WO7qf69kgcG1zPRez4+hyDHk55KaB8KGucNHryE=', NULL, 0, 'test2', 'test2', 'user', 'test2@gmail.com', 0, 0, '2026-11-27 17:33:31.170789', '2026-11-27 17:33:31.620806', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_usuario_groups`
--

DROP TABLE IF EXISTS `diario_personal_usuario_groups`;
CREATE TABLE IF NOT EXISTS `diario_personal_usuario_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `diario_personal_usuario_groups_usuario_id_group_id_930e7b5d_uniq` (`usuario_id`,`group_id`),
  KEY `diario_personal_usuario_groups_usuario_id_9508082b` (`usuario_id`),
  KEY `diario_personal_usuario_groups_group_id_0c2506d5` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_usuario_perfiles`
--

DROP TABLE IF EXISTS `diario_personal_usuario_perfiles`;
CREATE TABLE IF NOT EXISTS `diario_personal_usuario_perfiles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint NOT NULL,
  `perfilacceso_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `diario_personal_usuario__usuario_id_perfilacceso__da2e0afd_uniq` (`usuario_id`,`perfilacceso_id`),
  KEY `diario_personal_usuario_perfiles_usuario_id_9ce40135` (`usuario_id`),
  KEY `diario_personal_usuario_perfiles_perfilacceso_id_50a78002` (`perfilacceso_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `diario_personal_usuario_perfiles`
--

INSERT INTO `diario_personal_usuario_perfiles` (`id`, `usuario_id`, `perfilacceso_id`) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diario_personal_usuario_user_permissions`
--

DROP TABLE IF EXISTS `diario_personal_usuario_user_permissions`;
CREATE TABLE IF NOT EXISTS `diario_personal_usuario_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `diario_personal_usuario__usuario_id_permission_id_de29bf6d_uniq` (`usuario_id`,`permission_id`),
  KEY `diario_personal_usuario_user_permissions_usuario_id_13a1d34b` (`usuario_id`),
  KEY `diario_personal_usuario_user_permissions_permission_id_ad61d1a8` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_spanish_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_spanish_ci NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext COLLATE utf8mb4_spanish_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ;

--
-- Volcado de datos para la tabla `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-10-02 18:14:11.841605', '5', 'benjamin', 1, '[{\"added\": {}}]', 12, 4),
(2, '2026-10-08 16:33:18.239768', '4', 'Benjamín', 1, '[{\"added\": {}}]', 5, 4),
(3, '2026-10-08 16:38:33.358427', '5', 'Diario de vida (Publicada)', 1, '[{\"added\": {}}]', 3, 4),
(4, '2026-10-22 16:02:11.972387', '3', 'Comentario de Benjamín en 2', 1, '[{\"added\": {}}]', 7, 4),
(5, '2026-10-29 16:01:30.526049', '5', 'usuario_test', 1, '[{\"added\": {}}]', 5, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_spanish_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_spanish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'diario_personal', 'categoria'),
(2, 'diario_personal', 'perfilacceso'),
(3, 'diario_personal', 'entrada'),
(4, 'diario_personal', 'adjunto'),
(5, 'diario_personal', 'usuario'),
(6, 'diario_personal', 'historialestado'),
(7, 'diario_personal', 'comentario'),
(8, 'diario_personal', 'sesionactividad'),
(9, 'admin', 'logentry'),
(10, 'auth', 'permission'),
(11, 'auth', 'group'),
(12, 'auth', 'user'),
(13, 'contenttypes', 'contenttype'),
(14, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_spanish_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_spanish_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-09-26 01:30:35.984649'),
(2, 'auth', '0001_initial', '2026-09-26 01:30:36.553588'),
(3, 'admin', '0001_initial', '2026-09-26 01:30:36.701386'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-09-26 01:30:36.701386'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-09-26 01:30:36.707821'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-09-26 01:30:36.766834'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-09-26 01:30:36.789309'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-09-26 01:30:36.822633'),
(9, 'auth', '0004_alter_user_username_opts', '2026-09-26 01:30:36.825719'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-09-26 01:30:36.857939'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-09-26 01:30:36.857939'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-09-26 01:30:36.857939'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-09-26 01:30:36.890052'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-09-26 01:30:36.915951'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-09-26 01:30:36.949801'),
(16, 'auth', '0011_update_proxy_permissions', '2026-09-26 01:30:36.957485'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-09-26 01:30:36.985018'),
(18, 'diario_personal', '0001_initial', '2026-09-26 01:30:38.061769'),
(19, 'sessions', '0001_initial', '2026-09-26 01:30:38.090430');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_spanish_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_spanish_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('y7yyqsvkmkfvfciadc2iipo539e27jqs', '.eJxVjDsOwjAQBe_iGln-xetQ0nOGaHe9wQHkSHFSIe4OkVJA-2bmvdSA21qGrckyTFmdVVCn342QH1J3kO9Yb7Pmua7LRHpX9EGbvs5ZnpfD_Tso2Mq37uIIOXhgwiw2BExkGADG0ZN3iVMwzoI1TFaiz5yEo4kOe6DQu07U-wPrnTfS:1xCkX3:7-tnjUcUbF5MS0QVp1xGF9JemWYa5qOasOfRgpKxc4o', '2026-10-16 18:11:05.421302'),
('sd1cflreydxgexichiqnubkdoyv2xgia', '.eJxVjDsOwjAQBe_iGln-xetQ0nOGaHe9wQHkSHFSIe4OkVJA-2bmvdSA21qGrckyTFmdVVCn342QH1J3kO9Yb7Pmua7LRHpX9EGbvs5ZnpfD_Tso2Mq37uIIOXhgwiw2BExkGADG0ZN3iVMwzoI1TFaiz5yEo4kOe6DQu07U-wPrnTfS:1xJy2V:tDwmpjKX25Nzlrj6zwKSGWJrEVkQbDxCdKBytD26FfE', '2026-11-05 16:01:23.778583');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
