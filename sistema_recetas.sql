-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 04-11-2025 a las 21:37:40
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
-- Base de datos: `sistema_recetas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recetas`
--

CREATE TABLE `recetas` (
  `id` int(11) NOT NULL,
  `codigoRegistro` varchar(50) NOT NULL,
  `mealId` varchar(20) NOT NULL,
  `nombreReceta` varchar(200) NOT NULL,
  `categoria` varchar(100) NOT NULL,
  `area` varchar(100) NOT NULL,
  `instrucciones` text NOT NULL,
  `ingredientes` json DEFAULT NULL,
  `medidas` json DEFAULT NULL,
  `imagenUrl` varchar(500) DEFAULT NULL,
  `videoUrl` varchar(500) DEFAULT NULL,
  `nombreCocinero` varchar(200) NOT NULL,
  `emailCocinero` varchar(200) NOT NULL,
  `dificultad` enum('Fácil','Media','Difícil') NOT NULL,
  `tiempoPreparacion` int(11) NOT NULL,
  `porciones` int(11) NOT NULL,
  `calificacion` int(11) DEFAULT NULL CHECK (`calificacion` >= 1 and `calificacion` <= 10),
  `notas` text DEFAULT NULL,
  `preparado` enum('Sí','No') NOT NULL DEFAULT 'No',
  `fechaPreparacion` date DEFAULT NULL,
  `fechaRegistro` timestamp NOT NULL DEFAULT current_timestamp(),
  `fechaActualizacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `recetas`
--

INSERT INTO `recetas` (`id`, `codigoRegistro`, `mealId`, `nombreReceta`, `categoria`, `area`, `instrucciones`, `ingredientes`, `medidas`, `imagenUrl`, `videoUrl`, `nombreCocinero`, `emailCocinero`, `dificultad`, `tiempoPreparacion`, `porciones`, `calificacion`, `notas`, `preparado`, `fechaPreparacion`, `fechaRegistro`, `fechaActualizacion`) VALUES
(1, 'REC-2025-001', '52772', 'Spaghetti Carbonara', 'Pasta', 'Italian', 'Cocinar la pasta al dente. Batir huevos con queso parmesano. Saltear panceta hasta que esté crujiente. Mezclar todo fuera del fuego para que el huevo no se cuaje completamente.', '[\"Spaghetti\", \"Huevos\", \"Queso Parmesano\", \"Panceta\", \"Pimienta Negra\", \"Sal\"]', '[\"400g\", \"3 unidades\", \"100g\", \"150g\", \"al gusto\", \"al gusto\"]', 'https://www.themealdb.com/images/media/meals/llcbn01574260722.jpg', 'https://www.youtube.com/watch?v=3A4VY6e9W-0', 'María González', 'maria.gonzalez@email.com', 'Media', 30, 4, 9, 'Servir inmediatamente para mejor textura. No usar crema de leche.', 'Sí', '2025-11-01', '2025-11-01 22:16:56', '2025-11-01 22:16:56'),
(2, 'REC-2025-002', '53013', 'Beef Tacos', 'Beef', 'Mexican', 'Cocinar la carne molida con cebolla y especias. Calentar tortillas de maíz. Picar los vegetales. Armar tacos con carne, lechuga, tomate, queso y crema.', '[\"Carne Molida\", \"Tortillas de Maíz\", \"Lechuga\", \"Tomate\", \"Queso Cheddar\", \"Crema Agria\", \"Cebolla\", \"Comino\"]', '[\"500g\", \"8 unidades\", \"1 taza\", \"2 unidades\", \"200g\", \"100ml\", \"1 unidad\", \"1 cucharadita\"]', 'https://www.themealdb.com/images/media/meals/1525873040.jpg', 'https://www.youtube.com/watch?v=QZZ6SEst_vg', 'Carlos Rodríguez', 'carlos.rodriguez@email.com', 'Fácil', 25, 4, 8, 'Agregar cilantro fresco y limón al servir. Perfecto para cenas rápidas.', 'No', NULL, '2025-11-02 10:30:00', '2025-11-02 10:30:00'),
(3, 'REC-2025-003', '52929', 'Chocolate Souffle', 'Dessert', 'French', 'Derretir chocolate y mantequilla. Separar yemas de claras. Batir claras a punto de nieve con azúcar. Incorporar cuidadosamente. Hornear a 180°C por 15 minutos.', '[\"Chocolate Negro\", \"Mantequilla\", \"Huevos\", \"Azúcar\", \"Harina\", \"Esencia de Vainilla\"]', '[\"200g\", \"50g\", \"4 unidades\", \"100g\", \"30g\", \"1 cucharadita\"]', 'https://www.themealdb.com/images/media/meals/twspvx1511784937.jpg', 'https://www.youtube.com/watch?v=FqkFG0eU6-8', 'Ana Martínez', 'ana.martinez@email.com', 'Difícil', 45, 6, 10, 'No abrir el horno durante la cocción. Servir inmediatamente.', 'Sí', '2025-11-02', '2025-11-01 22:25:30', '2025-11-01 22:25:49'),
(4, 'REC-2025-004', '52795', 'Chicken Curry', 'Chicken', 'Indian', 'Sofreír cebolla, ajo y jengibre. Agregar especias y tomate. Incorporar pollo y cocinar. Añadir leche de coco y cocinar a fuego lento. Servir con arroz basmati.', '[\"Pollo\", \"Cebolla\", \"Leche de Coco\", \"Curry\", \"Jengibre\", \"Ajo\", \"Tomate\", \"Garam Masala\"]', '[\"600g\", \"2 unidades\", \"400ml\", \"2 cucharadas\", \"1 cucharadita\", \"3 dientes\", \"2 unidades\", \"1 cucharadita\"]', 'https://www.themealdb.com/images/media/meals/wyxwsp1486979827.jpg', 'https://www.youtube.com/watch?v=Q93rQ7xWmoc', 'Laura Chen', 'laura.chen@email.com', 'Media', 40, 4, 7, 'Dejar reposar 10 minutos para que los sabores se integren mejor.', 'No', NULL, '2025-11-04 18:02:06', '2025-11-04 18:02:06'),
(5, 'REC-2025-005', '53026', 'Pizza Margherita', 'Vegetarian', 'Italian', 'Preparar masa y dejar leudar. Estirar la masa. Agregar salsa de tomate, mozzarella y albahaca. Hornear a 250°C por 10-12 minutos.', '[\"Harina\", \"Tomate\", \"Mozzarella\", \"Albahaca\", \"Aceite de Oliva\", \"Levadura\", \"Sal\"]', '[\"500g\", \"4 unidades\", \"250g\", \"20 hojas\", \"3 cucharadas\", \"10g\", \"al gusto\"]', 'https://www.themealdb.com/images/media/meals/wvqpxx1468256321.jpg', 'https://www.youtube.com/watch?v=9U585izXo6k', 'Giovanni Russo', 'giovanni.russo@email.com', 'Media', 90, 4, 9, 'Usar horno muy caliente. La mozzarella debe ser fresca.', 'Sí', '2025-11-03', '2025-11-03 14:20:00', '2025-11-03 14:20:00'),
(6, 'REC-2025-006', '52819', 'Caesar Salad', 'Salad', 'American', 'Preparar aderezo con anchoas, ajo, mostaza y aceite. Tostar pan para croutons. Mezclar lechuga con aderezo. Añadir croutons y queso parmesano.', '[\"Lechuga Romana\", \"Parmesano\", \"Pan\", \"Anchoas\", \"Ajo\", \"Mostaza\", \"Aceite de Oliva\", \"Limón\"]', '[\"2 cabezas\", \"100g\", \"200g\", \"4 filetes\", \"2 dientes\", \"1 cucharada\", \"100ml\", \"1 unidad\"]', 'https://www.themealdb.com/images/media/meals/7sktus1596612253.jpg', 'https://www.youtube.com/watch?v=Uo0R7l1yls0', 'Sophie Williams', 'sophie.williams@email.com', 'Fácil', 20, 2, 8, 'Agregar pollo a la parrilla para hacerlo más sustancioso.', 'Sí', '2025-11-04', '2025-11-04 09:15:00', '2025-11-04 09:15:00'),
(7, 'REC-2025-007', '52948', 'Fish and Chips', 'Seafood', 'British', 'Cortar papas en bastones y freír. Preparar batter con harina y cerveza. Rebozar filetes de pescado y freír hasta dorar. Servir con limón y salsa tártara.', '[\"Pescado Blanco\", \"Papas\", \"Harina\", \"Cerveza\", \"Huevo\", \"Aceite\", \"Sal\", \"Pimienta\"]', '[\"600g\", \"1kg\", \"200g\", \"200ml\", \"1 unidad\", \"1 litro\", \"al gusto\", \"al gusto\"]', 'https://www.themealdb.com/images/media/meals/uwxusv1487344500.jpg', 'https://www.youtube.com/watch?v=u89Q1y7IChY', 'James Wilson', 'james.wilson@email.com', 'Media', 50, 4, 7, 'Usar aceite a temperatura correcta para que no absorba mucho aceite.', 'No', NULL, '2025-11-04 12:45:00', '2025-11-04 12:45:00'),
(8, 'REC-2025-008', '52785', 'Vegetable Stir Fry', 'Vegetarian', 'Chinese', 'Cortar vegetales en tiras. Saltear ajo y jengibre. Agregar vegetales por orden de cocción. Incorporar salsa de soja y servir inmediatamente.', '[\"Brócoli\", \"Zanahoria\", \"Pimiento\", \"Cebolla\", \"Ajo\", \"Jengibre\", \"Salsa de Soja\", \"Aceite de Sésamo\"]', '[\"200g\", \"2 unidades\", \"1 unidad\", \"1 unidad\", \"3 dientes\", \"1 cucharadita\", \"3 cucharadas\", \"1 cucharada\"]', 'https://www.themealdb.com/images/media/meals/1525872624.jpg', 'https://www.youtube.com/watch?v=YIQ1ueYgvzU', 'Wei Zhang', 'wei.zhang@email.com', 'Fácil', 15, 2, 8, 'Cocinar a fuego alto y rápido para mantener los vegetales crujientes.', 'Sí', '2025-11-05', '2025-11-05 08:30:00', '2025-11-05 08:30:00'),
(9, 'REC-2025-009', '52854', 'Beef Burger', 'Beef', 'American', 'Mezclar carne con condimentos. Formar hamburguesas. Asar a la parrilla. Tostar pan. Armar con lechuga, tomate, cebolla y salsas.', '[\"Carne Molida\", \"Pan de Hamburguesa\", \"Queso\", \"Lechuga\", \"Tomate\", \"Cebolla\", \"Mostaza\", \"Ketchup\"]', '[\"600g\", \"4 unidades\", \"4 rebanadas\", \"4 hojas\", \"1 unidad\", \"1 unidad\", \"al gusto\", \"al gusto\"]', 'https://www.themealdb.com/images/media/meals/urzj1d1587670726.jpg', 'https://www.youtube.com/watch?v=Lpy1S9gIY2A', 'Mike Johnson', 'mike.johnson@email.com', 'Fácil', 30, 4, 9, 'No apretar demasiado la carne al formar las hamburguesas.', 'Sí', '2025-11-05', '2025-11-05 18:20:00', '2025-11-05 18:20:00'),
(10, 'REC-2025-010', '52934', 'Greek Salad', 'Salad', 'Greek', 'Cortar vegetales en cubos. Mezclar con aceitunas y queso feta. Preparar aderezo con aceite, limón y orégano. Refrigerar antes de servir.', '[\"Tomate\", \"Pepino\", \"Cebolla Roja\", \"Aceitunas\", \"Queso Feta\", \"Pimiento\", \"Aceite de Oliva\", \"Orégano\"]', '[\"4 unidades\", \"1 unidad\", \"1 unidad\", \"100g\", \"200g\", \"1 unidad\", \"4 cucharadas\", \"1 cucharada\"]', 'https://www.themealdb.com/images/media/meals/wretqw1511790172.jpg', 'https://www.youtube.com/watch?v=7KvRfVxOa8M', 'Elena Papadopoulos', 'elena.papadopoulos@email.com', 'Fácil', 15, 4, 10, 'Usar ingredientes frescos y de calidad. Ideal para verano.', 'No', NULL, '2025-11-06 11:10:00', '2025-11-06 11:10:00'),
(11, 'REC-2025-011', '52844', 'Chicken Soup', 'Chicken', 'International', 'Cocinar pollo con verduras. Colar y desmenuzar pollo. Agregar fideos y cocinar. Sazonar con perejil y servir caliente.', '[\"Pollo\", \"Zanahoria\", \"Apio\", \"Cebolla\", \"Fideos\", \"Perejil\", \"Sal\", \"Pimienta\"]', '[\"1 unidad\", \"3 unidades\", \"2 tallos\", \"1 unidad\", \"200g\", \"1 manojo\", \"al gusto\", \"al gusto\"]', 'https://www.themealdb.com/images/media/meals/1529446133.jpg', 'https://www.youtube.com/watch?v=WmC8k5yYHmA', 'Sarah Miller', 'sarah.miller@email.com', 'Fácil', 60, 6, 8, 'Perfecta para días fríos. Se puede congelar por hasta 3 meses.', 'Sí', '2025-11-06', '2025-11-06 16:45:00', '2025-11-06 16:45:00'),
(12, 'REC-2025-012', '52971', 'Apple Pie', 'Dessert', 'American', 'Preparar masa. Rellenar con manzanas, azúcar y canela. Cubrir con masa superior. Hornear a 190°C por 45 minutos.', '[\"Manzanas\", \"Harina\", \"Mantequilla\", \"Azúcar\", \"Canela\", \"Limón\", \"Huevo\"]', '[\"8 unidades\", \"400g\", \"200g\", \"150g\", \"2 cucharaditas\", \"1 unidad\", \"1 unidad\"]', 'https://www.themealdb.com/images/media/meals/wyrqqq1468233628.jpg', 'https://www.youtube.com/watch?v=QNKqRSaE8c4', 'Emma Davis', 'emma.davis@email.com', 'Media', 75, 8, 9, 'Dejar enfriar completamente antes de cortar. Servir con helado de vainilla.', 'Sí', '2025-11-07', '2025-11-07 13:30:00', '2025-11-07 13:30:00');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `recetas`
--
ALTER TABLE `recetas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigoRegistro` (`codigoRegistro`),
  ADD UNIQUE KEY `mealId` (`mealId`),
  ADD KEY `idx_codigo_registro` (`codigoRegistro`),
  ADD KEY `idx_categoria` (`categoria`),
  ADD KEY `idx_area` (`area`),
  ADD KEY `idx_dificultad` (`dificultad`),
  ADD KEY `idx_preparado` (`preparado`),
  ADD KEY `idx_fecha_registro` (`fechaRegistro`),
  ADD KEY `idx_nombre_receta` (`nombreReceta`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `recetas`
--
ALTER TABLE `recetas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;