-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 06-03-2026 a las 03:20:43
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `imprenta`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('corungino@hotmail.com|127.0.0.1', 'i:1;', 1772735407),
('corungino@hotmail.com|127.0.0.1:timer', 'i:1772735407;', 1772735407);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cotizaciones`
--

CREATE TABLE `cotizaciones` (
  `id_cotizacion` bigint(20) UNSIGNED NOT NULL,
  `fecha_creacion` date NOT NULL,
  `fecha_vigencia` date NOT NULL,
  `estado_c` varchar(255) NOT NULL,
  `id_usuario` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cotizaciones`
--

INSERT INTO `cotizaciones` (`id_cotizacion`, `fecha_creacion`, `fecha_vigencia`, `estado_c`, `id_usuario`, `created_at`, `updated_at`) VALUES
(1, '2026-02-14', '2026-02-28', 'en espera', 4, '2026-02-15 02:55:19', '2026-02-15 02:55:19'),
(3, '2026-02-06', '2026-02-28', 'terminado', 4, '2026-02-17 08:07:45', '2026-02-17 08:07:45'),
(4, '2026-02-17', '2026-02-18', 'terminado', 7, '2026-02-18 00:58:14', '2026-02-18 00:58:14');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_cotizacion`
--

CREATE TABLE `detalle_cotizacion` (
  `id_detalle` bigint(20) UNSIGNED NOT NULL,
  `descripcion_cot` varchar(255) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `id_cotizacion` bigint(20) UNSIGNED NOT NULL,
  `id_producto` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `detalle_cotizacion`
--

INSERT INTO `detalle_cotizacion` (`id_detalle`, `descripcion_cot`, `cantidad`, `precio_unitario`, `subtotal`, `id_cotizacion`, `id_producto`, `created_at`, `updated_at`) VALUES
(2, 'taza con diseño de dragon ball', 80, 80.00, 6400.00, 3, 4, NULL, NULL),
(4, 'abarrotes bober', 15, 100.00, 1500.00, 4, 1, NULL, NULL),
(5, 'diseño de goku', 100, 350.00, 35000.00, 4, 5, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `entradas`
--

CREATE TABLE `entradas` (
  `id_entrada` bigint(20) UNSIGNED NOT NULL,
  `id_producto` bigint(20) UNSIGNED NOT NULL,
  `cantidad` int(11) NOT NULL,
  `costo_unitario` decimal(10,2) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `fecha_entrada` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `entradas`
--

INSERT INTO `entradas` (`id_entrada`, `id_producto`, `cantidad`, `costo_unitario`, `observaciones`, `fecha_entrada`, `created_at`, `updated_at`) VALUES
(1, 1, 1000, 56.00, 'ninguna', '2026-02-18', '2026-02-19 09:44:22', '2026-02-19 09:44:22'),
(2, 5, 1500, 150.00, 'ninguna', '2026-02-19', '2026-02-19 09:45:18', '2026-02-19 09:45:18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2026_02_05_203347_usuarios', 1),
(2, '2026_02_06_180730_provedores', 2),
(3, '2026_02_06_181814_productos', 3),
(4, '2026_02_06_183033_cotizacion', 4),
(5, '2026_02_06_183942_detalle_cotizacion', 5),
(10, '2026_02_10_011117_add_password_to_usuarios_table', 6),
(11, '2026_02_10_020838_create_sessions_table', 6),
(12, '2026_02_10_021525_create_cache_table', 6),
(13, '2026_02_18_025535_registro_produccion', 7),
(14, '2026_02_18_051140_entradasproducto', 8),
(15, '2026_02_19_034728_drop_total_estimado_from_cotizaciones_table', 9),
(17, '2026_02_24_030253_add_role_to_usuarios_table', 10),
(18, '2026_02_24_031322_drop_tipo_usuario_from_usuarios_table', 10),
(19, '2026_02_27_155701_add_remember_token_to_usuarios_table', 11);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` bigint(20) UNSIGNED NOT NULL,
  `nombre_p` varchar(255) NOT NULL,
  `descripcion_p` varchar(255) NOT NULL,
  `unidad_m` varchar(20) NOT NULL,
  `costo_unitario` decimal(10,2) NOT NULL,
  `precio_venta` decimal(10,2) NOT NULL,
  `cantidad_disponible` int(11) NOT NULL,
  `fecha_entrada` date NOT NULL,
  `id_proveedor` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre_p`, `descripcion_p`, `unidad_m`, `costo_unitario`, `precio_venta`, `cantidad_disponible`, `fecha_entrada`, `id_proveedor`, `created_at`, `updated_at`) VALUES
(1, 'lona', 'lona para bordado', 'metros', 10.00, 15.00, 1100, '2026-01-15', 1, '2026-02-12 10:23:52', '2026-02-19 09:44:22'),
(2, 'taza', 'taza de ceramica', 'pz', 10.00, 20.00, 50, '2026-02-12', 8, '2026-02-12 10:25:15', '2026-02-12 10:25:15'),
(4, 'playera', 'playera personalisada', 'pz', 50.00, 220.00, 20, '2026-02-12', 1, '2026-02-12 20:00:56', '2026-02-12 20:00:56'),
(5, 'sudadera', 'tallas s, g, xl', 'pz', 150.00, 350.00, 1900, '2026-02-17', 3, '2026-02-18 00:53:46', '2026-02-19 09:45:18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores`
--

CREATE TABLE `proveedores` (
  `id_proveedor` bigint(20) UNSIGNED NOT NULL,
  `nombre_prov` varchar(255) NOT NULL,
  `telefono_prov` varchar(12) NOT NULL,
  `correo_pro` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `proveedores`
--

INSERT INTO `proveedores` (`id_proveedor`, `nombre_prov`, `telefono_prov`, `correo_pro`, `created_at`, `updated_at`) VALUES
(1, 'coppel', '729650340', 'emilioiniestra8@gmail.com', '2026-02-10 08:22:53', '2026-02-10 08:22:53'),
(3, 'famsa', '7296503240', 'alanosisiris@gmail.com', '2026-02-11 00:39:16', '2026-02-11 00:49:38'),
(8, 'andreaa', '7296503240', 'anndy3@gmail.com', '2026-02-11 01:00:51', '2026-02-11 01:00:51');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `registro_produccion`
--

CREATE TABLE `registro_produccion` (
  `id_registro` bigint(20) UNSIGNED NOT NULL,
  `fecha_salida` date NOT NULL,
  `cantidad_utilizada` int(11) DEFAULT NULL,
  `costo_produccion` decimal(10,2) NOT NULL,
  `observaciones` text NOT NULL,
  `id_detalle` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `registro_produccion`
--

INSERT INTO `registro_produccion` (`id_registro`, `fecha_salida`, `cantidad_utilizada`, `costo_produccion`, `observaciones`, `id_detalle`, `created_at`, `updated_at`) VALUES
(8, '2026-02-18', 80, 80.00, 'ninguna', 2, '2026-02-18 10:49:40', '2026-02-18 10:49:40');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('2Jcbizyth6rTJd6d8x6jA8Ag1cA8glP29RCSJEKP', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 OPR/127.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzlGcEpjTVEyd1pFT1JnQWJ1QUxjTXd0a3prU1NUcUtoMjNVVm84NCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1771913954),
('A1ZBgsOALgS1ibhIeN2r1vpRArE0yM7FUPmQLFAT', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 OPR/127.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicnhsRmJnTjRwSVprV3Y3a002Vkl4ck90RW44RFlhN0JyeFl2b0VoOCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1772163290),
('Bd3M8YCIFIz08Xjii4ayBoK5gvSmhmtH5gLiol8w', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSkpyNGdVN2ZrZG4wa3lUSEtkdXNERUtUcHMxMHVZajhVOWhROUw2aCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1771913931),
('E693WRUVtzpQbgHIXH0X42WkAboIf4D5HxMf5hm3', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 OPR/127.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHpLTVBCdUxOb1kxVXZ4ZmxGaEw0akxYdmtCY3JFbk9LY3E5NmcxRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1772209587),
('QtyvlFEMpsVlscnU1N0zMW3L66GX5RvYWBKp3Gx9', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 OPR/127.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoibXlrTlNMNFhvVExPeUh0OHNOdWJSaFBxMmtiZXJtbUs2U2lxWEFQMCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyODoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2luaWNpbyI7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjI3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1772506320);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` bigint(20) UNSIGNED NOT NULL,
  `nombre_u` varchar(255) NOT NULL,
  `telefono_u` varchar(12) NOT NULL,
  `correo_u` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `codigo_postal` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'cliente',
  `remember_token` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre_u`, `telefono_u`, `correo_u`, `password`, `codigo_postal`, `created_at`, `updated_at`, `role`, `remember_token`) VALUES
(1, 'Andy', '7225551883', 'anndy3@gmail.com', NULL, '52740', '2026-02-12 08:16:50', '2026-02-12 09:24:46', 'cliente', NULL),
(4, 'Emilio Iniestra', '7296503240', 'omar3@gmail.com', NULL, '52740', '2026-02-12 09:25:08', '2026-02-24 09:10:59', 'cliente', NULL),
(7, 'Bober', '7290001112', 'corungino@hotmail.com', NULL, '52046', '2026-02-18 00:43:33', '2026-02-27 08:28:50', 'admin', NULL),
(10, 'Lil Bro', '7290001112', 'lilbro@gmail.com', '$2y$12$PMtnXvkjQNr1WHqnyhUBeOEpQ7XcWjjVEgPFjw6sneSxTfqZW.ay.', '52046', '2026-03-03 06:27:17', '2026-03-03 06:27:17', 'admin', NULL),
(11, 'Alan', '7290000000', 'quieroextra@gmail.com', '$2y$12$lq.154JkEGM/1c5yIOx4iO2SRMc/xxCdTLXDmlB0DaQwaAGbLbnfm', '52046', '2026-03-03 12:28:31', '2026-03-03 12:28:31', 'cliente', NULL),
(12, 'Hanz', '7294550013', 'hanz@gmail.com', '$2y$12$5GNNIAsn9wIBOuFVwt9nVekDsqVucfp1BzJKYDGP49kQ1oRTLalPi', '50200', '2026-03-06 00:09:21', '2026-03-06 00:09:21', 'cliente', NULL),
(13, 'Andrea', '7228854085', 'andy17@gmail.com', '$2y$12$Y6ZZAMJ/NGmJ69Sqhy7E0ed52/1I2gYZnqfC/.qTWAoK/UTmTrsou', '52105', '2026-03-06 00:26:13', '2026-03-06 00:26:13', 'cliente', NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `cotizaciones`
--
ALTER TABLE `cotizaciones`
  ADD PRIMARY KEY (`id_cotizacion`),
  ADD KEY `cotizaciones_id_usuario_foreign` (`id_usuario`);

--
-- Indices de la tabla `detalle_cotizacion`
--
ALTER TABLE `detalle_cotizacion`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `detalle_cotizacion_id_cotizacion_foreign` (`id_cotizacion`),
  ADD KEY `detalle_cotizacion_id_producto_foreign` (`id_producto`);

--
-- Indices de la tabla `entradas`
--
ALTER TABLE `entradas`
  ADD PRIMARY KEY (`id_entrada`),
  ADD KEY `entradas_id_producto_foreign` (`id_producto`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `productos_id_proveedor_foreign` (`id_proveedor`);

--
-- Indices de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id_proveedor`),
  ADD UNIQUE KEY `proveedores_correo_pro_unique` (`correo_pro`);

--
-- Indices de la tabla `registro_produccion`
--
ALTER TABLE `registro_produccion`
  ADD PRIMARY KEY (`id_registro`),
  ADD KEY `registro_produccion_id_detalle_foreign` (`id_detalle`);

--
-- Indices de la tabla `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `usuarios_correo_u_unique` (`correo_u`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cotizaciones`
--
ALTER TABLE `cotizaciones`
  MODIFY `id_cotizacion` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `detalle_cotizacion`
--
ALTER TABLE `detalle_cotizacion`
  MODIFY `id_detalle` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `entradas`
--
ALTER TABLE `entradas`
  MODIFY `id_entrada` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  MODIFY `id_proveedor` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `registro_produccion`
--
ALTER TABLE `registro_produccion`
  MODIFY `id_registro` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cotizaciones`
--
ALTER TABLE `cotizaciones`
  ADD CONSTRAINT `cotizaciones_id_usuario_foreign` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `detalle_cotizacion`
--
ALTER TABLE `detalle_cotizacion`
  ADD CONSTRAINT `detalle_cotizacion_id_cotizacion_foreign` FOREIGN KEY (`id_cotizacion`) REFERENCES `cotizaciones` (`id_cotizacion`) ON DELETE CASCADE,
  ADD CONSTRAINT `detalle_cotizacion_id_producto_foreign` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE CASCADE;

--
-- Filtros para la tabla `entradas`
--
ALTER TABLE `entradas`
  ADD CONSTRAINT `entradas_id_producto_foreign` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE CASCADE;

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `productos_id_proveedor_foreign` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedores` (`id_proveedor`) ON DELETE CASCADE;

--
-- Filtros para la tabla `registro_produccion`
--
ALTER TABLE `registro_produccion`
  ADD CONSTRAINT `registro_produccion_id_detalle_foreign` FOREIGN KEY (`id_detalle`) REFERENCES `detalle_cotizacion` (`id_detalle`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
