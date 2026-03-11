-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 07-02-2024 a las 01:19:53
-- Versión del servidor: 10.4.27-MariaDB
-- Versión de PHP: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `liga de tangamandapio`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `entrenador`
--

CREATE TABLE `entrenador` (
  `ID_entrenador` int(11) NOT NULL,
  `Nombre_entrenador` varchar(100) DEFAULT NULL,
  `Nacionalidad` varchar(50) DEFAULT NULL,
  `ID_equipo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `entrenador`
--

INSERT INTO `entrenador` (`ID_entrenador`, `Nombre_entrenador`, `Nacionalidad`, `ID_equipo`) VALUES
(1, 'Zinedine Zidane', 'Francés', 1),
(2, 'Ronald Koeman', 'Holandés', 2),
(3, 'Ole Gunnar Solskjær', 'Noruego', 3),
(4, 'Hans-Dieter Flick', 'Alemán', 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipo`
--

CREATE TABLE `equipo` (
  `ID_equipo` int(11) NOT NULL,
  `Nombre_equipo` varchar(100) DEFAULT NULL,
  `Ciudad` varchar(100) DEFAULT NULL,
  `Nombre_estadio` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `equipo`
--

INSERT INTO `equipo` (`ID_equipo`, `Nombre_equipo`, `Ciudad`, `Nombre_estadio`) VALUES
(1, 'Real Madrid', 'Madrid', 'Santiago Bernabéu'),
(2, 'Barcelona', 'Barcelona', 'Camp Nou'),
(3, 'Manchester United', 'Manchester', 'Old Trafford'),
(4, 'Bayern Munich', 'Múnich', 'Allianz Arena');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jugador`
--

CREATE TABLE `jugador` (
  `ID_jugador` int(11) NOT NULL,
  `Nombre_jugador` varchar(100) DEFAULT NULL,
  `Posicion` varchar(50) DEFAULT NULL,
  `Nacionalidad` varchar(50) DEFAULT NULL,
  `ID_equipo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `jugador`
--

INSERT INTO `jugador` (`ID_jugador`, `Nombre_jugador`, `Posicion`, `Nacionalidad`, `ID_equipo`) VALUES
(1, 'Lionel Messi', 'Delantero', 'Argentino', 2),
(2, 'Cristiano Ronaldo', 'Delantero', 'Portugués', 1),
(3, 'Neymar Jr.', 'Delantero', 'Brasileño', 2),
(4, 'Robert Lewandowski', 'Delantero', 'Polaco', 4),
(5, 'Kevin De Bruyne', 'Centrocampista', 'Belga', 3),
(6, 'Virgil van Dijk', 'Defensa', 'Holandés', 2),
(7, 'Kylian Mbappé', 'Delantero', 'Francés', 3),
(8, 'Sergio Ramos', 'Defensa', 'Español', 1),
(9, 'Mohamed Salah', 'Delantero', 'Egipcio', 2),
(10, 'Paul Pogba', 'Centrocampista', 'Francés', 3),
(11, 'Harry Kane', 'Delantero', 'Inglés', 4),
(12, 'Luis Suárez', 'Delantero', 'Uruguayo', 1),
(13, 'Manuel Neuer', 'Portero', 'Alemán', 4),
(14, 'Luka Modric', 'Centrocampista', 'Croata', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `partidos`
--

CREATE TABLE `partidos` (
  `ID_partido` int(11) NOT NULL,
  `Fecha` date DEFAULT NULL,
  `Hora` time DEFAULT NULL,
  `Estadio` varchar(100) DEFAULT NULL,
  `Resultado` varchar(50) DEFAULT NULL,
  `ID_equipo_local` int(11) DEFAULT NULL,
  `ID_equipo_visitante` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `partidos`
--

INSERT INTO `partidos` (`ID_partido`, `Fecha`, `Hora`, `Estadio`, `Resultado`, `ID_equipo_local`, `ID_equipo_visitante`) VALUES
(1, '2024-01-21', '20:00:00', 'Santiago Bernabéu', '2-1', 1, 2),
(2, '2024-01-22', '19:30:00', 'Camp Nou', '3-0', 2, 3),
(3, '2024-01-20', '18:45:00', 'Old Trafford', '1-1', 3, 4),
(4, '2024-01-19', '17:00:00', 'Allianz Arena', '0-2', 4, 1),
(5, '2024-01-23', '20:15:00', 'Signal Iduna Park', '2-2', 3, 1),
(6, '2024-01-24', '19:00:00', 'Anfield', '3-1', 4, 2),
(7, '2024-01-25', '18:30:00', 'San Siro', '1-0', 1, 3),
(8, '2024-01-26', '17:45:00', 'Parc des Princes', '4-2', 2, 4);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `entrenador`
--
ALTER TABLE `entrenador`
  ADD PRIMARY KEY (`ID_entrenador`),
  ADD KEY `ID_equipo` (`ID_equipo`);

--
-- Indices de la tabla `equipo`
--
ALTER TABLE `equipo`
  ADD PRIMARY KEY (`ID_equipo`);

--
-- Indices de la tabla `jugador`
--
ALTER TABLE `jugador`
  ADD PRIMARY KEY (`ID_jugador`),
  ADD KEY `ID_equipo` (`ID_equipo`);

--
-- Indices de la tabla `partidos`
--
ALTER TABLE `partidos`
  ADD PRIMARY KEY (`ID_partido`),
  ADD KEY `ID_equipo_local` (`ID_equipo_local`),
  ADD KEY `ID_equipo_visitante` (`ID_equipo_visitante`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `entrenador`
--
ALTER TABLE `entrenador`
  ADD CONSTRAINT `entrenador_ibfk_1` FOREIGN KEY (`ID_equipo`) REFERENCES `equipo` (`ID_equipo`);

--
-- Filtros para la tabla `jugador`
--
ALTER TABLE `jugador`
  ADD CONSTRAINT `jugador_ibfk_1` FOREIGN KEY (`ID_equipo`) REFERENCES `equipo` (`ID_equipo`);

--
-- Filtros para la tabla `partidos`
--
ALTER TABLE `partidos`
  ADD CONSTRAINT `partidos_ibfk_1` FOREIGN KEY (`ID_equipo_local`) REFERENCES `equipo` (`ID_equipo`),
  ADD CONSTRAINT `partidos_ibfk_2` FOREIGN KEY (`ID_equipo_visitante`) REFERENCES `equipo` (`ID_equipo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
