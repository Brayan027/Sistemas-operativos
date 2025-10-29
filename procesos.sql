-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 29-10-2025 a las 17:13:32
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.3.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `gestorproceso`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `procesos`
--

CREATE TABLE `procesos` (
  `id` int(11) NOT NULL,
  `pid` int(11) DEFAULT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `usuario` varchar(100) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `prioridad` varchar(50) DEFAULT NULL,
  `memoria_mb` varchar(10) DEFAULT NULL,
  `cpu_porcentaje` varchar(10) DEFAULT NULL,
  `catalogo` varchar(100) DEFAULT NULL,
  `codigo` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `procesos`
--

INSERT INTO `procesos` (`id`, `pid`, `nombre`, `usuario`, `descripcion`, `prioridad`, `memoria_mb`, `cpu_porcentaje`, `catalogo`, `codigo`) VALUES
(45, 6040, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '379,9', '1281,9', 'op', '7'),
(46, 19412, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '113,0', '935,0', 'op', '7'),
(47, 10108, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '910,0', '885,1', 'op', '7'),
(48, 2160, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '498,3', '670,8', 'op', '7'),
(49, 22424, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '312,6', '417,5', 'op', '7'),
(50, 10360, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '236,7', '373,4', 'op', '7'),
(51, 14500, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '375,4', '351,1', 'op', '7'),
(52, 7864, 'explorer.exe', 'acer', 'explorer.exe', 'Expulsivo', '307,7', '330,9', 'op', '7'),
(53, 7812, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '187,8', '274,8', 'op', '7'),
(54, 9180, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '1012,0', '210,0', 'Memoria pa', '34'),
(55, 10108, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '951,5', '957,6', 'Memoria pa', '34'),
(56, 3480, 'Memory', 'Memory', 'Compression', 'Expulsivo', '894,3', '0,0', 'Memoria pa', '34'),
(57, 2160, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '482,4', '726,5', 'Memoria pa', '34'),
(58, 6040, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '404,7', '1328,8', 'Memoria pa', '34'),
(59, 14500, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '395,6', '365,6', 'Memoria pa', '34'),
(60, 22424, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '312,4', '418,6', 'Memoria pa', '34'),
(61, 7864, 'explorer.exe', 'acer', 'explorer.exe', 'Expulsivo', '309,3', '346,3', 'Memoria pa', '34'),
(62, 10360, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '285,7', '388,9', 'Memoria pa', '34'),
(63, 12164, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '275,9', '242,4', 'Memoria pa', '34'),
(64, 5300, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '268,3', '96,2', 'Memoria pa', '34'),
(65, 10528, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '259,7', '100,0', 'Memoria pa', '34'),
(66, 7456, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '204,9', '174,4', 'Memoria pa', '34'),
(67, 2956, 'java.exe', 'acer', 'java.exe', 'Expulsivo', '198,3', '12,5', 'Memoria pa', '34'),
(68, 2980, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '190,4', '80,9', 'Memoria pa', '34'),
(69, 17020, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '177,3', '48,0', 'Memoria pa', '34'),
(70, 16008, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '172,9', '210,1', 'Memoria pa', '34'),
(71, 12556, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '172,0', '242,5', 'Memoria pa', '34'),
(72, 12916, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '139,8', '6,8', 'Memoria pa', '34'),
(73, 7812, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '137,4', '297,5', 'Memoria pa', '34'),
(74, 21688, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '135,4', '19,0', 'Memoria pa', '34'),
(75, 15964, 'PhoneExperienceHost.exe', 'acer', 'PhoneExperienceHost.exe', 'Expulsivo', '133,6', '6,2', 'Memoria pa', '34'),
(76, 21092, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '130,8', '25,4', 'Memoria pa', '34'),
(77, 1248, 'ShellExperienceHost.exe', 'acer', 'ShellExperienceHost.exe', 'Expulsivo', '122,1', '104,4', 'Memoria pa', '34'),
(78, 19988, 'java.exe', 'acer', 'java.exe', 'Expulsivo', '118,3', '5,0', 'Memoria pa', '34'),
(79, 21080, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '114,6', '49,0', 'Memoria pa', '34'),
(80, 9180, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '1012,0', '210,0', 'Memoria_pa', '34'),
(81, 10108, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '951,5', '957,6', 'Memoria_pa', '34'),
(82, 3480, 'Memory', 'Memory', 'Compression', 'Expulsivo', '894,3', '0,0', 'Memoria_pa', '34'),
(83, 2160, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '482,4', '726,5', 'Memoria_pa', '34'),
(84, 6040, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '404,7', '1328,8', 'Memoria_pa', '34'),
(85, 14500, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '395,6', '365,6', 'Memoria_pa', '34'),
(86, 22424, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '312,4', '418,6', 'Memoria_pa', '34'),
(87, 7864, 'explorer.exe', 'acer', 'explorer.exe', 'Expulsivo', '309,3', '346,3', 'Memoria_pa', '34'),
(88, 10360, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '285,7', '388,9', 'Memoria_pa', '34'),
(89, 12164, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '275,9', '242,4', 'Memoria_pa', '34'),
(90, 5300, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '268,3', '96,2', 'Memoria_pa', '34'),
(91, 10528, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '259,7', '100,0', 'Memoria_pa', '34'),
(92, 7456, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '204,9', '174,4', 'Memoria_pa', '34'),
(93, 2956, 'java.exe', 'acer', 'java.exe', 'Expulsivo', '198,3', '12,5', 'Memoria_pa', '34'),
(94, 2980, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '190,4', '80,9', 'Memoria_pa', '34'),
(95, 17020, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '177,3', '48,0', 'Memoria_pa', '34'),
(96, 16008, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '172,9', '210,1', 'Memoria_pa', '34'),
(97, 12556, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '172,0', '242,5', 'Memoria_pa', '34'),
(98, 12916, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '139,8', '6,8', 'Memoria_pa', '34'),
(99, 7812, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '137,4', '297,5', 'Memoria_pa', '34'),
(100, 21688, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '135,4', '19,0', 'Memoria_pa', '34'),
(101, 15964, 'PhoneExperienceHost.exe', 'acer', 'PhoneExperienceHost.exe', 'Expulsivo', '133,6', '6,2', 'Memoria_pa', '34'),
(102, 21092, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '130,8', '25,4', 'Memoria_pa', '34'),
(103, 1248, 'ShellExperienceHost.exe', 'acer', 'ShellExperienceHost.exe', 'Expulsivo', '122,1', '104,4', 'Memoria_pa', '34'),
(104, 19988, 'java.exe', 'acer', 'java.exe', 'Expulsivo', '118,3', '5,0', 'Memoria_pa', '34'),
(105, 21080, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '114,6', '49,0', 'Memoria_pa', '34'),
(106, 9180, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '1011,7', '216,1', 'fgf', 'fg'),
(107, 10108, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '991,4', '1010,8', 'fgf', 'fg'),
(108, 3480, 'Memory', 'Memory', 'Compression', 'Expulsivo', '909,3', '0,0', 'fgf', 'fg'),
(109, 2160, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '484,1', '737,3', 'fgf', 'fg'),
(110, 6040, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '393,1', '1341,0', 'fgf', 'fg'),
(111, 14500, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '384,1', '367,5', 'fgf', 'fg'),
(112, 22424, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '312,5', '419,1', 'fgf', 'fg'),
(113, 7864, 'explorer.exe', 'acer', 'explorer.exe', 'Expulsivo', '308,9', '349,8', 'fgf', 'fg'),
(114, 10360, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '285,2', '388,9', 'fgf', 'fg'),
(115, 12164, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '276,0', '242,5', 'fgf', 'fg'),
(116, 10108, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '973,3', '1158,8', '3', '3'),
(117, 23456, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '605,5', '34,5', '3', '3'),
(118, 9180, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '476,4', '299,1', '3', '3'),
(119, 10528, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '471,6', '195,0', '3', '3'),
(120, 10360, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '445,1', '709,2', '3', '3'),
(121, 2160, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '437,2', '771,2', '3', '3'),
(122, 2532, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '428,8', '98,5', '3', '3'),
(123, 6040, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '390,5', '1571,2', '3', '3'),
(124, 14500, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '360,0', '394,4', '3', '3'),
(125, 7864, 'explorer.exe', 'acer', 'explorer.exe', 'Expulsivo', '323,3', '447,6', '3', '3'),
(126, 22424, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '288,7', '432,9', '3', '3'),
(127, 12164, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '282,2', '250,8', '3', '3'),
(128, 5300, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '238,4', '106,6', '3', '3'),
(129, 2980, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '217,8', '130,6', '3', '3'),
(130, 13984, 'java.exe', 'acer', 'java.exe', 'Expulsivo', '204,4', '12,9', '3', '3'),
(131, 13640, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '191,8', '40,7', '3', '3'),
(132, 17972, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '189,9', '4,1', '3', '3'),
(133, 16008, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '177,1', '238,7', '3', '3'),
(134, 7456, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '173,8', '210,5', '3', '3'),
(135, 12556, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '173,3', '244,5', '3', '3'),
(136, 17020, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '172,1', '55,9', '3', '3'),
(137, 14356, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '156,5', '3,8', '3', '3'),
(138, 21688, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '154,5', '36,4', '3', '3'),
(139, 9532, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '143,4', '24,0', '3', '3'),
(140, 13688, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '142,9', '2,1', '3', '3'),
(141, 23980, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '133,0', '1,6', '3', '3'),
(142, 15964, 'PhoneExperienceHost.exe', 'acer', 'PhoneExperienceHost.exe', 'Expulsivo', '132,1', '6,9', '3', '3'),
(143, 22860, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '129,9', '0,6', '3', '3'),
(144, 7812, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '128,2', '299,2', '3', '3'),
(145, 3496, 'StartMenuExperienceHost.exe', 'acer', 'StartMenuExperienceHost.exe', 'Expulsivo', '126,9', '9,9', '3', '3'),
(146, 3480, 'Memory', 'Memory', 'Compression', 'Expulsivo', '122,3', '0,0', '3', '3'),
(147, 20008, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '119,7', '39,8', '3', '3'),
(148, 21080, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '119,3', '55,2', '3', '3'),
(149, 23436, 'java.exe', 'acer', 'java.exe', 'Expulsivo', '117,7', '5,6', '3', '3'),
(150, 6752, 'SearchHost.exe', 'acer', 'SearchHost.exe', 'Expulsivo', '112,6', '20,1', '3', '3'),
(151, 2728, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '112,2', '4,2', '3', '3'),
(152, 23040, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '109,1', '2,0', '3', '3'),
(153, 21004, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '107,9', '8,0', '3', '3'),
(154, 13484, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '103,6', '35,7', '3', '3'),
(155, 17872, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '102,6', '5,8', '3', '3'),
(156, 23768, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '99,6', '1,4', '3', '3'),
(157, 16016, 'WindowsTerminal.exe', 'acer', 'WindowsTerminal.exe', 'Expulsivo', '99,1', '12,1', '3', '3'),
(158, 22504, 'java.exe', 'acer', 'java.exe', 'Expulsivo', '98,2', '11,9', '3', '3'),
(159, 19412, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '91,8', '1052,0', '3', '3'),
(160, 8928, 'msedgewebview2.exe', 'acer', 'msedgewebview2.exe', 'Expulsivo', '91,3', '2,8', '3', '3'),
(161, 3584, 'msedgewebview2.exe', 'acer', 'msedgewebview2.exe', 'Expulsivo', '89,1', '14,0', '3', '3'),
(162, 17256, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '88,9', '1,3', '3', '3'),
(163, 7996, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '88,6', '45,5', '3', '3'),
(164, 12916, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '88,3', '7,1', '3', '3'),
(165, 1248, 'ShellExperienceHost.exe', 'acer', 'ShellExperienceHost.exe', 'Expulsivo', '85,9', '105,5', '3', '3'),
(166, 14816, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '85,8', '18,1', '3', '3'),
(167, 24184, 'powershell.exe', 'acer', 'powershell.exe', 'Expulsivo', '85,6', '1,3', '3', '3'),
(168, 12640, 'LockApp.exe', 'acer', 'LockApp.exe', 'Expulsivo', '83,4', '0,7', '3', '3'),
(169, 21092, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '82,8', '27,0', '3', '3'),
(170, 12360, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '82,0', '4,8', '3', '3'),
(171, 9752, 'msedgewebview2.exe', 'acer', 'msedgewebview2.exe', 'Expulsivo', '76,6', '4,0', '3', '3'),
(172, 20716, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '73,3', '0,8', '3', '3'),
(173, 1420, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '72,5', '14,1', '3', '3'),
(174, 23044, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '67,8', '0,6', '3', '3'),
(175, 22752, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '67,7', '0,9', '3', '3'),
(176, 21560, 'powershell.exe', 'acer', 'powershell.exe', 'Expulsivo', '65,9', '5,0', '3', '3'),
(177, 10400, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '63,1', '1,1', '3', '3'),
(178, 9820, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '63,1', '1,2', '3', '3'),
(179, 11676, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '58,7', '2,9', '3', '3'),
(180, 19984, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '57,4', '2,0', '3', '3'),
(181, 18628, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '56,3', '185,4', '3', '3'),
(182, 188, 'Secure', 'Secure', 'System', 'Expulsivo', '53,6', '0,0', '3', '3'),
(183, 17476, 'Widgets.exe', 'acer', 'Widgets.exe', 'Expulsivo', '53,4', '11,5', '3', '3'),
(184, 7408, 'RuntimeBroker.exe', 'acer', 'RuntimeBroker.exe', 'No expulsivo', '52,1', '6,2', '3', '3'),
(185, 23388, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '48,3', '1,6', '3', '3'),
(186, 19740, 'msedgewebview2.exe', 'acer', 'msedgewebview2.exe', 'Expulsivo', '48,2', '1,4', '3', '3'),
(187, 12992, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '46,4', '3,4', '3', '3'),
(188, 11396, 'svchost.exe', 'acer', 'svchost.exe', 'No expulsivo', '46,1', '28,4', '3', '3'),
(189, 5644, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '44,1', '1,3', '3', '3'),
(190, 10280, 'RuntimeBroker.exe', 'acer', 'RuntimeBroker.exe', 'No expulsivo', '43,5', '2,2', '3', '3'),
(191, 7464, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '40,8', '3,1', '3', '3'),
(192, 8196, 'mysqld.exe', 'acer', 'mysqld.exe', 'Expulsivo', '39,9', '1,1', '3', '3'),
(193, 3380, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '39,9', '29,8', '3', '3'),
(194, 17788, 'svchost.exe', 'acer', 'svchost.exe', 'No expulsivo', '38,1', '9,7', '3', '3'),
(195, 8240, 'DataExchangeHost.exe', 'acer', 'DataExchangeHost.exe', 'Expulsivo', '37,3', '1,5', '3', '3'),
(196, 3480, 'Memory', 'Memory', 'Compression', 'No expulsivo', '1111,5', '0,0', 'v9', '3'),
(197, 9884, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '723,4', '1983,7', 'v9', '3'),
(198, 2728, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '603,9', '430,5', 'v9', '3'),
(199, 21768, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '404,7', '192,1', 'v9', '3'),
(200, 5300, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '369,5', '875,7', 'v9', '3'),
(201, 3480, 'Memory', 'Memory', 'Compression', 'No expulsivo', '1111,5', '0,0', 'v9d', '3'),
(202, 9884, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '723,4', '1983,7', 'v9d', '3'),
(203, 2728, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '603,9', '430,5', 'v9d', '3'),
(204, 21768, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '404,7', '192,1', 'v9d', '3'),
(205, 5300, 'Code.exe', 'acer', 'Code.exe', 'No Expulsivo', '369,5', '875,7', 'v9d', '3'),
(206, 9764, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '672,2', '12,4', 'Prueba--23', '899'),
(207, 12160, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '585,6', '84,2', 'Prueba--23', '899'),
(208, 17352, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '442,4', '23,7', 'Prueba--23', '899'),
(209, 4576, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '426,8', '159,3', 'Prueba--23', '899'),
(210, 24956, 'explorer.exe', 'acer', 'explorer.exe', 'Expulsivo', '343,0', '127,9', 'Prueba--23', '899'),
(211, 3480, 'Memory', 'Memory', 'Compression', 'No expulsivo', '291,2', '0,0', 'Prueba--23', '899'),
(212, 25736, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '291,1', '11,3', 'Prueba--23', '899'),
(213, 21932, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '260,8', '248,1', 'Prueba--23', '899'),
(214, 18356, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '257,7', '4,2', 'Prueba--23', '899'),
(215, 14904, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '241,3', '46,4', 'Prueba--23', '899'),
(216, 21552, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '215,9', '4,2', 'Prueba--23', '899'),
(217, 22964, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '214,9', '7,6', 'Prueba--23', '899'),
(218, 22156, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '191,7', '5,6', 'Prueba--23', '899'),
(219, 3912, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '190,1', '3,8', 'Prueba--23', '899'),
(220, 6372, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '168,7', '2,0', 'Prueba--23', '899'),
(221, 2100, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '166,3', '16,3', 'Prueba--23', '899'),
(222, 25540, 'java.exe', 'acer', 'java.exe', 'Expulsivo', '162,4', '9,2', 'Prueba--23', '899'),
(223, 21468, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '160,7', '20,0', 'Prueba--23', '899'),
(224, 8736, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '156,3', '5,8', 'Prueba--23', '899'),
(225, 2888, 'PhoneExperienceHost.exe', 'acer', 'PhoneExperienceHost.exe', 'Expulsivo', '153,0', '4,7', 'Prueba--23', '899'),
(226, 16760, 'SearchHost.exe', 'acer', 'SearchHost.exe', 'Expulsivo', '141,2', '12,5', 'Prueba--23', '899'),
(227, 4924, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '132,1', '1,3', 'Prueba--23', '899'),
(228, 25812, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '127,8', '1,8', 'Prueba--23', '899'),
(229, 12192, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '126,2', '0,6', 'Prueba--23', '899'),
(230, 14096, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '126,1', '8,3', 'Prueba--23', '899'),
(231, 7600, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '122,9', '1,8', 'Prueba--23', '899'),
(232, 23596, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '119,2', '0,9', 'Prueba--23', '899'),
(233, 15108, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '116,9', '4,1', 'Prueba--23', '899'),
(234, 25912, 'StartMenuExperienceHost.exe', 'acer', 'StartMenuExperienceHost.exe', 'Expulsivo', '112,8', '5,0', 'Prueba--23', '899'),
(235, 11676, 'WhatsApp.exe', 'acer', 'WhatsApp.exe', 'Expulsivo', '112,4', '1,3', 'Prueba--23', '899'),
(236, 18980, 'msedgewebview2.exe', 'acer', 'msedgewebview2.exe', 'Expulsivo', '112,4', '0,9', 'Prueba--23', '899'),
(237, 10740, 'java.exe', 'acer', 'java.exe', 'Expulsivo', '108,9', '2,5', 'Prueba--23', '899'),
(238, 1120, 'msedgewebview2.exe', 'acer', 'msedgewebview2.exe', 'Expulsivo', '108,5', '6,8', 'Prueba--23', '899'),
(239, 17172, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '105,7', '0,4', 'Prueba--23', '899'),
(240, 23856, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '97,0', '1,1', 'Prueba--23', '899'),
(241, 27296, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '94,8', '1,2', 'Prueba--23', '899'),
(242, 11128, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '84,2', '67,1', 'Prueba--23', '899'),
(243, 20492, 'ShellExperienceHost.exe', 'acer', 'ShellExperienceHost.exe', 'Expulsivo', '81,8', '2,0', 'Prueba--23', '899'),
(244, 27160, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '81,7', '0,8', 'Prueba--23', '899'),
(245, 21508, 'msedgewebview2.exe', 'acer', 'msedgewebview2.exe', 'Expulsivo', '79,8', '3,0', 'Prueba--23', '899'),
(246, 22128, 'LockApp.exe', 'acer', 'LockApp.exe', 'Expulsivo', '74,8', '1,5', 'Prueba--23', '899'),
(247, 19176, 'RuntimeBroker.exe', 'acer', 'RuntimeBroker.exe', 'No expulsivo', '71,1', '4,3', 'Prueba--23', '899'),
(248, 27600, 'powershell.exe', 'acer', 'powershell.exe', 'Expulsivo', '69,9', '1,4', 'Prueba--23', '899'),
(249, 18820, 'powershell.exe', 'acer', 'powershell.exe', 'Expulsivo', '69,8', '0,8', 'Prueba--23', '899'),
(250, 16112, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '68,0', '1,1', 'Prueba--23', '899'),
(251, 25800, 'powershell.exe', 'acer', 'powershell.exe', 'Expulsivo', '65,8', '4,1', 'Prueba--23', '899'),
(252, 6988, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '65,8', '2,1', 'Prueba--23', '899'),
(253, 13912, 'Widgets.exe', 'acer', 'Widgets.exe', 'Expulsivo', '64,2', '4,5', 'Prueba--23', '899'),
(254, 188, 'Secure', 'Secure', 'System', 'Expulsivo', '53,6', '0,0', 'Prueba--23', '899'),
(255, 9048, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '52,3', '40,6', 'Prueba--23', '899'),
(256, 20592, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '927,1', '404,0', 'prueba#zuh057*', '0320851777'),
(257, 19012, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '360,6', '356,3', 'prueba#zuh057*', '0320851777'),
(258, 14032, 'explorer.exe', 'acer', 'explorer.exe', 'Expulsivo', '368,6', '133,8', 'prueba#zuh057*', '0320851777'),
(259, 4792, 'audiodg.exe', 'audiodg.exe', 'Sin descripción', 'Expulsivo', '40,2', '132,6', 'prueba#zuh057*', '0320851777'),
(260, 1468, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '177,4', '52,2', 'prueba#zuh057*', '0320851777'),
(261, 20592, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '927,1', '404,0', 'prueba#zuh057*', '0320851777'),
(262, 19012, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '360,6', '356,3', 'prueba#zuh057*', '0320851777'),
(263, 14032, 'explorer.exe', 'acer', 'explorer.exe', 'Expulsivo', '368,6', '133,8', 'prueba#zuh057*', '0320851777'),
(264, 4792, 'audiodg.exe', 'audiodg.exe', 'Sin descripción', 'Expulsivo', '40,2', '132,6', 'prueba#zuh057*', '0320851777'),
(265, 1468, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '177,4', '52,2', 'prueba#zuh057*', '0320851777'),
(266, 20592, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '927,1', '404,0', 'prueba#zuh057*', '0320851777'),
(267, 19012, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '360,6', '356,3', 'prueba#zuh057*', '0320851777'),
(268, 14032, 'explorer.exe', 'acer', 'explorer.exe', 'Expulsivo', '368,6', '133,8', 'prueba#zuh057*', '0320851777'),
(269, 4792, 'audiodg.exe', 'audiodg.exe', 'Sin descripción', 'Expulsivo', '40,2', '132,6', 'prueba#zuh057*', '0320851777'),
(270, 1468, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '177,4', '52,2', 'prueba#zuh057*', '0320851777'),
(271, 20592, 'javaw.exe', 'acer', 'javaw.exe', 'No Expulsivo', '917,3', '479,2', 'prueba#SST023*', '8052293338'),
(272, 20592, 'javaw.exe', 'acer', 'javaw.exe', 'No Expulsivo', '917,3', '479,2', 'prueba#qCX276*', '1675006314'),
(273, 20592, 'javaw.exe', 'acer', 'javaw.exe', 'No Expulsivo', '917,3', '479,2', 'prueba#Ygu203*', '0447512202'),
(274, 20592, 'javaw.exe', 'acer', 'javaw.exe', 'Expulsivo', '557,7', '507,3', 'prueba#Ujf233*', '4953612739'),
(275, 19012, 'chrome.exe', 'acer', 'chrome.exe', 'Expulsivo', '348,1', '499,0', 'prueba#Ujf233*', '4953612739'),
(276, 14032, 'explorer.exe', 'acer', 'explorer.exe', 'Expulsivo', '336,6', '345,5', 'prueba#Ujf233*', '4953612739'),
(277, 4792, 'audiodg.exe', 'audiodg.exe', 'Sin descripción', 'No Expulsivo', '18,9', '302,0', 'prueba#Ujf233*', '4953612739'),
(278, 9208, 'msedge.exe', 'acer', 'msedge.exe', 'Expulsivo', '234,1', '253,0', 'prueba#Ujf233*', '4953612739'),
(279, 2064, 'xampp-control.exe', 'acer', 'xampp-control.exe', 'Expulsivo', '20,9', '238,9', 'prueba#Ujf233*', '4953612739'),
(280, 9716, 'Code.exe', 'acer', 'Code.exe', 'Expulsivo', '148,3', '138,8', 'prueba#Ujf233*', '4953612739'),
(281, 1468, 'brave.exe', 'acer', 'brave.exe', 'Expulsivo', '205,3', '121,0', 'prueba#Ujf233*', '4953612739'),
(282, 19792, 'ctfmon.exe', 'acer', 'ctfmon.exe', 'No Expulsivo', '37,0', '40,3', 'prueba#Ujf233*', '4953612739'),
(283, 15504, 'ipf_helper.exe', 'acer', 'ipf_helper.exe', 'No Expulsivo', '8,7', '14,5', 'prueba#Ujf233*', '4953612739'),
(284, 20272, 'SearchHost.exe', 'acer', 'SearchHost.exe', 'No Expulsivo', '118,2', '12,5', 'prueba#Ujf233*', '4953612739');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `procesos`
--
ALTER TABLE `procesos`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `procesos`
--
ALTER TABLE `procesos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=285;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
