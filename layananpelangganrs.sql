-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 04, 2026 at 03:34 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `layananpelangganrs`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `method` varchar(10) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `method`, `url`, `ip_address`, `user_agent`, `payload`, `created_at`, `updated_at`) VALUES
(1, 1, 'menu-access.edit', NULL, 'GET', 'http://127.0.0.1:8000/menu-access', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 08:36:39', '2026-02-03 08:36:39'),
(2, 1, 'menu-access.edit', NULL, 'GET', 'http://127.0.0.1:8000/menu-access?level_id=2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"level_id\":\"2\"}', '2026-02-03 08:36:42', '2026-02-03 08:36:42'),
(3, 1, 'menu-access.edit', NULL, 'GET', 'http://127.0.0.1:8000/menu-access?level_id=1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"level_id\":\"1\"}', '2026-02-03 08:36:47', '2026-02-03 08:36:47'),
(4, 2, 'dashboard', NULL, 'GET', 'http://127.0.0.1:8000/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 08:37:17', '2026-02-03 08:37:17'),
(5, 2, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 08:37:19', '2026-02-03 08:37:19'),
(6, 2, 'pengaduan.create', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 08:37:21', '2026-02-03 08:37:21'),
(7, 2, 'pengaduan.store', NULL, 'POST', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"zQkUFFEewNBu19F0ERurBK3zf7qQfWqdrpvWCve4\",\"kategori_pengaduan_id\":\"1\",\"dokter_id\":null,\"judul\":\"Amogus\",\"deskripsi\":\"amng\"}', '2026-02-03 08:37:40', '2026-02-03 08:37:40'),
(8, 2, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 08:37:40', '2026-02-03 08:37:40'),
(9, 2, 'apresiasi-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 08:37:43', '2026-02-03 08:37:43'),
(10, 2, 'apresiasi-dokter.create', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 08:37:46', '2026-02-03 08:37:46'),
(11, 2, 'dashboard', NULL, 'GET', 'http://127.0.0.1:8000/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 08:39:01', '2026-02-03 08:39:01'),
(12, 2, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 08:39:47', '2026-02-03 08:39:47'),
(13, 2, 'pengaduan.create', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 08:42:12', '2026-02-03 08:42:12'),
(14, 2, 'pengaduan.create', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:00:11', '2026-02-03 09:00:11'),
(15, 2, 'apresiasi-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:11:56', '2026-02-03 09:11:56'),
(16, 1, 'dashboard', NULL, 'GET', 'http://127.0.0.1:8000/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:14', '2026-02-03 09:12:14'),
(17, 1, 'apresiasi-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:16', '2026-02-03 09:12:16'),
(18, 1, 'dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:19', '2026-02-03 09:12:19'),
(19, 1, 'dokter.create', NULL, 'GET', 'http://127.0.0.1:8000/dokter/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:21', '2026-02-03 09:12:21'),
(20, 1, 'kategori-pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/kategori-pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:24', '2026-02-03 09:12:24'),
(21, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:27', '2026-02-03 09:12:27'),
(22, 1, 'spesialis.create', NULL, 'GET', 'http://127.0.0.1:8000/spesialis/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:29', '2026-02-03 09:12:29'),
(23, 1, 'spesialis.store', NULL, 'POST', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"1ueQOxPJLYwR4ePM7KA05lilVF8yZuZWHpp9IqKy\",\"name\":\"Tulang\"}', '2026-02-03 09:12:34', '2026-02-03 09:12:34'),
(24, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:35', '2026-02-03 09:12:35'),
(25, 1, 'spesialis.create', NULL, 'GET', 'http://127.0.0.1:8000/spesialis/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:39', '2026-02-03 09:12:39'),
(26, 1, 'spesialis.store', NULL, 'POST', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"1ueQOxPJLYwR4ePM7KA05lilVF8yZuZWHpp9IqKy\",\"name\":\"Organ\"}', '2026-02-03 09:12:43', '2026-02-03 09:12:43'),
(27, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:43', '2026-02-03 09:12:43'),
(28, 1, 'spesialis.create', NULL, 'GET', 'http://127.0.0.1:8000/spesialis/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:44', '2026-02-03 09:12:44'),
(29, 1, 'spesialis.store', NULL, 'POST', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"1ueQOxPJLYwR4ePM7KA05lilVF8yZuZWHpp9IqKy\",\"name\":\"Penyakit Ringan\"}', '2026-02-03 09:12:49', '2026-02-03 09:12:49'),
(30, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:12:49', '2026-02-03 09:12:49'),
(31, 1, 'dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:21:04', '2026-02-03 09:21:04'),
(32, 1, 'dokter.create', NULL, 'GET', 'http://127.0.0.1:8000/dokter/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-03 09:21:06', '2026-02-03 09:21:06'),
(33, 1, 'dashboard', NULL, 'GET', 'http://127.0.0.1:8000/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 04:57:37', '2026-02-04 04:57:37'),
(34, 1, 'menus.index', NULL, 'GET', 'http://127.0.0.1:8000/menus', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 04:57:43', '2026-02-04 04:57:43'),
(35, 1, 'menu-access.edit', NULL, 'GET', 'http://127.0.0.1:8000/menu-access', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 04:57:47', '2026-02-04 04:57:47'),
(36, 1, 'menu-access.edit', NULL, 'GET', 'http://127.0.0.1:8000/menu-access?level_id=2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"level_id\":\"2\"}', '2026-02-04 04:57:51', '2026-02-04 04:57:51'),
(37, 1, 'kategori-pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/kategori-pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 04:58:30', '2026-02-04 04:58:30'),
(38, 1, 'kategori-pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/kategori-pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 05:28:58', '2026-02-04 05:28:58'),
(39, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:09:11', '2026-02-04 06:09:11'),
(40, 1, 'apresiasi-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:09:13', '2026-02-04 06:09:13'),
(41, 1, 'kategori-pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/kategori-pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:09:24', '2026-02-04 06:09:24'),
(42, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:09:26', '2026-02-04 06:09:26'),
(43, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\"}', '2026-02-04 06:09:31', '2026-02-04 06:09:31'),
(44, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:09:31', '2026-02-04 06:09:31'),
(45, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\"}', '2026-02-04 06:09:34', '2026-02-04 06:09:34'),
(46, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:09:34', '2026-02-04 06:09:34'),
(47, 1, 'spesialis.trash', NULL, 'GET', 'http://127.0.0.1:8000/spesialis/trash', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:09:35', '2026-02-04 06:09:35'),
(48, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:09:37', '2026-02-04 06:09:37'),
(49, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:23:00', '2026-02-04 06:23:00'),
(50, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\"}', '2026-02-04 06:25:20', '2026-02-04 06:25:20'),
(51, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:25:20', '2026-02-04 06:25:20'),
(52, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\"}', '2026-02-04 06:25:23', '2026-02-04 06:25:23'),
(53, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:25:23', '2026-02-04 06:25:23'),
(54, 1, 'spesialis.trash', NULL, 'GET', 'http://127.0.0.1:8000/spesialis/trash', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:25:24', '2026-02-04 06:25:24'),
(55, 1, 'dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:25:51', '2026-02-04 06:25:51'),
(56, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:25:54', '2026-02-04 06:25:54'),
(57, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\"}', '2026-02-04 06:25:59', '2026-02-04 06:25:59'),
(58, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:25:59', '2026-02-04 06:25:59'),
(59, 1, 'spesialis.trash', NULL, 'GET', 'http://127.0.0.1:8000/spesialis/trash', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:26:00', '2026-02-04 06:26:00'),
(60, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:32:24', '2026-02-04 06:32:24'),
(61, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\"}', '2026-02-04 06:32:26', '2026-02-04 06:32:26'),
(62, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:32:26', '2026-02-04 06:32:26'),
(63, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:37:48', '2026-02-04 06:37:48'),
(64, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\"}', '2026-02-04 06:37:50', '2026-02-04 06:37:50'),
(65, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:37:50', '2026-02-04 06:37:50'),
(66, 1, 'spesialis.trash', NULL, 'GET', 'http://127.0.0.1:8000/spesialis/trash', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:37:51', '2026-02-04 06:37:51'),
(67, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:37:54', '2026-02-04 06:37:54'),
(68, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:40:21', '2026-02-04 06:40:21'),
(69, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/trash?3=', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\",\"3\":null}', '2026-02-04 06:40:23', '2026-02-04 06:40:23'),
(70, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:40:24', '2026-02-04 06:40:24'),
(71, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/trash?3=', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\",\"3\":null}', '2026-02-04 06:40:26', '2026-02-04 06:40:26'),
(72, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:40:26', '2026-02-04 06:40:26'),
(73, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:53:46', '2026-02-04 06:53:46'),
(74, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\"}', '2026-02-04 06:53:48', '2026-02-04 06:53:48'),
(75, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:53:48', '2026-02-04 06:53:48'),
(76, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:55:02', '2026-02-04 06:55:02'),
(77, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\"}', '2026-02-04 06:55:03', '2026-02-04 06:55:03'),
(78, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:55:03', '2026-02-04 06:55:03'),
(79, 1, 'spesialis.edit', NULL, 'GET', 'http://127.0.0.1:8000/spesialis/3/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:55:21', '2026-02-04 06:55:21'),
(80, 1, 'spesialis.edit', NULL, 'GET', 'http://127.0.0.1:8000/spesialis/3/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:56:56', '2026-02-04 06:56:56'),
(81, 1, 'kategori-pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/kategori-pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:57:00', '2026-02-04 06:57:00'),
(82, 1, 'jadwal-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/jadwal-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:57:04', '2026-02-04 06:57:04'),
(83, 1, 'jadwal-dokter.create', NULL, 'GET', 'http://127.0.0.1:8000/jadwal-dokter/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:57:06', '2026-02-04 06:57:06'),
(84, 1, 'dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:57:09', '2026-02-04 06:57:09'),
(85, 1, 'dokter.create', NULL, 'GET', 'http://127.0.0.1:8000/dokter/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:57:10', '2026-02-04 06:57:10'),
(86, 1, 'dokter.store', NULL, 'POST', 'http://127.0.0.1:8000/dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"spesialis_id\":\"2\",\"name\":\"Budi\",\"sip\":\"1234321\",\"phone\":\"081366458292\",\"photo_path\":null}', '2026-02-04 06:57:19', '2026-02-04 06:57:19'),
(87, 1, 'dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:57:20', '2026-02-04 06:57:20'),
(88, 1, 'dokter.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/dokter/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\"}', '2026-02-04 06:57:24', '2026-02-04 06:57:24'),
(89, 1, 'dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:57:24', '2026-02-04 06:57:24'),
(90, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:57:26', '2026-02-04 06:57:26'),
(91, 1, 'spesialis.edit', NULL, 'GET', 'http://127.0.0.1:8000/spesialis/3/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 06:57:53', '2026-02-04 06:57:53'),
(92, 1, 'spesialis.edit', NULL, 'GET', 'http://127.0.0.1:8000/spesialis/3/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:02:49', '2026-02-04 07:02:49'),
(93, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:02:53', '2026-02-04 07:02:53'),
(94, 1, 'menu-access.edit', NULL, 'GET', 'http://127.0.0.1:8000/menu-access', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:02:57', '2026-02-04 07:02:57'),
(95, 1, 'menu-access.edit', NULL, 'GET', 'http://127.0.0.1:8000/menu-access?level_id=1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"level_id\":\"1\"}', '2026-02-04 07:03:00', '2026-02-04 07:03:00'),
(96, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:07', '2026-02-04 07:03:07'),
(97, 1, 'spesialis.destroy', NULL, 'DELETE', 'http://127.0.0.1:8000/spesialis/3', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"_method\":\"DELETE\"}', '2026-02-04 07:03:09', '2026-02-04 07:03:09'),
(98, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:09', '2026-02-04 07:03:09'),
(99, 1, 'apresiasi-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:12', '2026-02-04 07:03:12'),
(100, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:14', '2026-02-04 07:03:14'),
(101, 1, 'apresiasi-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:17', '2026-02-04 07:03:17'),
(102, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:19', '2026-02-04 07:03:19'),
(103, 1, 'kategori-pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/kategori-pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:25', '2026-02-04 07:03:25'),
(104, 1, 'spesialis.index', NULL, 'GET', 'http://127.0.0.1:8000/spesialis', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:26', '2026-02-04 07:03:26'),
(105, 1, 'dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:28', '2026-02-04 07:03:28'),
(106, 1, 'dokter.create', NULL, 'GET', 'http://127.0.0.1:8000/dokter/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:29', '2026-02-04 07:03:29'),
(107, 1, 'dokter.store', NULL, 'POST', 'http://127.0.0.1:8000/dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"spesialis_id\":\"1\",\"name\":\"Budi\",\"sip\":\"23123\",\"phone\":\"081366458292\",\"photo_path\":null}', '2026-02-04 07:03:36', '2026-02-04 07:03:36'),
(108, 1, 'dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:36', '2026-02-04 07:03:36'),
(109, 1, 'jadwal-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/jadwal-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:56', '2026-02-04 07:03:56'),
(110, 1, 'jadwal-dokter.create', NULL, 'GET', 'http://127.0.0.1:8000/jadwal-dokter/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:03:58', '2026-02-04 07:03:58'),
(111, 1, 'jadwal-dokter.store', NULL, 'POST', 'http://127.0.0.1:8000/jadwal-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"dokter_id\":\"2\",\"day_of_week\":\"2\",\"start_time\":\"10:04\",\"end_time\":\"11:04\",\"room\":\"B5\",\"is_active\":\"1\"}', '2026-02-04 07:04:12', '2026-02-04 07:04:12'),
(112, 1, 'jadwal-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/jadwal-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:04:13', '2026-02-04 07:04:13'),
(113, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:04:20', '2026-02-04 07:04:20'),
(114, 1, 'pengaduan.show', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:04:23', '2026-02-04 07:04:23'),
(115, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:04:32', '2026-02-04 07:04:32'),
(116, 1, 'apresiasi-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:04:33', '2026-02-04 07:04:33'),
(117, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:04:33', '2026-02-04 07:04:33'),
(118, 1, 'users.index', NULL, 'GET', 'http://127.0.0.1:8000/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:04:38', '2026-02-04 07:04:38'),
(119, 1, 'users.create', NULL, 'GET', 'http://127.0.0.1:8000/users/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:04:40', '2026-02-04 07:04:40'),
(120, 1, 'users.index', NULL, 'GET', 'http://127.0.0.1:8000/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:04:52', '2026-02-04 07:04:52'),
(121, 1, 'users.index', NULL, 'GET', 'http://127.0.0.1:8000/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:04:54', '2026-02-04 07:04:54'),
(122, 1, 'users.create', NULL, 'GET', 'http://127.0.0.1:8000/users/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:04:55', '2026-02-04 07:04:55'),
(123, 1, 'users.store', NULL, 'POST', 'http://127.0.0.1:8000/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"YExv13lYoTR4TgDnLO9CI3p2t7vrx7xudA7CcYIu\",\"level_id\":\"2\",\"name\":\"abc\",\"email\":\"test@gmail.com\"}', '2026-02-04 07:05:08', '2026-02-04 07:05:08'),
(124, 1, 'users.index', NULL, 'GET', 'http://127.0.0.1:8000/users', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:08', '2026-02-04 07:05:08'),
(125, 3, 'dashboard', NULL, 'GET', 'http://127.0.0.1:8000/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:23', '2026-02-04 07:05:23'),
(126, 3, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:25', '2026-02-04 07:05:25'),
(127, 3, 'apresiasi-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:26', '2026-02-04 07:05:26'),
(128, 3, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:27', '2026-02-04 07:05:27'),
(129, 3, 'pengaduan.show', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:28', '2026-02-04 07:05:28'),
(130, 3, 'pengaduan.edit', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/1/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:32', '2026-02-04 07:05:32'),
(131, 3, 'pengaduan.show', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:34', '2026-02-04 07:05:34'),
(132, 3, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:36', '2026-02-04 07:05:36'),
(133, 3, 'apresiasi-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:42', '2026-02-04 07:05:42'),
(134, 3, 'menu-access.edit', NULL, 'GET', 'http://127.0.0.1:8000/menu-access', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:50', '2026-02-04 07:05:50'),
(135, 3, 'jadwal-rs.index', NULL, 'GET', 'http://127.0.0.1:8000/jadwal-rs', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:05:59', '2026-02-04 07:05:59'),
(136, 3, 'jadwal-rs.create', NULL, 'GET', 'http://127.0.0.1:8000/jadwal-rs/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:06:01', '2026-02-04 07:06:01'),
(137, 3, 'jadwal-rs.store', NULL, 'POST', 'http://127.0.0.1:8000/jadwal-rs', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"azSbo7QOf56TG3pnCZTzsa0MWr5jXOhjkJjxxUNY\",\"day_of_week\":\"1\",\"open_time\":\"09:00\",\"close_time\":\"23:00\",\"note\":null,\"is_active\":\"1\"}', '2026-02-04 07:06:16', '2026-02-04 07:06:16'),
(138, 3, 'jadwal-rs.index', NULL, 'GET', 'http://127.0.0.1:8000/jadwal-rs', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:06:16', '2026-02-04 07:06:16'),
(139, 3, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:06:22', '2026-02-04 07:06:22'),
(140, 3, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:06:41', '2026-02-04 07:06:41'),
(141, 2, 'dashboard', NULL, 'GET', 'http://127.0.0.1:8000/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:06:48', '2026-02-04 07:06:48'),
(142, 2, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:06:50', '2026-02-04 07:06:50'),
(143, 2, 'apresiasi-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:06:51', '2026-02-04 07:06:51'),
(144, 2, 'apresiasi-dokter.create', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:06:52', '2026-02-04 07:06:52'),
(145, 2, 'apresiasi-dokter.store', NULL, 'POST', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"h17bSlQmWzJNJhUgEiLItECkU91kRk8iZtxYw3f3\",\"dokter_id\":\"2\",\"rating\":\"4\",\"comment\":\"dia funny\"}', '2026-02-04 07:07:02', '2026-02-04 07:07:02'),
(146, 2, 'apresiasi-dokter.index', NULL, 'GET', 'http://127.0.0.1:8000/apresiasi-dokter', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:07:03', '2026-02-04 07:07:03'),
(147, 2, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:07:06', '2026-02-04 07:07:06'),
(148, 2, 'pengaduan.show', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:07:08', '2026-02-04 07:07:08'),
(149, 1, 'dashboard', NULL, 'GET', 'http://127.0.0.1:8000/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:07:35', '2026-02-04 07:07:35'),
(150, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:07:40', '2026-02-04 07:07:40'),
(151, 1, 'pengaduan.show', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:07:43', '2026-02-04 07:07:43'),
(152, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:07:46', '2026-02-04 07:07:46'),
(153, 1, 'dashboard', NULL, 'GET', 'http://127.0.0.1:8000/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:08:39', '2026-02-04 07:08:39'),
(154, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:22:41', '2026-02-04 07:22:41'),
(155, 1, 'pengaduan.show', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:22:43', '2026-02-04 07:22:43'),
(156, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:22:46', '2026-02-04 07:22:46'),
(157, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:22:53', '2026-02-04 07:22:53'),
(158, 1, 'pengaduan.create', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/create', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:22:56', '2026-02-04 07:22:56'),
(159, 1, 'pengaduan.store', NULL, 'POST', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"eMWZDS1cqldmkWX2P9d6KhL3ojQLVvXVArcjftgY\",\"kategori_pengaduan_id\":\"1\",\"dokter_id\":\"2\",\"judul\":\"Kasus\",\"deskripsi\":\"dia malah bahas pajak jir\"}', '2026-02-04 07:23:16', '2026-02-04 07:23:16'),
(160, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:23:16', '2026-02-04 07:23:16'),
(161, 1, 'dashboard', NULL, 'GET', 'http://127.0.0.1:8000/dashboard', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:23:35', '2026-02-04 07:23:35'),
(162, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:23:38', '2026-02-04 07:23:38'),
(163, 1, 'pengaduan.show', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:23:39', '2026-02-04 07:23:39'),
(164, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:23:44', '2026-02-04 07:23:44'),
(165, 1, 'pengaduan.edit', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/2/edit', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:23:46', '2026-02-04 07:23:46'),
(166, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:24:22', '2026-02-04 07:24:22'),
(167, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:32:30', '2026-02-04 07:32:30'),
(168, 1, 'pengaduan.update-status', NULL, 'PATCH', 'http://127.0.0.1:8000/pengaduan/1/status', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"eMGuFpcvcU0Ev6PX8vR0yABSqCX22wvSD2CIDFwD\",\"_method\":\"PATCH\",\"status\":\"Laporan ditolak\"}', '2026-02-04 07:32:35', '2026-02-04 07:32:35'),
(169, 1, 'pengaduan.show', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:32:35', '2026-02-04 07:32:35'),
(170, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:32:37', '2026-02-04 07:32:37'),
(171, 1, 'pengaduan.update-status', NULL, 'PATCH', 'http://127.0.0.1:8000/pengaduan/2/status', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"eMGuFpcvcU0Ev6PX8vR0yABSqCX22wvSD2CIDFwD\",\"_method\":\"PATCH\",\"status\":\"Laporan diterima\"}', '2026-02-04 07:32:39', '2026-02-04 07:32:39'),
(172, 1, 'pengaduan.show', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:32:39', '2026-02-04 07:32:39'),
(173, 1, 'pengaduan.update-status', NULL, 'PATCH', 'http://127.0.0.1:8000/pengaduan/2/status', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"_token\":\"eMGuFpcvcU0Ev6PX8vR0yABSqCX22wvSD2CIDFwD\",\"_method\":\"PATCH\",\"status\":\"Laporan sedang diproses\"}', '2026-02-04 07:32:44', '2026-02-04 07:32:44'),
(174, 1, 'pengaduan.show', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:32:44', '2026-02-04 07:32:44'),
(175, 1, 'pengaduan.update-status', NULL, 'PATCH', 'http://127.0.0.1:8000/pengaduan/2/status', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '{\"inputs\":{\"_token\":\"eMGuFpcvcU0Ev6PX8vR0yABSqCX22wvSD2CIDFwD\",\"_method\":\"PATCH\",\"status\":\"Laporan selesai\",\"note\":\"Sudah kasih warning\",\"bukti\":{}},\"files\":[\"bukti\"]}', '2026-02-04 07:33:02', '2026-02-04 07:33:02'),
(176, 1, 'pengaduan.show', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan/2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:33:03', '2026-02-04 07:33:03'),
(177, 1, 'pengaduan.index', NULL, 'GET', 'http://127.0.0.1:8000/pengaduan', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '[]', '2026-02-04 07:33:07', '2026-02-04 07:33:07');

-- --------------------------------------------------------

--
-- Table structure for table `apresiasi_dokter`
--

CREATE TABLE `apresiasi_dokter` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `dokter_id` bigint(20) UNSIGNED NOT NULL,
  `pengaduan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `apresiasi_dokter`
--

INSERT INTO `apresiasi_dokter` (`id`, `user_id`, `dokter_id`, `pengaduan_id`, `rating`, `comment`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 2, NULL, 4, 'dia funny', '2026-02-04 07:07:02', '2026-02-04 07:07:02', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dokter`
--

CREATE TABLE `dokter` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `spesialis_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `sip` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dokter`
--

INSERT INTO `dokter` (`id`, `spesialis_id`, `name`, `sip`, `phone`, `photo_path`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 1, 'Budi', '23123', '081366458292', NULL, '2026-02-04 07:03:36', '2026-02-04 07:03:36', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_dokter`
--

CREATE TABLE `jadwal_dokter` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `dokter_id` bigint(20) UNSIGNED NOT NULL,
  `day_of_week` tinyint(3) UNSIGNED NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `room` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jadwal_dokter`
--

INSERT INTO `jadwal_dokter` (`id`, `dokter_id`, `day_of_week`, `start_time`, `end_time`, `room`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 2, '10:04:00', '11:04:00', 'B5', 1, '2026-02-04 07:04:12', '2026-02-04 07:04:12', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_rs`
--

CREATE TABLE `jadwal_rs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `day_of_week` tinyint(3) UNSIGNED NOT NULL,
  `open_time` time NOT NULL,
  `close_time` time NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jadwal_rs`
--

INSERT INTO `jadwal_rs` (`id`, `day_of_week`, `open_time`, `close_time`, `note`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, '09:00:00', '23:00:00', NULL, 1, '2026-02-04 07:06:16', '2026-02-04 07:06:16', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategori_pengaduan`
--

CREATE TABLE `kategori_pengaduan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori_pengaduan`
--

INSERT INTO `kategori_pengaduan` (`id`, `name`, `slug`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Dokter', 'dokter', '2026-02-03 06:16:21', '2026-02-03 06:16:21', NULL),
(2, 'Perawat', 'perawat', '2026-02-03 06:16:21', '2026-02-03 06:16:21', NULL),
(3, 'Fasilitas', 'fasilitas', '2026-02-03 06:16:21', '2026-02-03 06:16:21', NULL),
(4, 'Kebersihan', 'kebersihan', '2026-02-03 06:16:21', '2026-02-03 06:16:21', NULL),
(5, 'Administrasi', 'administrasi', '2026-02-03 06:16:21', '2026-02-03 06:16:21', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `levels`
--

CREATE TABLE `levels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `levels`
--

INSERT INTO `levels` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Superadmin', 'superadmin', 'Akses penuh', '2026-02-03 06:16:21', '2026-02-03 06:16:21', NULL),
(2, 'Admin', 'admin', 'Mengelola master data dan pengaduan', '2026-02-03 06:16:21', '2026-02-03 06:16:21', NULL),
(3, 'Pasien', 'pasien', 'Membuat dan melihat pengaduan sendiri serta apresiasi dokter', '2026-02-03 06:16:21', '2026-02-03 06:16:21', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `route_name` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `parent_id`, `name`, `slug`, `route_name`, `icon`, `sort_order`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, NULL, 'Dashboard', 'dashboard', 'dashboard', NULL, 0, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(2, NULL, 'Pengaduan', 'pengaduan', 'pengaduan.index', NULL, 10, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(3, NULL, 'Apresiasi Dokter', 'apresiasi-dokter', 'apresiasi-dokter.index', NULL, 20, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(4, NULL, 'Master Data', 'master-data', NULL, NULL, 30, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(5, 4, 'Kategori Pengaduan', 'kategori-pengaduan', 'kategori-pengaduan.index', NULL, 31, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(6, 4, 'Spesialis', 'spesialis', 'spesialis.index', NULL, 32, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(7, 4, 'Dokter', 'dokter', 'dokter.index', NULL, 33, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(8, 4, 'Jadwal Dokter', 'jadwal-dokter', 'jadwal-dokter.index', NULL, 34, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(9, 4, 'Jadwal RS', 'jadwal-rs', 'jadwal-rs.index', NULL, 35, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(10, NULL, 'Log Activity', 'activity-logs', 'activity-logs.index', NULL, 40, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(11, NULL, 'Security', 'security', NULL, NULL, 50, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(12, 11, 'Users', 'users', 'users.index', NULL, 51, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(13, 11, 'Levels', 'levels', 'levels.index', NULL, 52, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(14, 11, 'Menus', 'menus', 'menus.index', NULL, 53, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL),
(15, 11, 'Hak Akses Menu', 'menu-access', 'menu-access.edit', NULL, 54, 1, '2026-02-03 07:57:36', '2026-02-03 07:57:36', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `menu_level`
--

CREATE TABLE `menu_level` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `menu_id` bigint(20) UNSIGNED NOT NULL,
  `level_id` bigint(20) UNSIGNED NOT NULL,
  `can_view` tinyint(1) NOT NULL DEFAULT 1,
  `can_create` tinyint(1) NOT NULL DEFAULT 0,
  `can_update` tinyint(1) NOT NULL DEFAULT 0,
  `can_delete` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu_level`
--

INSERT INTO `menu_level` (`id`, `menu_id`, `level_id`, `can_view`, `can_create`, `can_update`, `can_delete`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(2, 2, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(3, 3, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(4, 4, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(5, 5, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(6, 6, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(7, 7, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(8, 8, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(9, 9, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(10, 10, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(11, 11, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(12, 12, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(13, 13, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(14, 14, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(15, 15, 1, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(16, 1, 2, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(17, 2, 2, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(18, 3, 2, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(19, 4, 2, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:41'),
(20, 5, 2, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:42'),
(21, 6, 2, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:42'),
(22, 7, 2, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:42'),
(23, 8, 2, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:42'),
(24, 9, 2, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:42'),
(25, 10, 2, 1, 1, 1, 0, '2026-02-03 07:57:36', '2026-02-03 08:35:42'),
(26, 1, 3, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:42'),
(27, 2, 3, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:42'),
(28, 3, 3, 1, 1, 1, 1, '2026-02-03 07:57:36', '2026-02-03 08:35:42'),
(29, 15, 2, 1, 1, 1, 1, '2026-02-03 08:35:42', '2026-02-03 08:35:42'),
(30, 10, 3, 1, 0, 0, 0, '2026-02-03 08:35:42', '2026-02-03 08:35:42');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_02_03_000003_create_layanan_pelanggan_tables', 1),
(5, '2026_02_04_000004_add_deleted_at_to_soft_delete_tables', 2),
(6, '2026_02_04_000005_add_bukti_path_to_pengaduan_logs_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengaduan`
--

CREATE TABLE `pengaduan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `kategori_pengaduan_id` bigint(20) UNSIGNED NOT NULL,
  `dokter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `handled_by` bigint(20) UNSIGNED DEFAULT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Menunggu diproses',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengaduan`
--

INSERT INTO `pengaduan` (`id`, `kode`, `user_id`, `kategori_pengaduan_id`, `dokter_id`, `handled_by`, `judul`, `deskripsi`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'PGD-20260203153740-0UE5', 2, 1, NULL, 1, 'Amogus', 'amng', 'Laporan ditolak', '2026-02-03 08:37:40', '2026-02-04 07:32:35', NULL),
(2, 'PGD-20260204142316-PTSY', 1, 1, 2, 1, 'Kasus', 'dia malah bahas pajak jir', 'Laporan selesai', '2026-02-04 07:23:16', '2026-02-04 07:33:02', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pengaduan_logs`
--

CREATE TABLE `pengaduan_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pengaduan_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `from_status` varchar(255) DEFAULT NULL,
  `to_status` varchar(255) NOT NULL,
  `note` text DEFAULT NULL,
  `bukti_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengaduan_logs`
--

INSERT INTO `pengaduan_logs` (`id`, `pengaduan_id`, `user_id`, `from_status`, `to_status`, `note`, `bukti_path`, `created_at`, `updated_at`) VALUES
(1, 1, 2, NULL, 'Menunggu diproses', 'Pengaduan dibuat', NULL, '2026-02-03 08:37:40', '2026-02-03 08:37:40'),
(2, 2, 1, NULL, 'Menunggu diproses', 'Pengaduan dibuat', NULL, '2026-02-04 07:23:16', '2026-02-04 07:23:16'),
(3, 1, 1, 'Menunggu diproses', 'Laporan ditolak', 'Perubahan status', NULL, '2026-02-04 07:32:35', '2026-02-04 07:32:35'),
(4, 2, 1, 'Menunggu diproses', 'Laporan diterima', 'Perubahan status', NULL, '2026-02-04 07:32:39', '2026-02-04 07:32:39'),
(5, 2, 1, 'Laporan diterima', 'Laporan sedang diproses', 'Perubahan status', NULL, '2026-02-04 07:32:44', '2026-02-04 07:32:44'),
(6, 2, 1, 'Laporan sedang diproses', 'Laporan selesai', 'Sudah kasih warning', 'pengaduan-bukti/DH2KBNpBAouT8i7opfUbtTk8oTZmP2fhf9xqqHAB.png', '2026-02-04 07:33:02', '2026-02-04 07:33:02');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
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
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('6XC32QWykL1gX1PPtPRg0Nq13eoQwrbZfKagb3QL', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM09URFQ1cFo5bWhzc2ZJajd5SUFkalJOWU1mMUNna3hMQ3NjZVpCMCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fX0=', 1770215592);

-- --------------------------------------------------------

--
-- Table structure for table `spesialis`
--

CREATE TABLE `spesialis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `spesialis`
--

INSERT INTO `spesialis` (`id`, `name`, `slug`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Tulang', 'tulang', '2026-02-03 09:12:34', '2026-02-03 09:12:34', NULL),
(2, 'Organ', 'organ', '2026-02-03 09:12:43', '2026-02-03 09:12:43', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `level_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `level_id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Superadmin', 'superadmin@rs.test', NULL, '$2y$12$tcwbmUqVdODDakTAj0L8hebRqjc5DXBHDMI1Xsh2jYU63G97BVXDG', NULL, '2026-02-03 06:16:21', '2026-02-03 07:57:36', NULL),
(2, 3, 'tes', 'tes@gmail.com', NULL, '$2y$12$UrMnxoJxKX7gPzF43tjNNeDL7.LMmHSgArpwqCsB4aGO0F8wXeyD.', NULL, '2026-02-03 08:37:16', '2026-02-03 08:37:16', NULL),
(3, 2, 'abc', 'test@gmail.com', NULL, '$2y$12$2aRoa3QN0LaCvWh1xvd7d..G5t1VMf3hr4iL8vAOzJNOAc1SeLiuW', NULL, '2026-02-04 07:05:08', '2026-02-04 07:05:08', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`);

--
-- Indexes for table `apresiasi_dokter`
--
ALTER TABLE `apresiasi_dokter`
  ADD PRIMARY KEY (`id`),
  ADD KEY `apresiasi_dokter_user_id_foreign` (`user_id`),
  ADD KEY `apresiasi_dokter_pengaduan_id_foreign` (`pengaduan_id`),
  ADD KEY `apresiasi_dokter_dokter_id_rating_index` (`dokter_id`,`rating`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `dokter`
--
ALTER TABLE `dokter`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dokter_spesialis_id_foreign` (`spesialis_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jadwal_dokter`
--
ALTER TABLE `jadwal_dokter`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jadwal_dokter_dokter_id_foreign` (`dokter_id`);

--
-- Indexes for table `jadwal_rs`
--
ALTER TABLE `jadwal_rs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kategori_pengaduan`
--
ALTER TABLE `kategori_pengaduan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kategori_pengaduan_slug_unique` (`slug`);

--
-- Indexes for table `levels`
--
ALTER TABLE `levels`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `levels_slug_unique` (`slug`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menus_slug_unique` (`slug`),
  ADD KEY `menus_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `menu_level`
--
ALTER TABLE `menu_level`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menu_level_menu_id_level_id_unique` (`menu_id`,`level_id`),
  ADD KEY `menu_level_level_id_foreign` (`level_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pengaduan_kode_unique` (`kode`),
  ADD KEY `pengaduan_kategori_pengaduan_id_foreign` (`kategori_pengaduan_id`),
  ADD KEY `pengaduan_dokter_id_foreign` (`dokter_id`),
  ADD KEY `pengaduan_handled_by_foreign` (`handled_by`),
  ADD KEY `pengaduan_user_id_status_index` (`user_id`,`status`);

--
-- Indexes for table `pengaduan_logs`
--
ALTER TABLE `pengaduan_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pengaduan_logs_pengaduan_id_foreign` (`pengaduan_id`),
  ADD KEY `pengaduan_logs_user_id_foreign` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `spesialis`
--
ALTER TABLE `spesialis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `spesialis_slug_unique` (`slug`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_level_id_foreign` (`level_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=178;

--
-- AUTO_INCREMENT for table `apresiasi_dokter`
--
ALTER TABLE `apresiasi_dokter`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `dokter`
--
ALTER TABLE `dokter`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jadwal_dokter`
--
ALTER TABLE `jadwal_dokter`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jadwal_rs`
--
ALTER TABLE `jadwal_rs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kategori_pengaduan`
--
ALTER TABLE `kategori_pengaduan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `levels`
--
ALTER TABLE `levels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `menu_level`
--
ALTER TABLE `menu_level`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pengaduan`
--
ALTER TABLE `pengaduan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pengaduan_logs`
--
ALTER TABLE `pengaduan_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `spesialis`
--
ALTER TABLE `spesialis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `apresiasi_dokter`
--
ALTER TABLE `apresiasi_dokter`
  ADD CONSTRAINT `apresiasi_dokter_dokter_id_foreign` FOREIGN KEY (`dokter_id`) REFERENCES `dokter` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `apresiasi_dokter_pengaduan_id_foreign` FOREIGN KEY (`pengaduan_id`) REFERENCES `pengaduan` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `apresiasi_dokter_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dokter`
--
ALTER TABLE `dokter`
  ADD CONSTRAINT `dokter_spesialis_id_foreign` FOREIGN KEY (`spesialis_id`) REFERENCES `spesialis` (`id`);

--
-- Constraints for table `jadwal_dokter`
--
ALTER TABLE `jadwal_dokter`
  ADD CONSTRAINT `jadwal_dokter_dokter_id_foreign` FOREIGN KEY (`dokter_id`) REFERENCES `dokter` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menus`
--
ALTER TABLE `menus`
  ADD CONSTRAINT `menus_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `menus` (`id`);

--
-- Constraints for table `menu_level`
--
ALTER TABLE `menu_level`
  ADD CONSTRAINT `menu_level_level_id_foreign` FOREIGN KEY (`level_id`) REFERENCES `levels` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `menu_level_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD CONSTRAINT `pengaduan_dokter_id_foreign` FOREIGN KEY (`dokter_id`) REFERENCES `dokter` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pengaduan_handled_by_foreign` FOREIGN KEY (`handled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pengaduan_kategori_pengaduan_id_foreign` FOREIGN KEY (`kategori_pengaduan_id`) REFERENCES `kategori_pengaduan` (`id`),
  ADD CONSTRAINT `pengaduan_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `pengaduan_logs`
--
ALTER TABLE `pengaduan_logs`
  ADD CONSTRAINT `pengaduan_logs_pengaduan_id_foreign` FOREIGN KEY (`pengaduan_id`) REFERENCES `pengaduan` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pengaduan_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_level_id_foreign` FOREIGN KEY (`level_id`) REFERENCES `levels` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
