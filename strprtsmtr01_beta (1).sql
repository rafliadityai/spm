-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 16 Des 2026 pada 01.50
-- Versi server: 10.11.20-MariaDB-cll-lve
-- Versi PHP: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `strprtsmtr01_beta`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin_audit_logs`
--

CREATE TABLE `admin_audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` int(10) UNSIGNED DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `target_type` varchar(100) DEFAULT NULL,
  `target_id` varchar(100) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `admin_audit_logs`
--

INSERT INTO `admin_audit_logs` (`id`, `admin_id`, `action`, `target_type`, `target_id`, `details`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', '2026-10-08 04:22:24'),
(2, 1, 'session_expired', 'admin_user', '1', 'Sesi admin berakhir karena timeout.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', '2026-10-09 01:20:59'),
(3, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', '2026-10-09 01:27:57'),
(4, 1, 'session_expired', 'admin_user', '1', 'Sesi admin berakhir karena timeout.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', '2026-10-12 02:50:55'),
(5, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-19 01:22:36'),
(6, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-20 03:01:31'),
(7, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.100.74', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-20 04:22:32'),
(8, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.100.74', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-20 04:58:57'),
(9, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.100.74', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-20 07:39:21'),
(10, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.100.74', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-20 07:53:31'),
(11, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-21 01:12:55'),
(12, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-21 04:41:45'),
(13, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-21 06:26:43'),
(14, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-22 01:21:41'),
(15, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-22 04:32:20'),
(16, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-22 04:33:06'),
(17, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-22 06:08:18'),
(18, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-22 08:05:12'),
(19, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-23 01:37:35'),
(20, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-23 02:23:32'),
(21, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-23 02:34:54'),
(22, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-23 03:48:38'),
(23, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-23 06:03:58'),
(24, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-23 06:09:59'),
(25, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36 Edg/155.0.0.0', '2026-10-23 06:12:16'),
(26, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.255', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36 Edg/155.0.0.0', '2026-10-23 06:17:52'),
(27, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.100.29', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-10-28 03:27:01'),
(28, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.100.29', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-10-30 02:20:23'),
(29, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.100.29', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-10-30 06:47:52'),
(30, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.100.29', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-10-31 06:14:40'),
(31, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.100.29', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-10-31 07:57:19'),
(32, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.83', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-11-03 01:27:10'),
(33, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.83', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-03 06:19:59'),
(34, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.83', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-11-03 06:31:31'),
(35, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.83', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '2026-11-05 01:32:48'),
(36, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.101', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-17 01:16:32'),
(37, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.101', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-18 06:39:19'),
(38, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.101', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-18 09:42:46'),
(39, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-19 04:39:00'),
(40, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 02:41:01'),
(41, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-20 06:58:57'),
(42, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-21 02:41:57'),
(43, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-23 01:15:54'),
(44, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-23 03:03:55'),
(45, 1, 'ecommerce_integrations_updated', 'ecommerce_settings', NULL, 'Pengaturan kredensial SAP/Xendit diperbarui.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-24 04:32:55'),
(46, 1, 'ecommerce_integrations_updated', 'ecommerce_settings', NULL, 'Pengaturan kredensial SAP/Xendit diperbarui.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-24 04:35:53'),
(47, 1, 'ecommerce_sap_sync_failed', 'sap_sync', NULL, 'Gagal mengambil products SAP (HTTP 0): Failed to connect to 103.18.133.223 port 80: Connection refused', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-24 04:37:16'),
(48, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-24 07:33:31'),
(49, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-24 07:42:57'),
(50, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-24 08:31:20'),
(51, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-24 10:13:31'),
(52, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.220', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-25 02:29:42'),
(53, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.97.49', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-11-27 06:48:41'),
(54, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.97.49', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', '2026-12-01 03:24:36'),
(55, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '202.65.239.141', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-12-03 01:34:13'),
(56, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.87', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 04:52:31'),
(57, 1, 'admin_user_created', 'admin_user', '2', 'Akun admin baru dibuat.', '182.10.99.87', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 04:53:55'),
(58, 1, 'logout', 'admin_user', '1', 'Logout admin.', '182.10.99.87', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 04:54:38'),
(59, 2, 'login_success', 'admin_user', '2', 'Login admin berhasil.', '182.10.99.87', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 04:55:14'),
(60, 2, 'login_success', 'admin_user', '2', 'Login admin berhasil.', '182.10.99.87', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-03 06:14:07'),
(61, 2, 'login_success', 'admin_user', '2', 'Login admin berhasil.', '182.10.99.87', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-04 10:20:40'),
(62, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.99.87', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-05 04:54:33'),
(63, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 03:16:15'),
(64, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 07:07:02'),
(65, 1, 'admin_user_created', 'admin_user', '3', 'Akun admin baru dibuat.', '182.10.98.131', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 08:24:17'),
(66, 3, 'login_success', 'admin_user', '3', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 08:24:32'),
(67, 3, 'login_success', 'admin_user', '3', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 08:25:44'),
(68, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 08:26:58'),
(69, 1, 'logout', 'admin_user', '1', 'Logout admin.', '182.10.98.131', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 08:27:28'),
(70, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 08:28:13'),
(71, 1, 'logout', 'admin_user', '1', 'Logout admin.', '182.10.98.131', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 08:28:45'),
(72, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 08:52:52'),
(73, 1, 'logout', 'admin_user', '1', 'Logout admin.', '182.10.98.131', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 09:15:52'),
(74, 1, 'login_success', 'admin_user', '1', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-10 09:16:04'),
(75, 3, 'login_success', 'admin_user', '3', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-11 04:15:52'),
(76, 3, 'login_success', 'admin_user', '3', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-11 06:51:10'),
(77, 3, 'login_success', 'admin_user', '3', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-11 10:08:55'),
(78, 3, 'login_success', 'admin_user', '3', 'Login admin berhasil.', '182.10.98.131', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-14 02:36:01');

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin_login_attempts`
--

CREATE TABLE `admin_login_attempts` (
  `id` int(10) UNSIGNED NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `username` varchar(100) NOT NULL DEFAULT '',
  `attempt_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `window_started_at` datetime NOT NULL,
  `blocked_until` datetime DEFAULT NULL,
  `last_attempt_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `password_changed_at` datetime DEFAULT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `role` enum('superadmin','admin','editor','seller') NOT NULL DEFAULT 'admin',
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `last_login` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`, `password_changed_at`, `full_name`, `email`, `role`, `status`, `last_login`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2y$10$hbZhYuqLehjrhog.6QrFYeBwnEUhx/YSTe5XFkB2oRIhPdDow2Eoi', NULL, 'Administrator', 'admin@starpartsmotor.com', 'superadmin', 1, '2026-12-10 09:16:04', '2026-10-05 04:21:39', '2026-12-10 09:16:04'),
(2, 'adminseller', '$2y$10$Gk7iFvm7ic15L9Un6KLgh.MR9/K.gBCVROjnJtiDt1vRTBMJyajAq', '2026-12-03 04:53:55', 'celler center', 'adminseller@starpartsmotor.com', 'seller', 1, '2026-12-04 10:20:40', '2026-12-03 04:53:55', '2026-12-04 10:20:40'),
(3, 'hrspm', '$2y$10$nf6.AUrpWNvKhd0AYwPy4On1NuuKza4GCC0nndxRTb6jUh..Mpod6', '2026-12-10 08:24:17', 'Ibu Ervia', 'hrspm@gmail.com', 'admin', 1, '2026-12-14 02:36:01', '2026-12-10 08:24:17', '2026-12-14 02:36:01');

-- --------------------------------------------------------

--
-- Struktur dari tabel `banners`
--

CREATE TABLE `banners` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `subtitle` text DEFAULT NULL,
  `button_text` varchar(100) DEFAULT NULL,
  `button_url` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `image_alt` varchar(255) DEFAULT NULL,
  `video` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `placement` varchar(20) NOT NULL DEFAULT 'home',
  `banner_mode` varchar(20) NOT NULL DEFAULT 'interactive',
  `bundle_id` bigint(20) UNSIGNED DEFAULT NULL,
  `image_link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `banners`
--

INSERT INTO `banners` (`id`, `title`, `subtitle`, `button_text`, `button_url`, `image`, `image_alt`, `video`, `sort_order`, `is_active`, `created_at`, `updated_at`, `placement`, `banner_mode`, `bundle_id`, `image_link`) VALUES
(1, '[DEMO] Banner Hero Shop Now Paket Hemat', 'Contoh banner interaktif yang mengarah langsung ke paket bundling demo.', 'Shop Now', NULL, 'uploads/banners/6a27d92d35c55-copy_20261119135118_a2fb5f4a.jpg', 'Banner promosi FDR Starparts untuk demo Phase 24', NULL, -1000, 0, '2026-12-03 06:05:34', '2026-12-03 07:37:40', 'home', 'interactive', 2, NULL),
(2, '[DEMO] Banner Etalase FDR', 'Contoh banner promosi kedua yang dapat diklik untuk membuka etalase FDR.', 'Lihat Etalase', NULL, 'uploads/banners/2.png', 'Banner promosi ban FDR Blaze MP Tourer', NULL, -1000, 0, '2026-12-03 06:05:34', '2026-12-03 07:37:40', 'home_secondary', 'non_interactive', NULL, 'collection.php?slug=demo-phase24-genzi-ring-14'),
(3, '[DEMO] Banner Etalase Velogrip', 'Contoh banner non-interaktif yang seluruh gambarnya dapat diklik.', 'Lihat Etalase', NULL, 'uploads/banners/4.png', 'Banner promosi ban FDR Velogrip', NULL, -990, 0, '2026-12-03 06:05:34', '2026-12-03 07:37:40', 'home_secondary', 'non_interactive', NULL, 'collection.php?slug=demo-phase24-velogrip-ring-12'),
(4, 'TEMUKAN BAN FDR UNTUK HONDA SCOOPY', 'Pilihan ban FDR yang sesuai untuk Honda Scoopy. Kualitas FDR, performa maksimal.', 'Belanja Sekarang', 'rekomendasi-ban.php', 'uploads/banners/starparts-hero-scoopy.webp', 'Promo ban FDR untuk Honda Scoopy dengan foto motor dan ban FDR', NULL, 1, 1, '2026-12-03 07:37:40', '2026-12-03 07:37:40', 'home', 'interactive', NULL, NULL),
(5, 'TEMUKAN BAN FDR UNTUK YAMAHA NMAX', 'Pilihan ban FDR untuk perjalanan harian dan touring bersama Yamaha NMAX.', 'Belanja Sekarang', 'rekomendasi-ban.php', 'uploads/banners/starparts-hero-nmax.webp', 'Promo ban FDR untuk Yamaha NMAX dengan foto motor dan ban FDR', NULL, 2, 1, '2026-12-03 07:37:40', '2026-12-03 07:37:40', 'home', 'interactive', NULL, NULL),
(6, 'TEMUKAN BAN FDR UNTUK HONDA BEAT', 'Pilihan ban FDR untuk kenyamanan dan performa harian Honda Beat.', 'Belanja Sekarang', 'rekomendasi-ban.php', 'uploads/banners/starparts-hero-beat.webp', 'Promo ban FDR untuk Honda Beat dengan foto motor dan ban FDR', NULL, 3, 1, '2026-12-03 07:37:40', '2026-12-03 07:37:40', 'home', 'interactive', NULL, NULL),
(7, 'Promo & Paket Hemat Starparts Motor', 'Ban FDR pilihan dan lampu OSRAM dalam promo spesial. Lihat penawaran dan paket hemat Starparts.', 'Belanja Sekarang', 'products.php', 'uploads/banners/starparts-promo-hemat-bundling.webp', 'Banner promo paket hemat Starparts Motor, produk ban FDR dan lampu OSRAM', NULL, 1, 1, '2026-12-03 07:37:40', '2026-12-03 07:37:40', 'home_secondary', 'non_interactive', NULL, 'products.php');

-- --------------------------------------------------------

--
-- Struktur dari tabel `brands`
--

CREATE TABLE `brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `website_url` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `brands`
--

INSERT INTO `brands` (`id`, `name`, `description`, `logo`, `website_url`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'FDR', 'Ban motor berkualitas untuk berbagai kebutuhan berkendara.', NULL, NULL, 1, 1, '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(2, 'OSRAM', 'Solusi pencahayaan kendaraan.', NULL, NULL, 2, 1, '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(3, 'TAYORI', 'Produk otomotif dan sparepart.', NULL, NULL, 3, 1, '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(4, 'RAKUDA', 'Produk baterai dan kebutuhan kendaraan.', NULL, NULL, 4, 1, '2026-10-05 04:21:40', '2026-10-05 04:21:40');

-- --------------------------------------------------------

--
-- Struktur dari tabel `career_jobs`
--

CREATE TABLE `career_jobs` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `poster` varchar(255) DEFAULT NULL,
  `excerpt` text DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `application_url` varchar(500) DEFAULT NULL,
  `application_label` varchar(100) NOT NULL DEFAULT 'Lamar Sekarang',
  `status` enum('draft','published') NOT NULL DEFAULT 'draft',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `published_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `career_jobs`
--

INSERT INTO `career_jobs` (`id`, `title`, `slug`, `poster`, `excerpt`, `description`, `application_url`, `application_label`, `status`, `sort_order`, `published_at`, `created_at`, `updated_at`) VALUES
(4, 'SALESMAN', 'salesman', 'uploads/careers/salesman_20261211135220_9557b69f.jpg', 'Salesman Area Jawa Barat', '<p>Kualifikasi :&nbsp;<br>1. Pria, usia maks 30 tahun<br>2. ⁠Pengalaman min 2 tahun sebagai Salesman (diutamakan di industri sparepart motor / otomotif)<br>3. ⁠Komunikatif &amp; Pandai bernegosiasi<br>4. ⁠Mampun membangun &amp; menjaga relasi jangka panjang dengan Customer<br>5. ⁠Bersedia ditempatkan di seluruh area Jawa Barat</p>\r\n<p>Tanggung Jawab :<br>1. Melakukan penjualan kepada customer, serta mencapai target yang ditetapkan<br>2. ⁠Memberikan penawaran dan melakukan negosiasi kepada customer<br>3. ⁠Menjaga relasi hubungan dengan customer</p>\r\n<p>Benefit : Gaji kompetitif, Insentif, Tunjangan (BPJS)</p>', 'https://forms.gle/sta7Exe7xunQWSgT7', 'Lamar Sekarang', 'published', 1, '2026-12-04 01:25:03', '2026-12-04 01:20:38', '2026-12-11 06:52:21'),
(5, 'TELEMARKETING', 'telemarketing', 'uploads/careers/telemarketing_20261211135434_b2d3ef48.jpg', 'Grow with us as TELEMARKETING', '<p class=\"query-text-line ng-star-inserted\" dir=\"auto\"><span class=\"ng-star-inserted\">Kualifikasi :</span></p>\r\n<ol class=\"query-numbered-list ng-star-inserted\" dir=\"auto\">\r\n<li class=\"query-numbered-item ng-star-inserted\" dir=\"auto\"><span class=\"ng-star-inserted\">Berpengalaman 1 tahun sebagai Telemarketing, lebih disukai jika pernah bekerja di perusahaan sparepart motor</span></li>\r\n<li class=\"query-numbered-item ng-star-inserted\" dir=\"auto\"><span class=\"ng-star-inserted\">Mampu berkomunikasi secara verbal dan tertulis dengan jelas, sopan, dan persuasif, serta kuat dalam negosiasi.</span></li>\r\n<li class=\"query-numbered-item ng-star-inserted\" dir=\"auto\"><span class=\"ng-star-inserted\">Terbiasa bekerja dengan target penjualan serta tahan terhadap tekanan.</span></li>\r\n<li class=\"query-numbered-item ng-star-inserted\" dir=\"auto\"><span class=\"ng-star-inserted\">Cekatan dalam mengoperasikan komputer, smartphone, dan aplikasi chat/komunikasi untuk menghubungi prospek atau bengkel.<br></span></li>\r\n</ol>', 'https://forms.gle/sta7Exe7xunQWSgT7', 'Lamar Sekarang', 'published', 2, '2026-12-06 09:23:33', '2026-12-06 02:23:33', '2026-12-11 06:54:34'),
(6, 'SALES MANAGER', 'sales-manager', 'uploads/careers/gemini-generated-image-7u5cbb7u5cbb7u5c_20261206093711_8d1a6765.jpeg', 'let\'s join with us as \"SALES MANAGER\"', '<p>Kualifikasi :<br>1.⁠ ⁠⁠⁠Memiliki pengalaman sebagai Sales Manager di industri sparepart motor selama 3 tahun.<br>2.⁠ ⁠⁠ Dapat menetukan strategi bisnis serta menyusun kegiatan penjualan.<br>3.⁠ ⁠⁠Membuka peluang baru serta membaca pergerakan penjualan.<br>4.⁠ ⁠⁠Melakukan negosiasi yang persuasif.<br>5.⁠ ⁠⁠Memiliki kemampuan komunikasi dan kepemimpinan yang baik.<br><br>Tanggung Jawab :<br>1. Melakukan penjualan kepada bengkel dan toko-toko.<br>2. Memenuhi target penjualan yang sudah ditetapkan.<br>3. Menentukan strategi penjualan dan mengarahkan tim untuk dapat melakukannya.<br>4. Mengevaluasi hasil penjulan dan proses kerja yang dilakukan oleh tim dalam melakukan penjualan.</p>', 'https://forms.gle/sta7Exe7xunQWSgT7', 'Lamar Sekarang', 'draft', 3, NULL, '2026-12-06 02:37:12', '2026-12-09 10:14:23'),
(7, 'Admin Online', 'admin-online', 'uploads/careers/03-admin-online_20261211140431_46abee61.jpg', 'aktif live streaming untuk penjualan', '<p>Kualifikasi :<br>1.⁠ ⁠Berpengalaman sebagai Host Live Streaming di Shopee dan TikTok selama 1 tahun<br>2.⁠ ⁠⁠Dapat mempelajari fungsi dan kelebihan produk secara cepat<br>3.⁠ ⁠⁠Komunikatif dan persuasif dalam memberikan penawaran<br>4.⁠ ⁠⁠Memiliki ketelitian yang baik dalam mengurus pesanan di marketplace, membalas chat pelanggan, serta mengunggah katalog &amp; promosi barang<br><br>Tanggung Jawab :<br>1. Menjelaskan mengenai fungsi dan kelebihan produk yang dipasarkan melalui <em>live streaming&nbsp;</em>Shopee dan TikTok<br>2. Mengelola pesanan serta melayani customer di <em>marketplace<br></em>3. Mencatat transaksi, memantau ketersediaan stock, sampai menyusun laporan pembelian</p>', 'https://forms.gle/sta7Exe7xunQWSgT7', 'Lamar Sekarang', 'published', 4, '2026-12-09 10:31:17', '2026-12-09 10:31:07', '2026-12-11 07:04:32'),
(8, 'Supervisor Group Customer', 'supervisor-group-customer', 'uploads/careers/04-supervisor-gc_20261211140646_213ba8aa.jpg', '', '<p>Kualifikasi :<br>1. ⁠Berpengalaman min 2 tahun sebagai bagian penjualan grup / manajemen account grup (group customer) yang bekerja di industri sparepart / otomotif motor.</p>\r\n<p>2.⁠ ⁠⁠Menguasai jenis-jenis fast/slow moving sparepart motor, musim permintaan, serta dinamika persaingan harga.</p>\r\n<p>3.⁠ ⁠⁠Kemampuan komunikasi yang baik, negosiasi dan persuasif.</p>\r\n<p>4.⁠ ⁠⁠ Dapat membaca tren order, repeat order, dan performa tiap akun untuk menyusun rencana kerja yang diperlukan.<br><br>Tanggung Jawab :</p>\r\n<ol>\r\n<li>Membina hubungan jangka panjang dengan grup toko sparepart atau jaringan bengkel motor utama serta mempertahankan tingkat kepuasan mereka.</li>\r\n<li>Mengidentifikasi peluang pasar baru, memperluas penetrasi produk sparepart di segmen grup pelanggan, dan mengelola <em class=\"zhvwWe\" data-sfc-cp=\"\" data-sfc-root=\"c\">sales pipeline<!--TgQPHd||||[]--></em>.</li>\r\n<li>Membagi tugas, menetapkan target, memantau pencapaian harian/bulanan, serta melakukan <em class=\"zhvwWe\" data-sfc-cp=\"\" data-sfc-root=\"c\">coaching<!--TgQPHd||||[]--></em> dan evaluasi kinerja <em class=\"zhvwWe\" data-sfc-cp=\"\" data-sfc-root=\"c\">coaching<!--TgQPHd||||[]--></em> dan evaluasi kinerja tim di lapangan.</li>\r\n<li>Menangani negosiasi harga, skema diskon, termin pembayaran, atau program promo grup sesuai kebijakan perusahaan.</li>\r\n<li>Menjembatani kebutuhan pelanggan grup agar ketersediaan stok dan pengiriman berjalan lancar.</li>\r\n</ol>', 'https://forms.gle/sta7Exe7xunQWSgT7', 'Lamar Sekarang', 'published', 5, '2026-12-10 15:38:00', '2026-12-10 08:38:00', '2026-12-11 07:06:46'),
(9, 'Mekanik', 'mekanik', 'uploads/careers/05-mekanik_20261211142249_df6189f7.jpg', 'Bergabung bersama kami untuk menjadi Mekanik Profesional', '<p>Tanggung Jawab :<br>1. Memeriksa kondisi motor dan membantu mengidentifkasi suku cadang yang sesuai dengan tipe motor.<br>2. Melakukan perawatan berkala, penggantian suku cadang, serta melakukan perbaikan sesuai dengan standar prosedur.<br>3. Mencatat penggunaan suku cadang&nbsp; dan hasil service, serta membuat laporan agar persediaan stok barang dan alur kinerja tetap sesuai prosedur.<br>4. Memastikan kelengkapan <em>tools</em> dan alat pelindung diri, serta membersihkan peralatan dan area kinerja setiap hari.<br><br>Kualifikasi :<br>1. Berpengalaman 1 tahun di bengkel resmi / bengkel umum.<br>2.⁠ ⁠⁠Mampu melakukan perawatan berkala, menguasai spesifikasi &amp; kompabilitas jenis suku cadang, terbiasa menggunakan peralatan bengkel standar.<br>3.⁠ ⁠⁠Mampu mendiagnosis masalah pada motor pelanggan dengan cepat serta merekomendasikan penggantian sparepart yang tepat.<br>4.⁠ ⁠⁠Mampu menjelaskan kondisi motor serta fungsi suku cadang.<br>5.⁠ ⁠⁠Bekerja secara rapi, jujur dan teliti.</p>', 'https://forms.gle/sta7Exe7xunQWSgT7', 'Lamar Sekarang', 'published', 6, '2026-12-11 07:23:14', '2026-12-11 07:22:50', '2026-12-11 07:23:14'),
(10, 'Driver SIM B', 'driver-sim-b', 'uploads/careers/06-driver-sim-b_20261214093949_59efc392.jpg', 'untuk area Jawa Barat', '<p>Kualifikasi :<br>1.⁠ ⁠Wajib memiliki SIM B.<br>2.⁠ ⁠⁠Menguasai rute seluruh Jawa Barat dan target waktu pengiriman.<br>3.⁠ ⁠⁠Jujur, disiplin, dan tanggung jawab terhadap barang serta kendaraan.<br><br>Tanggung Jawab :<br>1. Mengantarkan barang ke seluruh area Jawa Barat.<br>2. Menjaga kebersihan dan merawat kendaraan.</p>', 'https://forms.gle/sta7Exe7xunQWSgT7', 'Lamar Sekarang', 'published', 7, '2026-12-14 09:39:49', '2026-12-14 02:39:49', '2026-12-14 02:39:49');

-- --------------------------------------------------------

--
-- Struktur dari tabel `catalog_banners`
--

CREATE TABLE `catalog_banners` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL DEFAULT '',
  `image` varchar(255) NOT NULL,
  `image_alt` varchar(255) DEFAULT NULL,
  `link_url` varchar(500) NOT NULL DEFAULT '',
  `target` varchar(20) NOT NULL DEFAULT '_blank',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `catalog_banners`
--

INSERT INTO `catalog_banners` (`id`, `title`, `image`, `image_alt`, `link_url`, `target`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Katalog FDR 2026', 'uploads/general/katalog-fdr-2026-preview.webp', 'Pratinjau materi katalog FDR 2026', 'uploads/general/katalog-fdr-2026.pdf', '_blank', 1, 1, '2026-11-19 09:00:24', '2026-11-19 09:00:24');

-- --------------------------------------------------------

--
-- Struktur dari tabel `company_stats`
--

CREATE TABLE `company_stats` (
  `id` int(10) UNSIGNED NOT NULL,
  `number_value` varchar(50) NOT NULL,
  `label` varchar(150) NOT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `company_stats`
--

INSERT INTO `company_stats` (`id`, `number_value`, `label`, `icon`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, '20+', 'Tahun Pengalaman', 'fa-calendar', 1, 1, '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(2, '1000+', 'Mitra Bisnis', 'fa-users', 2, 1, '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(3, '100+', 'Produk', 'fa-box', 3, 1, '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(4, 'Jawa Barat', 'Area Distribusi', 'fa-map-marker-alt', 4, 1, '2026-10-05 04:21:40', '2026-10-05 04:21:40');

-- --------------------------------------------------------

--
-- Struktur dari tabel `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `company` varchar(200) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `status` enum('new','read','replied','closed') NOT NULL DEFAULT 'new',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `company`, `email`, `phone`, `subject`, `message`, `status`, `created_at`, `updated_at`) VALUES
(1, 'IT SPM', 'Starparts', 'itstarparts@gmail.com', '083844973128', 'Kerja Sama', 'Hallo ini adalah test masuk ke email startpart di website', 'new', '2026-10-23 02:21:43', '2026-10-23 02:21:43'),
(2, 'tes', 'testes', 'it.starpartsmotor@gmail.com', '082130539360', 'Menjadi Mitra', 'tes tes tes halo?', 'new', '2026-10-23 06:51:34', '2026-10-23 06:51:34'),
(3, 'budi setiyadi', 'PT Bakom Metal Industri', 'bsetiyadi@bakom-metal.co.id', '0811951272', 'Kerja Sama', 'Selamat Siang, salam sejahtera\r\nPerkenalkan saya Budi Setiyadi dari PT BAKOM metal Industri produsen Piston sepeda motor NAsional  dengan mutu setara Genuine parts . Parts kami pada saat ini didistribusikan ke customer menggunakan merek customer kami. Kami bermaksud menjalin kerjasama dengan PT Star Parts Motor dalam upaya pendistribusian dan Penjualan piston sepeda motor di area Jawa Barat.Untuk maksud tersebut akan saya kirimkan company profile kami kpd bapak/ibu melalui email bapak /ibu. atau Bapak Ibu bisa melihat ke website kami : www.bakom-metal.co.id\r\nTerima kasih atas perhatian dan pertimbangannya , kami menanti kabar baik dari Bpk Ibu pimpinan PT STAR PARTS MOTOR\r\n\r\nSalam\r\nBudi Setiyadi\r\nbsetiyadi@bakom-metal.co.id', 'new', '2026-11-05 08:44:46', '2026-11-05 08:44:46'),
(4, 'Daniel Semly', 'Semly.ai', 'daniel@trysemly.com', '+48533068962', 'Report results for Starpartsmotor recommendations in ChatGPT', 'Hello,\n\nWe checked at Semly what answers ChatGPT gives to questions related to your industry. Starpartsmotor does appear in AI answers, but competitors are recommended more often. This means that each such query is a potential customer you may lose to the competition.\n\nThe full report on Starpartsmotor\'s visibility in ChatGPT can be checked free of charge. Just provide your domain and country:\nhttps://report.semly.ai/\n\nIf you have 20 minutes for a short online call, I will show you examples and explain how to improve it.\n\nBest regards,\nDaniel, GEO Expert', 'new', '2026-11-11 19:38:32', '2026-11-11 19:38:32'),
(5, 'Francesca Penn', 'Francesca Penn', 'penn.francesca@gmail.com', '6258727378', 'Pertanyaan dari Website', 'Hi there,\r\n\r\nNot sure who on your team handles Google Ads — could you point me to the right person?\r\n\r\nMy name is Ivan. I specialize in Google Ads and Google Ad Grants (and I share paid-ad strategies on YouTube).\r\n\r\nI visited your website: https://starpartsmotor.com/distributor-ban-motor-fdr-bandung-jawa-barat-7/ and we are seeing that you guys are currently running Google Ads or have tried in the past.\r\n\r\nIf you guys want, we could help you save a lot of money for a lifetime on the Google Ad Grants account that has a $10K/month free ad spend credit (provided and paid by Google Ads each month), meaning that you don\'t have to spend a dime each month to get free quality leads and sales.\r\n\r\nWith our expertise on Google Ads, we can also help you set up successful ad campaigns, manage and optimize them to get you more customers/clients.\r\n\r\nIf you have any questions/concerns private email me: support@AdGrantsLab.com or USA text only (don’t call I won’t answer): +1347-292-782 (sorry, but we only responding questions via email to INTERNATIONAL people meaning no text messages).\r\n\r\nIf you’re not the right contact, please forward this or let me know who I should contact. Thanks for your time — I appreciate it.\r\n\r\n\r\nI hope I hear back from you.\r\n\r\nBest regards,\r\n\r\nIvan Ramirez\r\nAd Grants Lab\r\n\r\n\r\nP.S. $10,000 Month in Free Credit for Google Ads - Social Proof Videos: http://AdGrantsLab2026.shop \r\n\r\nIf you would like to opt-out of communication with us, visit: https://bit.ly/website opt out', 'new', '2026-11-14 17:58:07', '2026-11-14 17:58:07'),
(6, 'Rafli Aditya', 'gaada', 'rafliaditya20@gmail.com', '087895516979', 'gaada sih', 'gaada juga', 'new', '2026-11-17 01:15:50', '2026-11-17 01:15:50'),
(7, 'Robertric', 'google', 'alan-baker424245242@gmx.com', '84311211783', 'Afjefjwkdjwfhwwjirwjfwjf fejwlkdwkjrerwkrwirej kwijifej', 'Gfihudwgfyehjwowjifwhu fuehiqokewwfueiweqijwihrwu ifwiqdjwrhwijwijwirhwu starpartsmotor.com', 'new', '2026-11-17 15:53:43', '2026-11-17 15:53:43'),
(8, 'Daniel Semly', 'Semly.ai', 'daniel@trysemly.com', '+48533068962', 'Following up: Starpartsmotor in ChatGPT', 'Hello,\n\nA week ago I sent you a note about the ChatGPT visibility report for Starpartsmotor. I am following up in case it got lost.\n\nIn short: in AI answers for your industry, competitors are still recommended more often than Starpartsmotor. You can check the full report free of charge — just enter the domain and country:\nhttps://report.semly.ai/\n\nIf it is useful, I can walk you through it in 20 minutes and show what actually improves the results. Just reply with a date that suits you.\n\nBest regards,\nDaniel, GEO Expert', 'new', '2026-11-19 11:04:00', '2026-11-19 11:04:00'),
(9, 'Cecilia', 'dai', 'ceciliadai198@gmail.com', '86 175 76055738', 'Pertanyaan dari Website', 'Dear Star Parts Motor Team,\r\n\r\nMy name is Cecilia from Guangzhou Zhicheng Import & Export Co., Ltd. We are the Global General Agent for CWORKS, an aftermarket parts brand developed by Toyota Tsusho, a member of the Toyota Group.\r\n\r\nI am reaching out because we are looking for a reliable distribution partner in Indonesia, and we would be very interested in exploring this opportunity with your company.\r\n\r\nCWORKS is positioned in the mid-to-high-end market, offering excellent quality and strict quality control backed by Toyota Tsusho\'s expertise.\r\n\r\nThrough my communication with Indonesian customers, I have noticed that many of them are interested in CWORKS products. However, as CWORKS focuses on quality rather than competing solely on low prices, its pricing can be challenging in the price-sensitive Southeast Asian market.\r\n\r\nWe previously had a distributor in Indonesia, but that partnership has now ended. We are therefore looking for a new partner who understands the local market and can help us develop the brand.\r\n\r\nI also have a close personal relationship with the General Manager of MST in Indonesia, which has given me valuable opportunities to understand the local motorcycle parts market and customer expectations.\r\n\r\nOur goal is not simply to sell products, but to build a long-term distribution network so that more Indonesian customers can access genuine CWORKS products.\r\n\r\nWe believe Star Parts Motor could be a potential partner in achieving this goal.\r\n\r\nWould your company be interested in discussing the possibility of becoming a CWORKS distributor in Indonesia?\r\n\r\nI would be happy to share our product catalog and discuss potential cooperation.\r\n\r\nLooking forward to your reply.\r\n\r\nBest regards,\r\nCecilia\r\nSales Representative\r\nGuangzhou Zhicheng Import & Export Co., Ltd.', 'new', '2026-11-23 02:03:12', '2026-11-23 02:03:12'),
(10, 'LeonarddaW', 'google', 'ingeiiv7braun@mail.com', '87559831747', 'Mnfuhfiejfuwduqwdhuwdwuhdu huwfqwuhfbqwihqwife', 'Jfeuwgduwefhw fuhefyugewfhqwyfuewu uwqduiqwhfqefhwduhwfe uwhidwdfefue starpartsmotor.com', 'new', '2026-11-25 12:03:50', '2026-11-25 12:03:50'),
(11, 'Daniel Semly', 'Semly.ai', 'daniel@trysemly.com', '+48533068962', 'Starpartsmotor visibility in ChatGPT', 'Hello,\n\nI am returning to the topic of Starpartsmotor visibility in ChatGPT, which I wrote about in my previous messages.\n\nThe key point: AI models recommend companies that are clearly described online. That means a dedicated page describing the service, presence in industry directories, and reviews that include the company name. When this information is missing, competitors appear in the answers more often, even smaller ones.\n\nThe report with results for your domain is free of charge. Just enter the domain and country:\nhttps://report.semly.ai/\n\nIf you would like to discuss the results in a short call, I am happy to point out where to start. Simply reply with a convenient date.\n\nBest regards,\nDaniel, GEO Expert', 'new', '2026-11-26 14:11:46', '2026-11-26 14:11:46');

-- --------------------------------------------------------

--
-- Struktur dari tabel `fdr_product_details`
--

CREATE TABLE `fdr_product_details` (
  `product_id` int(11) NOT NULL,
  `tire_type` enum('inner','tubetype','tubeless','other') NOT NULL DEFAULT 'other',
  `listing_description` text DEFAULT NULL,
  `hero_description` text DEFAULT NULL,
  `benefits_text` mediumtext DEFAULT NULL,
  `sizes_text` mediumtext DEFAULT NULL,
  `performance_text` mediumtext DEFAULT NULL,
  `technologies_text` mediumtext DEFAULT NULL,
  `logo_path` varchar(255) DEFAULT 'uploads/general/fdr-tire-logo-red.png',
  `virtual_tire_url` varchar(500) DEFAULT 'https://bengkelku.online',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `fdr_product_details`
--

INSERT INTO `fdr_product_details` (`product_id`, `tire_type`, `listing_description`, `hero_description`, `benefits_text`, `sizes_text`, `performance_text`, `technologies_text`, `logo_path`, `virtual_tire_url`, `updated_at`) VALUES
(1, 'tubetype', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(2, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(3, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(4, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(5, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(6, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(7, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(8, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(9, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(10, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(11, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(12, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(13, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(14, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(15, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(16, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(17, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(18, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(19, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(20, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(21, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(22, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(23, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(24, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(25, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(26, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(27, 'other', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49'),
(28, 'inner', NULL, NULL, NULL, NULL, NULL, NULL, 'uploads/general/fdr-tire-logo-red.png', 'https://bengkelku.online', '2026-10-20 02:58:49');

-- --------------------------------------------------------

--
-- Struktur dari tabel `locations`
--

CREATE TABLE `locations` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `address` text NOT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `maps_url` varchar(500) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `locations`
--

INSERT INTO `locations` (`id`, `name`, `address`, `phone`, `latitude`, `longitude`, `maps_url`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Kantor PT Starparts Motor', 'Jl. Soekarno-Hatta No.159, Babakan Ciparay, Kec. Babakan Ciparay, Kota Bandung, Jawa Barat 40223', '081111288889', -6.9389364, 107.5811605, 'https://maps.app.goo.gl/eQotp7DvK8Q4Pqko8', 0, 1, '2026-10-20 07:56:32', '2026-10-20 07:56:32');

-- --------------------------------------------------------

--
-- Struktur dari tabel `media`
--

CREATE TABLE `media` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `alt_text` varchar(500) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_type` varchar(100) DEFAULT NULL,
  `mime_type` varchar(150) DEFAULT NULL,
  `file_size` bigint(20) UNSIGNED DEFAULT 0,
  `image_width` int(10) UNSIGNED DEFAULT NULL,
  `image_height` int(10) UNSIGNED DEFAULT NULL,
  `uploaded_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `media`
--

INSERT INTO `media` (`id`, `title`, `alt_text`, `file_name`, `file_path`, `file_type`, `mime_type`, `file_size`, `image_width`, `image_height`, `uploaded_by`, `created_at`) VALUES
(1, 'berita osram', NULL, 'berita-osram-20261103142403-93ca22fe.webp', 'uploads/posts/berita-osram-20261103142403-93ca22fe.webp', 'image', 'image/webp', 111540, 1080, 1350, 1, '2026-11-03 07:24:03'),
(2, 'images', 'Logo FDR - Merek Ban Sepeda Motor Indonesia', 'images-20261117085207-e6783aec.png', 'uploads/images/images-20261117085207-e6783aec.png', 'image', 'image/png', 4200, 447, 447, 1, '2026-11-17 01:52:07'),
(3, 'osram apa', NULL, 'lampu-motor-osram-original-62327als-3535w-12v-ba20d10xbli-1-apac-removebg-preview-20261121113922-2ce4aee3.png', 'uploads/images/lampu-motor-osram-original-62327als-3535w-12v-ba20d10xbli-1-apac-removebg-preview-20261121113922-2ce4aee3.png', 'image', 'image/png', 231306, 500, 500, 1, '2026-11-21 04:39:22'),
(4, 'Pelumas Grease Rotary CG 303 Grease Chassis Tipe Calcium NLGI 3 B removebg preview', NULL, 'pelumas-grease-rotary-cg-303-grease-chassis-tipe-calcium-nlgi-3-b-removebg-preview-20261121114542-02e87ee0.png', 'uploads/images/pelumas-grease-rotary-cg-303-grease-chassis-tipe-calcium-nlgi-3-b-removebg-preview-20261121114542-02e87ee0.png', 'image', 'image/png', 80122, 300, 300, 1, '2026-11-21 04:45:42'),
(5, 'Pelumas Grease Rotary CG 303 Grease Chassis Tipe Calcium NLGI 3 B removebg preview', NULL, 'beli-rotary-synthetic-lithium-ep-grease-gemuk-litium-merahkuning-tr-removebg-preview-20261121114542-dde0c389.png', 'uploads/images/beli-rotary-synthetic-lithium-ep-grease-gemuk-litium-merahkuning-tr-removebg-preview-20261121114542-dde0c389.png', 'image', 'image/png', 306544, 500, 500, 1, '2026-11-21 04:45:42'),
(6, 'Pelumas Grease Rotary CG 303 Grease Chassis Tipe Calcium NLGI 3 B removebg preview', NULL, 'beli-rotary-lithium-multi-purpose-grease-mp-gemuk-litium-kuning-t-removebg-preview-20261121114542-c763a0d3.png', 'uploads/images/beli-rotary-lithium-multi-purpose-grease-mp-gemuk-litium-kuning-t-removebg-preview-20261121114542-c763a0d3.png', 'image', 'image/png', 288103, 500, 500, 1, '2026-11-21 04:45:42'),
(7, 'Pelumas Grease Rotary CG 303 Grease Chassis Tipe Calcium NLGI 3 B removebg preview', NULL, 'lampu-motor-osram-original-62327als-3535w-12v-ba20d10xbli-1-apac-removebg-preview-20261121114542-32dcada9.png', 'uploads/images/lampu-motor-osram-original-62327als-3535w-12v-ba20d10xbli-1-apac-removebg-preview-20261121114542-32dcada9.png', 'image', 'image/png', 231306, 500, 500, 1, '2026-11-21 04:45:42'),
(8, 'Pelumas Grease Rotary CG 303 Grease Chassis Tipe Calcium NLGI 3 B removebg preview', NULL, 'pt-star-parts-motor-merupakan-distributor-ban-fdr-lampu-osram-2w4w-removebg-preview-20261121114542-a319da16.png', 'uploads/images/pt-star-parts-motor-merupakan-distributor-ban-fdr-lampu-osram-2w4w-removebg-preview-20261121114542-a319da16.png', 'image', 'image/png', 223496, 500, 500, 1, '2026-11-21 04:45:43'),
(9, 'gemini generated video 63bc45ba', NULL, 'gemini-generated-video-63bc45ba-20261121114847-dee60318.mp4', 'uploads/videos/gemini-generated-video-63bc45ba-20261121114847-dee60318.mp4', 'video', 'video/mp4', 8639380, NULL, NULL, 1, '2026-11-21 04:48:47'),
(10, 'whatsapp-image-2026-11-19-at-9-02-31-am_20261121131853_9a0f3cd9', NULL, 'whatsapp-image-2026-11-19-at-9-02-31-am_20261121131853_9a0f3cd9.jpeg', 'uploads/banners/whatsapp-image-2026-11-19-at-9-02-31-am_20261121131853_9a0f3cd9.jpeg', 'image', 'image/jpeg', 354648, 1080, 1350, 1, '2026-11-21 06:18:55'),
(11, 'whatsapp-image-2026-11-19-at-9-02-32-am-1_20261121132637_fea25a9f', NULL, 'whatsapp-image-2026-11-19-at-9-02-32-am-1_20261121132637_fea25a9f.jpeg', 'uploads/banners/whatsapp-image-2026-11-19-at-9-02-32-am-1_20261121132637_fea25a9f.jpeg', 'image', 'image/jpeg', 358572, 1080, 1350, 1, '2026-11-21 06:26:39'),
(12, 'cropped-vector-logo-spm-white_20261123081937_61300636', NULL, 'cropped-vector-logo-spm-white_20261123081937_61300636.png', 'uploads/general/cropped-vector-logo-spm-white_20261123081937_61300636.png', 'image', 'image/png', 309045, 5699, 885, 1, '2026-11-23 01:19:40'),
(13, 'whatsapp-image-2026-11-19-at-9-03-21-am_20261126215628_52ca619c', NULL, 'whatsapp-image-2026-11-19-at-9-03-21-am_20261126215628_52ca619c.jpeg', 'uploads/banners/whatsapp-image-2026-11-19-at-9-03-21-am_20261126215628_52ca619c.jpeg', 'image', 'image/jpeg', 363230, 1080, 1350, 1, '2026-11-26 14:56:28'),
(14, 'whatsapp-image-2026-11-19-at-9-02-31-am_20261126215742_1ef2785f', NULL, 'whatsapp-image-2026-11-19-at-9-02-31-am_20261126215742_1ef2785f.jpeg', 'uploads/banners/whatsapp-image-2026-11-19-at-9-02-31-am_20261126215742_1ef2785f.jpeg', 'image', 'image/jpeg', 354648, 1080, 1350, 1, '2026-11-26 14:57:42'),
(15, 'whatsapp-image-2026-12-04-at-8-12-04-am_20261204082038_cd07ccdf', NULL, 'whatsapp-image-2026-12-04-at-8-12-04-am_20261204082038_cd07ccdf.jpeg', 'uploads/careers/whatsapp-image-2026-12-04-at-8-12-04-am_20261204082038_cd07ccdf.jpeg', 'image', 'image/jpeg', 222577, 768, 1376, 1, '2026-12-04 01:20:38'),
(16, 'gemini-generated-image-2hmovg2hmovg2hmo_20261206092332_556954af', NULL, 'gemini-generated-image-2hmovg2hmovg2hmo_20261206092332_556954af.jpeg', 'uploads/careers/gemini-generated-image-2hmovg2hmovg2hmo_20261206092332_556954af.jpeg', 'image', 'image/jpeg', 750207, 768, 1376, NULL, '2026-12-06 02:23:33'),
(17, 'gemini-generated-image-7u5cbb7u5cbb7u5c_20261206093711_8d1a6765', NULL, 'gemini-generated-image-7u5cbb7u5cbb7u5c_20261206093711_8d1a6765.jpeg', 'uploads/careers/gemini-generated-image-7u5cbb7u5cbb7u5c_20261206093711_8d1a6765.jpeg', 'image', 'image/jpeg', 999064, 896, 1200, NULL, '2026-12-06 02:37:12'),
(18, 'whatsapp-image-2026-12-09-at-16-53-39_20261209173106_c0af13d1', NULL, 'whatsapp-image-2026-12-09-at-16-53-39_20261209173106_c0af13d1.jpeg', 'uploads/careers/whatsapp-image-2026-12-09-at-16-53-39_20261209173106_c0af13d1.jpeg', 'image', 'image/jpeg', 288603, 1024, 1024, NULL, '2026-12-09 10:31:07'),
(19, 'gemini-generated-image-5rjku25rjku25rjk-3_20261210152927_0e06daab', NULL, 'gemini-generated-image-5rjku25rjku25rjk-3_20261210152927_0e06daab.jpeg', 'uploads/careers/gemini-generated-image-5rjku25rjku25rjk-3_20261210152927_0e06daab.jpeg', 'image', 'image/jpeg', 1132801, 864, 1152, 3, '2026-12-10 08:29:28'),
(20, 'whatsapp-image-2026-12-09-at-16-53-39_20261210153026_6bb0462c', NULL, 'whatsapp-image-2026-12-09-at-16-53-39_20261210153026_6bb0462c.jpeg', 'uploads/careers/whatsapp-image-2026-12-09-at-16-53-39_20261210153026_6bb0462c.jpeg', 'image', 'image/jpeg', 288603, 1024, 1024, 3, '2026-12-10 08:30:27'),
(21, 'gemini-generated-image-y87c5wy87c5wy87c_20261210153048_b52620b8', NULL, 'gemini-generated-image-y87c5wy87c5wy87c_20261210153048_b52620b8.jpeg', 'uploads/careers/gemini-generated-image-y87c5wy87c5wy87c_20261210153048_b52620b8.jpeg', 'image', 'image/jpeg', 805639, 864, 1152, 3, '2026-12-10 08:30:49'),
(22, 'untitled-design_20261210153800_9d037bf0', NULL, 'untitled-design_20261210153800_9d037bf0.png', 'uploads/careers/untitled-design_20261210153800_9d037bf0.png', 'image', 'image/png', 906031, 1024, 1024, 3, '2026-12-10 08:38:00'),
(23, 'salesman_20261211135220_9557b69f', NULL, 'salesman_20261211135220_9557b69f.jpg', 'uploads/careers/salesman_20261211135220_9557b69f.jpg', 'image', 'image/jpeg', 210584, 1024, 1024, 3, '2026-12-11 06:52:21'),
(24, 'telemarketing_20261211135434_b2d3ef48', NULL, 'telemarketing_20261211135434_b2d3ef48.jpg', 'uploads/careers/telemarketing_20261211135434_b2d3ef48.jpg', 'image', 'image/jpeg', 177670, 1024, 1024, 3, '2026-12-11 06:54:34'),
(25, '03-admin-online_20261211140431_46abee61', NULL, '03-admin-online_20261211140431_46abee61.jpg', 'uploads/careers/03-admin-online_20261211140431_46abee61.jpg', 'image', 'image/jpeg', 321984, 1254, 1254, 3, '2026-12-11 07:04:32'),
(26, '04-supervisor-gc_20261211140646_213ba8aa', NULL, '04-supervisor-gc_20261211140646_213ba8aa.jpg', 'uploads/careers/04-supervisor-gc_20261211140646_213ba8aa.jpg', 'image', 'image/jpeg', 171074, 1024, 1024, 3, '2026-12-11 07:06:46'),
(27, 'mceclip0_20261211141912_37d5ca7b', NULL, 'mceclip0_20261211141912_37d5ca7b.jpg', 'uploads/careers/mceclip0_20261211141912_37d5ca7b.jpg', 'image', 'image/jpeg', 321984, 1254, 1254, 3, '2026-12-11 07:19:13'),
(28, '05-mekanik_20261211142249_df6189f7', NULL, '05-mekanik_20261211142249_df6189f7.jpg', 'uploads/careers/05-mekanik_20261211142249_df6189f7.jpg', 'image', 'image/jpeg', 210933, 1024, 1024, 3, '2026-12-11 07:22:50'),
(29, '06-driver-sim-b_20261214093949_59efc392', NULL, '06-driver-sim-b_20261214093949_59efc392.jpg', 'uploads/careers/06-driver-sim-b_20261214093949_59efc392.jpg', 'image', 'image/jpeg', 158485, 1024, 1024, 3, '2026-12-14 02:39:49');

-- --------------------------------------------------------

--
-- Struktur dari tabel `menus`
--

CREATE TABLE `menus` (
  `id` int(10) UNSIGNED NOT NULL,
  `parent_id` int(10) UNSIGNED DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `menu_url` varchar(255) DEFAULT NULL,
  `menu_type` enum('url','page','category') NOT NULL DEFAULT 'url',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `target` varchar(20) NOT NULL DEFAULT '_self',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `menus`
--

INSERT INTO `menus` (`id`, `parent_id`, `title`, `slug`, `menu_url`, `menu_type`, `sort_order`, `is_active`, `target`, `created_at`, `updated_at`) VALUES
(1, NULL, 'HOME', 'home', 'index.php', 'url', 1, 1, '_self', '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(2, NULL, 'ABOUT US', 'about-us', 'about.php', 'url', 2, 1, '_self', '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(3, NULL, 'PRODUCT', 'product', 'products.php', 'url', 3, 1, '_self', '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(4, NULL, 'NEWS', 'news', 'news.php', 'url', 4, 1, '_self', '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(5, NULL, 'CAREER', 'career', 'career.php', 'url', 5, 1, '_self', '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(6, NULL, 'CONTACT', 'contact', 'contact.php', 'url', 6, 1, '_self', '2026-10-05 04:21:40', '2026-10-05 04:21:40');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pages`
--

CREATE TABLE `pages` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `eyebrow` varchar(100) NOT NULL DEFAULT 'INFORMASI',
  `slug` varchar(280) NOT NULL,
  `content` longtext DEFAULT NULL,
  `builder_json` longtext DEFAULT NULL,
  `excerpt` text DEFAULT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` varchar(500) DEFAULT NULL,
  `status` enum('draft','published') NOT NULL DEFAULT 'published',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pages`
--

INSERT INTO `pages` (`id`, `title`, `eyebrow`, `slug`, `content`, `builder_json`, `excerpt`, `featured_image`, `meta_title`, `meta_description`, `status`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'Menjadi Mitra Kami', 'INFORMASI', 'menjadi-mitra-kami-banfdr-fdrjabar-distributorban', 'lorem ipsum', NULL, 'cara menjadi mitraa kami', '', '', '', 'published', 0, '2026-11-03 07:12:08', '2026-11-03 07:12:08'),
(2, 'Menjadi Mitra Kami', 'INFORMASI', 'menjadi-mitra-kami-banfdr-fdrjabar-distributorban-2', 'lorem ipsum', NULL, 'cara menjadi mitraa kami', '', '', '', 'draft', 0, '2026-11-03 07:13:26', '2026-11-03 07:13:26');

-- --------------------------------------------------------

--
-- Struktur dari tabel `posts`
--

CREATE TABLE `posts` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(280) NOT NULL,
  `excerpt` text DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `video_url` varchar(500) DEFAULT NULL,
  `author` varchar(150) DEFAULT NULL,
  `status` enum('draft','published') NOT NULL DEFAULT 'draft',
  `published_at` datetime DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` varchar(500) DEFAULT NULL,
  `featured_image_alt` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_featured` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `posts`
--

INSERT INTO `posts` (`id`, `title`, `slug`, `excerpt`, `content`, `featured_image`, `video_url`, `author`, `status`, `published_at`, `sort_order`, `meta_title`, `meta_description`, `featured_image_alt`, `created_at`, `updated_at`, `is_featured`) VALUES
(2, 'Spesial Hari Kartini: Diskon & Hadiah Langsung Khusus Bikers Perempuan di EFO Bandung!', 'event1', 'Selamat Hari Kartini untuk semua perempuan hebat dan tangguh di jalan raya! 🏍️✨', 'Sebagai bentuk apresiasi, FDR Tire memberikan kejutan spesial buat kalian para ladies! Dapatkan DISCOUNT SPECIAL + HADIAH LANGSUNG setiap melakukan pergantian ban di EFO (Exclusive FDR Outlet). Promo eksklusif ini berlaku khusus cewek ya!   Jangan lewatkan kesempatan ini untuk bikin motor kesayanganmu makin aman dan nyaman digunakan. Catat waktu dan tempatnya:Periode Promo: 21 s/d 30 April 2026   Lokasi: EFO, Jl. Soekarno Hatta No. 159, Bandung   Yuk, buruan gas ke outlet sekarang! (Syarat & Ketentuan Berlaku).  \r\n#FDRTire #PromoKartini #KartiniDay #EFOBandung #LadiesBikers #PromoBanMotor #FDRBandung #PerempuanTangguh #InfoPromoBandung', 'uploads/home/strprtsmtr01/beta.starpartsmotor.com/admin/../uploads/posts/promo-efo-kartini_20261023111732_86a34eaf.png', NULL, 'IT SPM', 'published', '2026-04-13 08:51:00', 0, 'Event FDR', NULL, NULL, '2026-10-23 02:51:43', '2026-10-23 04:17:32', 0),
(3, 'Tingkatkan Keselamatan dengan OSRAM Trumpet Horn OHT95 Twin Tone yang Bersuara Keras dan Jelas', 'tingkatkan-keselamatan-dengan-osram-trumpet-horn-oht95-twin-tone-yang-bersuara-keras-dan-jelas', 'Klakson adalah fitur keselamatan penting di jalan. Pastikan kendaraan Anda dilengkapi dengan OSRAM Trumpet Horn OHT95 Twin Tone yang menghasilkan suara keras dan terdengar jelas untuk keamanan maksimal.', 'Klakson merupakan salah satu komponen keselamatan yang sangat krusial pada setiap kendaraan, terutama mobil. Klakson yang berfungsi dengan baik membantu Anda untuk berkomunikasi dan memberi peringatan kepada pengguna jalan lainnya, sehingga dapat mencegah terjadinya kecelakaan.\r\n\r\nUntuk menjawab kebutuhan akan klakson berkualitas, OSRAM menghadirkan OSRAM HORN TRUMPET HORN OHT95 Twin Tone. Produk klakson ini dirancang khusus untuk memberikan performa maksimal bagi kendaraan Anda.   \r\n\r\nKeunggulan utama dari OSRAM Trumpet Horn ini adalah kemampuannya menghasilkan SUARA KERAS, TERDENGAR JELAS. Suara yang lantang dan tegas ini sangat penting untuk memastikan keberadaan kendaraan Anda selalu disadari oleh pengendara lain, baik di tengah hiruk-pikuk kemacetan kota maupun saat melaju cepat di jalan tol.   \r\n\r\nJangan ambil kompromi soal keselamatan berkendara. Segera tingkatkan sistem keamanan mobil Anda dengan klakson berkualitas dari merek terpercaya seperti OSRAM. Bersiaplah untuk setiap perjalanan dan pastikan Anda selalu #BeRoadReady!', 'uploads/home/strprtsmtr01/public_html/admin/../uploads/posts/berita-osram_20261103142435_0817f3eb.webp', NULL, 'IT SPM', 'published', '2026-02-23 09:47:00', 0, 'OSRAM Trumpet Horn OHT95 Twin Tone: Suara Keras & Terdengar Jelas', 'Review klakson mobil OSRAM Trumpet Horn OHT95 Twin Tone. Dirancang khusus untuk menghasilkan suara keras dan jelas di jalan raya. Pastikan Anda #BeRoadReady.', 'klakson OSRAM', '2026-10-23 02:54:10', '2026-11-03 07:24:35', 0),
(4, 'Mekanik Gathering', 'mekanik-gathering', NULL, '<p>mekanik gathering bos</p>\r\n<p><img src=\"/uploads/posts/img-1544_20261120073303_99781154.jpg\" alt=\"\" width=\"2592\" height=\"1728\"></p>\r\n<p>jadi ini mekanik</p>', 'uploads/posts/img-1529_20261120073212_6dc3b02d.jpg', '', 'Gueh', 'draft', NULL, 0, NULL, NULL, NULL, '2026-11-17 03:14:36', '2026-11-26 02:38:18', 0),
(5, 'Profile PT.Star Parts Motor', 'profile-ptstar-parts-motor', 'apa yah', '<p>dawfwaaga</p>', 'uploads/posts/whatsapp-image-2026-11-12-at-4-21-56-pm_20261120090717_3205113f.jpeg', 'https://youtu.be/8wYC_9yL2eg?si=pClO6fEHVsRgqbvo', 'IT', 'draft', NULL, 0, 'yeahhh', NULL, NULL, '2026-11-20 02:07:17', '2026-11-26 02:38:29', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `products`
--

CREATE TABLE `products` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `short_description` text DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `specifications` longtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `gallery` longtext DEFAULT NULL,
  `product_url` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` varchar(500) DEFAULT NULL,
  `image_alt` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `short_description`, `description`, `specifications`, `image`, `gallery`, `product_url`, `meta_title`, `meta_description`, `image_alt`, `is_featured`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 7, 'Draxstar', 'draxstar', 'Khusus drag race', '<p>Ban motor khusus untuk drag race</p><h3>Keunggulan</h3><p><strong>Soft compound</strong><br>Untuk daya cengkeram maksimal saat balapan</p><p><strong>Ban kering</strong><br>Cocok untuk digunakan di trek kering</p><h3>Size &amp; Rims</h3><ul><li>60/80-17 TTRp 391.000 Rp 371.450</li></ul><h3>Performance Ratings</h3><p>Penilaian diperoleh dari tes-tes yang dilakukan oleh Departmen Kualitas PT. SRI Ratings are based on tests conducted by PT. SRI Quality Department</p><h3>Technology</h3><p><strong>SCS</strong><br>Teknologi rantai karbon pada material ban FDR membuat daya cengkeram ban maksimal dan menjaga kestabilan temperatur sehingga performa ban tetap berada pada puncaknya.</p><p>Kategori: FDR Champion. Untuk konfirmasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/Draxstar.png', NULL, NULL, 'Ban FDR Draxstar | PT Star Parts Motor', 'Draxstar: Khusus drag race. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Draxstar', 0, 0, 1, '2026-10-19 03:48:24', '2026-10-20 08:20:27'),
(2, 7, 'Sport MP96', 'sport-mp96', 'Ban balap semi-slick', '<p><strong>Ban balap semi-slick.</strong></p><p>Kategori: FDR Champion. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/SPORT MP96.png', NULL, 'http://bengkelku.online/product_detail/156', 'Ban FDR Sport MP96 | PT Star Parts Motor', 'Sport MP96: Ban balap semi-slick. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Sport MP96', 0, 1, 2, '2026-10-19 03:48:24', '2026-10-20 07:44:58'),
(3, 7, 'Sport MP27', 'sport-mp27', 'Ban balap sirkuit kering', '<p><strong>Ban balap sirkuit kering.</strong></p><p>Kategori: FDR Champion. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/SPORT MP27.png', NULL, 'http://bengkelku.online/product/cari?q=mp-27', 'Ban FDR Sport MP27 | PT Star Parts Motor', 'Sport MP27: Ban balap sirkuit kering. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Sport MP27', 0, 1, 3, '2026-10-19 03:48:24', '2026-10-20 07:47:14'),
(4, 7, 'Sport MP57', 'sport-mp57', 'Ban balap sirkuit kering & dingin', '<p><strong>Ban balap sirkuit kering &amp; dingin.</strong></p><p>Kategori: FDR Champion. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/SPORT MP57.png', '[]', NULL, 'Ban FDR Sport MP57 | PT Star Parts Motor', 'Sport MP57: Ban balap sirkuit kering & dingin. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Sport MP57', 0, 1, 4, '2026-10-19 03:48:25', '2026-10-19 03:48:25'),
(5, 7, 'Sport MP76', 'sport-mp76', 'Ban balap sirkuit kering/basah', '<p><strong>Ban balap sirkuit kering/basah.</strong></p><p>Kategori: FDR Champion. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/SPORT MP76.png', NULL, 'http://bengkelku.online/product/cari?q=mp-76', 'Ban FDR Sport MP76 | PT Star Parts Motor', 'Sport MP76: Ban balap sirkuit kering/basah. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Sport MP76', 0, 1, 5, '2026-10-19 03:48:25', '2026-10-20 07:47:51'),
(6, 7, 'Sport XR', 'sport-xr', 'Ban balap trek basah/hujan', '<p><strong>Ban balap trek basah/hujan.</strong></p><p>Kategori: FDR Champion. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/SPORT XR.png', NULL, 'http://bengkelku.online/product/cari?q=sport%20xr', 'Ban FDR Sport XR | PT Star Parts Motor', 'Sport XR: Ban balap trek basah/hujan. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Sport XR', 0, 1, 6, '2026-10-19 03:48:25', '2026-10-20 07:49:27'),
(7, 6, 'Blaze', 'blaze', 'Kompon intermediate untuk grip maksimal', '<p><strong>Kompon intermediate untuk grip maksimal.</strong></p><p>Kategori: FDR Ultimate. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/BLAZE.png', NULL, 'http://bengkelku.online/product/cari?q=blaze%20tl', 'Ban FDR Blaze | PT Star Parts Motor', 'Blaze: Kompon intermediate untuk grip maksimal. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Blaze', 0, 1, 7, '2026-10-19 03:48:25', '2026-10-20 07:50:49'),
(8, 6, 'Blaze MP Tourer', 'blaze-mp-tourer', 'Ultimate Gen-2 untuk touring', '<p>Ultimate Gen-2, konstruksi &amp; kompon baru untuk daya cengkeram maksimal</p><h3>Keunggulan</h3><p><strong>Soft compound Gen-2</strong><br>Kompon Gen-2 dengan new synthetic rubber &amp; carbon black untuk tingkatkan grip, hardness, cornering, durability &amp; wearlife</p><p><strong>New Construction</strong><br>Profil ban lebih bulat untuk meningkatkan performa cornering ketika berkendara</p><p><strong>Touring tire</strong><br>Didesain dengan kemampuan jelajah tinggi, cocok untuk sport touring</p><p><strong>Progresif TWI</strong><br>Indikator keausan ban progresif yang  memberi peringatan dini</p><p><strong>Multistep pattern</strong><br>meningkatkan kestabilan dan daya cengkram</p><h3>Size &amp; Rims</h3><ul><li>120/70-15 TLRp 710.000 Rp 639.000</li><li>150/70-14 TLRp 1.010.000 Rp 909.000</li></ul><h3>Performance Ratings</h3><p>Penilaian diperoleh dari tes-tes yang dilakukan oleh Departmen Kualitas PT. SRI Ratings are based on tests conducted by PT. SRI Quality Department</p><h3>Technology</h3><p><strong>ABLS</strong><br>Desain dan material sistem penguncian bead wire dirancang agar mampu menjaga posisi ban tetap di pelek sehingga kestabilan motor terjaga.</p><p>Kategori: FDR Ultimate. Untuk konfirmasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/Blaze MP Tourer.png', NULL, 'http://bengkelku.online/product/cari?q=mp%20tourer', 'Ban FDR Blaze MP Tourer | PT Star Parts Motor', 'Blaze MP Tourer: Ultimate Gen-2 untuk touring. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Blaze MP Tourer', 1, 1, 8, '2026-10-19 03:48:25', '2026-10-20 07:51:17'),
(9, 6, 'Blaze MP Road', 'blaze-mp-road', 'Ultimate Gen-2 untuk harian/jalan raya', '<p>Ultimate Gen-2, konstruksi &amp; kompon baru untuk daya cengkeram maksimal</p><h3>Keunggulan</h3><p><strong>Soft compound Gen-2</strong><br>Kompon Gen-2 dengan new synthetic rubber &amp; carbon black untuk tingkatkan grip, hardness, cornering, durability &amp; wearlife</p><p><strong>New Construction</strong><br>Profil ban lebih bulat untuk meningkatkan performa cornering ketika berkendara</p><p><strong>Touring tire</strong><br>Didesain dengan kemampuan jelajah tinggi, cocok untuk sport touring</p><p><strong>Progresif TWI</strong><br>Indikator keausan ban progresif yang  memberi peringatan dini</p><p><strong>Multistep pattern</strong><br>meningkatkan kestabilan dan daya cengkram</p><h3>Size &amp; Rims</h3><ul><li>120/70-13 TLRp 449.000 Rp 404.100</li><li>140/70-13 TLRp 581.000 Rp 522.900</li><li>110/70-14 TLRp 431.000 Rp 387.900</li><li>130/70-13 TLRp 536.000 Rp 482.400</li></ul><h3>Performance Ratings</h3><p>Penilaian diperoleh dari tes-tes yang dilakukan oleh Departmen Kualitas PT. SRI Ratings are based on tests conducted by PT. SRI Quality Department</p><h3>Technology</h3><p><strong>ABLS</strong><br>Desain dan material sistem penguncian bead wire dirancang agar mampu menjaga posisi ban tetap di pelek sehingga kestabilan motor terjaga.</p><p>Kategori: FDR Ultimate. Untuk konfirmasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/Blaze MP Road.png', NULL, 'http://bengkelku.online/product/cari?q=mp%20road', 'Ban FDR Blaze MP Road | PT Star Parts Motor', 'Blaze MP Road: Ultimate Gen-2 untuk harian/jalan raya. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Blaze MP Road', 1, 1, 9, '2026-10-19 03:48:25', '2026-10-20 07:51:51'),
(10, 6, 'Velogrip', 'velogrip', 'Ban intermediate compound sporty', '<p>Ban intermediate compound dengan kembangan simple dan sporty</p><h3>Keunggulan</h3><p><strong>Intermediate compound</strong><br>Memberikan daya cengkeram yang lebih baik untuk penggunaan harian yang menginginkan performa lebih</p><p><strong>Touring tire</strong><br>Didesain dengan kemampuan jelajah tinggi, cocok untuk sport touring</p><p><strong>Progresif TWI</strong><br>Indikator keausan ban progresif yang  memberi peringatan dini</p><p><strong>Multistep pattern</strong><br>meningkatkan kestabilan dan daya cengkram</p><h3>Size &amp; Rims</h3><ul><li>100/90-12 TLRp 312.000 Rp 280.800</li><li>110/90-12 TLRp 384.000 Rp 345.600</li><li>110/70-13 TLRp 386.000 Rp 347.400</li><li>130/70-13 TLRp 491.000 Rp 441.900</li></ul><h3>Performance Ratings</h3><p>Penilaian diperoleh dari tes-tes yang dilakukan oleh Departmen Kualitas PT. SRI Ratings are based on tests conducted by PT. SRI Quality Department</p><p>Kategori: FDR Ultimate. Untuk konfirmasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/Velogrip.png', NULL, 'http://bengkelku.online/product/cari?q=velogrip', 'Ban FDR Velogrip | PT Star Parts Motor', 'Velogrip: Ban intermediate compound sporty. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Velogrip', 1, 1, 10, '2026-10-19 03:48:25', '2026-10-20 07:55:28'),
(11, 6, 'Hover', 'hover', 'Ban dual purpose (aspal & tanah)', '<p>Ban dual purpose yang tetap grip di jalan aspal</p><h3>Keunggulan</h3><p><strong>Intermediate compound</strong><br>Memberikan daya cengkeram yang lebih baik untuk penggunaan harian yang menginginkan performa lebih</p><p><strong>Off road style</strong><br>Tangguh hadapi medan tanah, bebatuan dan tetap nyaman di jalan aspal terkelupas</p><p><strong>Progresif TWI</strong><br>Indikator keausan ban progresif yang  memberi peringatan dini</p><p><strong>Multistep pattern</strong><br>meningkatkan kestabilan dan daya cengkram</p><p>Kategori: FDR Ultimate. Untuk konfirmasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/Hover.png', NULL, 'http://bengkelku.online/product/cari?q=hover', 'Ban FDR Hover | PT Star Parts Motor', 'Hover: Ban dual purpose (aspal & tanah). Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Hover', 0, 1, 11, '2026-10-19 03:48:25', '2026-10-20 07:55:57'),
(12, 6, 'Maxtreme', 'maxtreme', 'Ban supermoto high performance', '<p>Ban high performance cocok untuk motor dengan tampilan supermoto</p><h3>Keunggulan</h3><p><strong>Intermediate compound</strong><br>Memberikan daya cengkeram yang lebih baik untuk penggunaan harian yang menginginkan performa lebih</p><p><strong>Stabil</strong><br>Rasio ban 80 atau 70 memberikan kestabilan lebih saat bermanuver</p><p><strong>Touring tire</strong><br>Didesain dengan kemampuan jelajah tinggi, cocok untuk sport touring</p><p><strong>Progresif TWI</strong><br>Indikator keausan ban progresif yang  memberi peringatan dini</p><p>Kategori: FDR Ultimate. Untuk konfirmasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/Maxtreme.png', NULL, 'http://bengkelku.online/product/cari?q=maxtreme', 'Ban FDR Maxtreme | PT Star Parts Motor', 'Maxtreme: Ban supermoto high performance. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Maxtreme', 0, 1, 12, '2026-10-19 03:48:25', '2026-10-20 07:57:06'),
(13, 5, 'City Go', 'city-go', 'Ban gaya retro modern (ring 12)', '<p>Ban ukuran rim 12 inchi dengan gaya retro modern yang cocok untuk motor matic</p><h3>Keunggulan</h3><p><strong>Regular compund</strong><br>Kompon ban dirancang khusus untuk punya daya cengkeram maksimal untuk penggunaan harian</p><p><strong>Nyaman</strong><br>Rasio ban 90 memberikan kenyamanan saat berkendara</p><p><strong>City ride</strong><br>Cocok untuk penggunaan di jalan beraspal</p><h3>Size &amp; Rims</h3><ul><li>100/90-12 TLRp 300.000 Rp 270.000</li><li>110/90-12 TLRp 356.000 Rp 320.400</li></ul><h3>Performance Ratings</h3><p>Penilaian diperoleh dari tes-tes yang dilakukan oleh Departmen Kualitas PT. SRI Ratings are based on tests conducted by PT. SRI Quality Department</p><h3>Technology</h3><p><strong>S-Ride</strong><br>Desain konstruksi mempertimbangkan kenyamanan kendali ban sehingga motor lebih nyaman dikendarai.</p><p>Kategori: FDR Tire. Untuk konfirmasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/City Go.png', NULL, 'http://bengkelku.online/product/cari?q=city%20go', 'Ban FDR City Go | PT Star Parts Motor', 'City Go: Ban gaya retro modern (ring 12). Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR City Go', 0, 1, 13, '2026-10-19 03:48:25', '2026-10-20 08:04:54'),
(14, 5, 'Sport Zevo', 'sport-zevo', 'Ban sport touring harian', '<p><strong>Ban sport touring harian.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'uploads/products/sport-zevo_20261020120042_2ed9c0b2.png', '[\"uploads/products/sport-zevo_20261020115945_1bdf5ca0.png\"]', 'http://bengkelku.online/product/cari?q=sport%20zevo', 'Ban FDR Sport Zevo | PT Star Parts Motor', 'Sport Zevo: Ban sport touring harian. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Sport Zevo', 0, 1, 14, '2026-10-19 03:48:25', '2026-10-20 08:07:32'),
(15, 5, 'Flemino', 'flemino', 'Ban matic ukuran standar', '<p><strong>Ban matic ukuran standar.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'uploads/products/flemino_20261020115932_018e26aa.png', NULL, 'http://bengkelku.online/product/cari?q=flemino', 'Ban FDR Flemino | PT Star Parts Motor', 'Flemino: Ban matic ukuran standar. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Flemino', 0, 1, 15, '2026-10-19 03:48:25', '2026-10-20 08:08:27'),
(16, 5, 'City Force', 'city-force', 'Kembangan zig-zag untuk stabilitas', '<p><strong>Kembangan zig-zag untuk stabilitas.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'uploads/products/city-force_20261020115919_af1462f0.png', NULL, 'http://bengkelku.online/product/cari?q=cityforce', 'Ban FDR City Force | PT Star Parts Motor', 'City Force: Kembangan zig-zag untuk stabilitas. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR City Force', 0, 1, 16, '2026-10-19 03:48:25', '2026-10-20 08:10:26'),
(17, 5, 'Genzi PRO', 'genzi-pro', 'Pattern tegas dan tajam', '<p><strong>Pattern tegas dan tajam.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/Genzi PRO.png', NULL, 'http://bengkelku.online/product/cari?q=genzi%20pro', 'Ban FDR Genzi PRO | PT Star Parts Motor', 'Genzi PRO: Pattern tegas dan tajam. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Genzi PRO', 0, 1, 17, '2026-10-19 03:48:25', '2026-10-20 08:11:13'),
(18, 5, 'Flemmo PRO', 'flemmo-pro', 'Tampilan lidah api multistep', '<p><strong>Tampilan lidah api multistep.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/Flemmo PRO.png', NULL, 'http://bengkelku.online/product/cari?q=flemmo%20pro', 'Ban FDR Flemmo PRO | PT Star Parts Motor', 'Flemmo PRO: Tampilan lidah api multistep. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Flemmo PRO', 0, 1, 18, '2026-10-19 03:48:25', '2026-10-20 08:11:36'),
(19, 5, 'Facio', 'facio', 'Ban dengan siluet batik', '<p><strong>Ban dengan siluet batik.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/FACIO.png', NULL, 'http://bengkelku.online/product/cari?q=facio', 'Ban FDR Facio | PT Star Parts Motor', 'Facio: Ban dengan siluet batik. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Facio', 0, 1, 19, '2026-10-19 03:48:25', '2026-10-20 08:12:30'),
(20, 5, 'Spartax', 'spartax', 'Ban tangguh berbagai medan', '<p><strong>Ban tangguh berbagai medan.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/SPARTAX.png', NULL, 'http://bengkelku.online/product/cari?q=spartax', 'Ban FDR Spartax | PT Star Parts Motor', 'Spartax: Ban tangguh berbagai medan. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Spartax', 0, 1, 20, '2026-10-19 03:48:25', '2026-10-20 08:13:39'),
(21, 5, 'Genzi', 'genzi', 'Karakter tajam & lincah', '<p><strong>Karakter tajam &amp; lincah.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/GENZI.png', '[]', NULL, 'Ban FDR Genzi | PT Star Parts Motor', 'Genzi: Karakter tajam & lincah. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Genzi', 0, 1, 21, '2026-10-19 03:48:25', '2026-10-19 03:48:25'),
(22, 5, 'Flemmo', 'flemmo', 'Harian jalan basah dan kering', '<p><strong>Harian jalan basah dan kering.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/FLEMMO.png', NULL, 'http://bengkelku.online/product/cari?q=flemmo', 'Ban FDR Flemmo | PT Star Parts Motor', 'Flemmo: Harian jalan basah dan kering. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Flemmo', 0, 1, 22, '2026-10-19 03:48:25', '2026-10-20 08:16:44'),
(23, 5, 'Sport XR Evo', 'sport-xr-evo', 'Sport touring harian', '<p><strong>Sport touring harian.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/SPORT XR EVO.png', NULL, 'http://bengkelku.online/product/cari?q=Sport%20XR%20Evo', 'Ban FDR Sport XR Evo | PT Star Parts Motor', 'Sport XR Evo: Sport touring harian. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Sport XR Evo', 1, 1, 23, '2026-10-19 03:48:25', '2026-10-20 08:17:32'),
(24, 5, 'Sport XT', 'sport-xt', 'Sport jelajah tinggi', '<p><strong>Sport jelajah tinggi.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/SPORT XT.png', NULL, 'http://bengkelku.online/product/cari?q=Sport%20XT', 'Ban FDR Sport XT | PT Star Parts Motor', 'Sport XT: Sport jelajah tinggi. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Sport XT', 0, 1, 24, '2026-10-19 03:48:25', '2026-10-20 08:18:01'),
(25, 5, 'City Power', 'city-power', 'Motor sport tanpa ubah pelek', '<p><strong>Motor sport tanpa ubah pelek.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/CITY POWER.png', NULL, 'http://bengkelku.online/product/cari?q=citypower', 'Ban FDR City Power | PT Star Parts Motor', 'City Power: Motor sport tanpa ubah pelek. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR City Power', 0, 1, 25, '2026-10-19 03:48:25', '2026-10-20 08:18:57'),
(26, 5, 'Drax', 'drax', 'Tampilan drag untuk harian', '<p><strong>Tampilan drag untuk harian.</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/DRAX.png', NULL, 'http://bengkelku.online/product_detail/64', 'Ban FDR Drax | PT Star Parts Motor', 'Drax: Tampilan drag untuk harian. Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Drax', 0, 1, 26, '2026-10-19 03:48:25', '2026-10-20 08:19:39'),
(27, 5, 'Cossa Pro', 'cossa-pro', 'Segala permukaan jalan (aspal, tanah, batu)', '<p><strong>Segala permukaan jalan (aspal, tanah, batu).</strong></p><p>Kategori: FDR Tire. Untuk informasi ukuran dan kecocokan dengan kendaraan, silakan hubungi tim PT Star Parts Motor.</p>', NULL, 'produk/COSSA PRO.png', NULL, 'http://bengkelku.online/product/cari?q=cossapro', 'Ban FDR Cossa Pro | PT Star Parts Motor', 'Cossa Pro: Segala permukaan jalan (aspal, tanah, batu). Informasi produk ban FDR dan katalog dari PT Star Parts Motor.', 'Ban motor FDR Cossa Pro', 0, 1, 27, '2026-10-19 03:48:25', '2026-10-20 08:21:04'),
(28, 5, 'FDR Tube', 'fdr-tube', 'Ban dalam untuk penggunaan ban tipe tube.', '<p>Ban dalam untuk penggunaan ban tipe tube. Perbarui ukuran dan keterangan produk melalui panel admin sesuai informasi resmi yang tersedia.</p>', NULL, 'produk/FDR TUBE.png', NULL, 'http://bengkelku.online/product/cari?q=mctb', 'FDR Tube | PT Star Parts Motor', 'Informasi FDR Tube dari PT Star Parts Motor. Konfirmasi spesifikasi dan ukuran melalui admin.', 'FDR Tube - ban dalam', 0, 1, 28, '2026-10-20 02:58:49', '2026-10-20 08:26:03'),
(29, 3, 'Cairan Anti Bocor Tayori', 'cairan-anti-bocor-tayori', 'Tayori Cairan Anti Bocor Ban Tubeless 350ml adalah solusi instan penambal otomatis untuk ban motor Anda', 'Keunggulan & Fitur Utama\r\nPenambalan Otomatis (Self-Sealing): Formula pintar Tayori langsung bereaksi saat ban tertusuk benda tajam. Cairan seketika meresap ke titik kebocoran dan mengeras untuk menghentikan keluarnya angin secara instan.\r\n\r\nPerlindungan Anti-Karat: Diformulasikan dengan bahan khusus yang aman dan anti-korosi. Cairan ini terbukti tidak merusak struktur material ban dalam maupun lapisan velg kendaraan Anda.\r\n\r\nPraktis & Efisien: Solusi preventif terbaik untuk pengendara. Menghilangkan kerepotan membongkar pasang ban di pinggir jalan dan memberikan rasa aman ekstra untuk perjalanan jarak jauh.', 'Merek: Tayori\r\n\r\nKompatibilitas: Kendaraan dengan sistem Ban Tubeless\r\n\r\nIsi Bersih: 350 ml (Kemasan Botol)\r\n\r\nDosis Penggunaan Ideal:\r\n\r\nSepeda Motor: 1 botol (350 ml) per 1 ban (ukuran standar/ring 14).\r\n\r\nMobil: Membutuhkan penyesuaian volume cairan (dosis lebih banyak) bergantung pada diameter dan tapak ban.\r\n\r\nFungsi Utama: Melindungi ban dari kebocoran akibat tusukan ranjau paku, kawat, dan serpihan tajam.', 'uploads/products/tayori-cabt-nobg_20261021114231_9ca245cd.png', NULL, 'http://bengkelku.online/product_detail/373', NULL, NULL, NULL, 0, 1, 1, '2026-10-21 02:25:38', '2026-10-21 04:42:34'),
(30, 8, '10090W 24V P43T 10X10X1', 'osram-10090w-24v-p43t-10x10x1', 'Lampu 4W Halogen H4 100/90W', 'Bohlam lampu halogen tugas berat (Heavy Duty) dengan daya tinggi yang dirancang khusus untuk lampu utama truk, bus, dan kendaraan niaga bertegangan 24 Volt.', 'Tipe: H4 \r\nTegangan: 24V \r\nDaya: 100/90 Watt \r\nFitting: P43T \r\nTipe Bohlam: Halogen Standar', 'https://beta-career.starpartsmotor.com/10090W%2024V%20P43T%2010X10X1.png', NULL, NULL, '10090W 24V P43T 10X10X1 | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 10090W 24V P43T 10X10X1', 0, 1, 1, '2026-10-21 04:26:33', '2026-10-21 06:27:48'),
(31, 8, '100W 24V PK22S FS1 OS', 'osram-100w-24v-pk22s-fs1-os', 'Lampu Halogen H3 100W 24V', 'Lampu halogen berdaya tinggi tipe H3 yang biasanya digunakan untuk lampu sorot tambahan atau lampu kabut pada truk dan kendaraan niaga.', 'Tipe: H3 \r\nTegangan: 24V \r\nDaya: 100 Watt \r\nFitting: PK22S \r\nTipe Bohlam: Halogen', 'https://beta-career.starpartsmotor.com/100W%2024V%20PK22S%20FS1%20OS.png', NULL, NULL, '100W 24V PK22S FS1 OS | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 100W 24V PK22S FS1 OS', 0, 1, 2, '2026-10-21 04:26:33', '2026-10-21 06:34:17'),
(32, 8, '3232W 12V P15D-25-1 10x10x12F OSRAM', 'osram-3232w-12v-p15d-25-1-10x10x12f-osram', 'Lampu Motor Standar M5 32/32W', 'Bohlam lampu pijar standar untuk lampu depan sepeda motor tipe bebek atau skuter matic lama. Menghasilkan cahaya pijar kekuningan yang tembus kabut.', 'Tipe: M5 (T19) Kaki 1 \r\nTegangan: 12V \r\nDaya: 32/32 Watt \r\nFitting: P15D-25-1', 'https://beta-career.starpartsmotor.com/3232W%2012V%20P15D-25-1%2010x10x12F%20OSRAM.png', NULL, NULL, '3232W 12V P15D-25-1 10x10x12F OSRAM | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 3232W 12V P15D-25-1 10x10x12F OSRAM', 0, 1, 3, '2026-10-21 04:26:33', '2026-10-21 06:35:47'),
(33, 8, '3535W PX43T 100X1 EN OSRAM', 'osram-3535w-px43t-100x1-en-osram', 'Lampu Motor Halogen HS1 35/35W', 'Bohlam lampu depan halogen tipe HS1 yang sering digunakan pada motor laki/sport (seperti Vixion, Byson) dan motor bebek besar.', 'Tipe: HS1 \r\nTegangan: 12V \r\nDaya: 35/35 Watt \r\nFitting: PX43T', 'https://beta-career.starpartsmotor.com/3535W%20PX43T%20100X1%20EN%20OSRAM.png', NULL, NULL, '3535W PX43T 100X1 EN OSRAM | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 3535W PX43T 100X1 EN OSRAM', 0, 1, 4, '2026-10-21 04:26:33', '2026-10-21 06:37:46'),
(34, 8, '64151CLC 55W 12V PK22S 10X10X1 2F OSRAM', 'osram-64151clc-55w-12v-pk22s-10x10x1-2f-osram', 'Lampu Halogen Mobil H3 55W 12V', 'Lampu halogen standar pengganti (Classic/CLC) untuk foglamp atau lampu kabut mobil penumpang 12 Volt.', '• Tipe: H3\r\n• Tegangan: 12V\r\n• Daya: 55 Watt\r\n• Fitting: PK22S', 'https://beta-career.starpartsmotor.com/64151CLC%2055W%2012V%20PK22S%2010X10X1%202F%20OSRAM.png', NULL, NULL, '64151CLC 55W 12V PK22S 10X10X1 2F OSRAM | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 64151CLC 55W 12V PK22S 10X10X1 2F OSRAM', 0, 1, 5, '2026-10-21 04:26:33', '2026-10-21 06:41:29'),
(35, 8, 'OHS70', 'osram-ohs70', 'OSRAM OHS70 Disc Horn (Klakson)', 'Klakson standar tipe piringan (Disc Horn) single tone berukuran 70mm untuk sepeda motor dan mobil ringan.', '• Tipe: Disc Horn\r\n• Diameter: 70mm\r\n• Tegangan: 12V\r\n• Frekuensi: 480Hz', 'https://beta-career.starpartsmotor.com/OHS70.png', NULL, NULL, 'OHS70 | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM OHS70', 0, 1, 6, '2026-10-21 04:26:33', '2026-10-21 06:42:53'),
(36, 8, 'OSRAM HALOGEN STANDAR BA 3535W', 'osram-halogen-standar-ba-3535w', 'OSRAM Halogen Bilux M5 35/35W', 'Bohlam halogen standar universal untuk lampu depan sepeda motor tipe bebek/matic besar.', '• Tegangan: 12V\r\n• Daya: 35/35 Watt\r\n• Tipe Bohlam: Halogen Standar M5', 'https://beta-career.starpartsmotor.com/OSRAM%20HALOGEN%20STANDAR%20BA%203535W.png', NULL, NULL, 'OSRAM HALOGEN STANDAR BA 3535W | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM OSRAM HALOGEN STANDAR BA 3535W', 0, 1, 7, '2026-10-21 04:26:33', '2026-10-21 06:44:00'),
(37, 8, '64155CLC 70W 24V P14,5S 10X10X1 2F', 'osram-64155clc-70w-24v-p14-5s-10x10x1-2f', 'OSRAM 64155 CLC (H1 24V 70W Classic)', 'Bohlam lampu halogen H1 untuk lampu utama atau lampu jauh (high beam) pada kendaraan komersial berat dan bus.', '• Tipe: H1\r\n• Tegangan: 24V\r\n• Daya: 70 Watt\r\n• Fitting: P14.5S', 'https://beta-career.starpartsmotor.com/64155CLC%2070W%2024V%20P14%2C5S%2010X10X1%202F.png', NULL, NULL, '64155CLC 70W 24V P14,5S 10X10X1 2F | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 64155CLC 70W 24V P14,5S 10X10X1 2F', 0, 1, 8, '2026-10-21 04:26:33', '2026-10-21 06:44:39'),
(38, 8, '64156CLC 70W 24V PK22S 10X10X1 2F OSRAM', 'osram-64156clc-70w-24v-pk22s-10x10x1-2f-osram', 'OSRAM 64156 CLC (H3 24V 70W Classic)', 'Bohlam lampu kabut/sorot H3 untuk kendaraan niaga atau alat berat yang memakai kelistrikan 24 Volt.', '• Tipe: H3\r\n• Tegangan: 24V\r\n• Daya: 70 Watt\r\n• Fitting: PK22S', 'https://beta-career.starpartsmotor.com/64156CLC%2070W%2024V%20PK22S%2010X10X1%202F%20OSRAM.png', NULL, NULL, '64156CLC 70W 24V PK22S 10X10X1 2F OSRAM | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 64156CLC 70W 24V PK22S 10X10X1 2F OSRAM', 0, 1, 9, '2026-10-21 04:26:33', '2026-10-21 06:45:09'),
(39, 8, '64193CLC 6055W 12V P43T 10X10X1 2F', 'osram-64193clc-6055w-12v-p43t-10x10x1-2f', 'OSRAM 64211 CLC (H11 12V 55W Classic)', 'Lampu utama (low beam) atau lampu kabut halogen tipe H11 untuk mobil masa kini.', '• Tipe: H11\r\n• Tegangan: 12V\r\n• Daya: 55 Watt\r\n• Fitting: PGJ19-2', 'https://beta-career.starpartsmotor.com/64193CLC%206055W%2012V%20P43T%2010X10X1%202F.png', NULL, NULL, '64193CLC 6055W 12V P43T 10X10X1 2F | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 64193CLC 6055W 12V P43T 10X10X1 2F', 0, 1, 10, '2026-10-21 04:26:33', '2026-10-21 06:47:38'),
(40, 8, '64211CLC 55W 12V PGJ19-2 10X10X1 2FOSRAM', 'osram-64211clc-55w-12v-pgj19-2-10x10x1-2fosram', 'OSRAM 64211 CLC (H11 12V 55W Classic)', 'Lampu utama (low beam) atau lampu kabut halogen tipe H11 untuk mobil masa kini.', '• Tipe: H11\r\n• Tegangan: 12V\r\n• Daya: 55 Watt\r\n• Fitting: PGJ19-2', 'https://beta-career.starpartsmotor.com/64211CLC%2055W%2012V%20PGJ19-2%2010X10X1%202FOSRAM.png', NULL, NULL, '64211CLC 55W 12V PGJ19-2 10X10X1 2FOSRAM | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 64211CLC 55W 12V PGJ19-2 10X10X1 2FOSRAM', 0, 1, 11, '2026-10-21 04:26:33', '2026-10-21 06:46:55'),
(41, 8, '7935YE 56W 13,5VP15D-25-120XBL1 4F', 'osram-7935ye-56w-13-5vp15d-25-120xbl1-4f', 'OSRAM 7935YE (LED T19 13.5V Yellow/Kuning)', 'Bohlam lampu utama sepeda motor tipe LED memancarkan cahaya warna kuning (Yellow) agar tembus hujan dan kabut tebal.', '• Tipe: M5/T19\r\n• Tegangan: 13.5V\r\n• Daya: 5/6 Watt\r\n• Warna Cahaya: Kuning', 'https://beta-career.starpartsmotor.com/7935YE%2056W%2013%2C5VP15D-25-120XBL1%204F.png', NULL, NULL, '7935YE 56W 13,5VP15D-25-120XBL1 4F | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 7935YE 56W 13,5VP15D-25-120XBL1 4F', 0, 1, 12, '2026-10-21 04:26:33', '2026-10-21 06:48:14'),
(42, 8, '8035BC 56W 13.5VP15D-25-120XBLI14FOSRAM', 'osram-8035bc-56w-13-5vp15d-25-120xbli14fosram', 'OSRAM 8035BC (LED T19 Eco AC/DC)', 'Lampu utama sepeda motor LED standar dari Osram dengan warna putih bersih (Cool White). Hemat daya aki.', '• Tipe: M5/T19\r\n• Tegangan: 13.5V\r\n• Daya: 5/6 Watt\r\n• Warna Cahaya: Putih (Cool White)', 'https://beta-career.starpartsmotor.com/8035BC%2056W%2013.5VP15D-25-120XBLI14FOSRAM.png', NULL, NULL, '8035BC 56W 13.5VP15D-25-120XBLI14FOSRAM | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 8035BC 56W 13.5VP15D-25-120XBLI14FOSRAM', 0, 1, 13, '2026-10-21 04:26:33', '2026-10-21 06:48:45'),
(43, 8, '881 27W 12V PGJ13', 'osram-881-27w-12v-pgj13', 'OSRAM 881 (H27W/2 12V 27W)', 'Bohlam lampu kabut (foglamp) tipe khusus 881 yang sering dijumpai pada mobil tipe Korea.', '• Tipe: 881 (H27W/2)\r\n• Tegangan: 12V\r\n• Daya: 27 Watt\r\n• Fitting: PGJ13', 'https://beta-career.starpartsmotor.com/881%2027W%2012V%20PGJ13.png', NULL, NULL, '881 27W 12V PGJ13 | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 881 27W 12V PGJ13', 0, 1, 14, '2026-10-21 04:26:33', '2026-10-21 06:49:13'),
(44, 8, '9006CLC 51W 12V P22D 10X 10X 1 2F', 'osram-9006clc-51w-12v-p22d-10x-10x-1-2f', 'OSRAM 9006 CLC (HB4 12V 51W Classic)', 'Bohlam lampu halogen tipe HB4 standar (Classic) yang umum dipakai sebagai lampu jarak dekat (low beam) atau lampu kabut.', '• Tipe: HB4 (9006)\r\n• Tegangan: 12V\r\n• Daya: 51 Watt\r\n• Fitting: P22d', 'https://beta-career.starpartsmotor.com/9006CLC%2051W%2012V%20P22D%2010X%2010X%201%202F.png', NULL, NULL, '9006CLC 51W 12V P22D 10X 10X 1 2F | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 9006CLC 51W 12V P22D 10X 10X 1 2F', 0, 1, 15, '2026-10-21 04:26:33', '2026-10-21 06:50:05'),
(45, 8, '9012CLC 55W 12V PX22D 10X10X1 2F OSRAM', 'osram-9012clc-55w-12v-px22d-10x10x1-2f-osram', 'OSRAM 9012 CLC (HIR2 12V 55W Classic)', 'Bohlam lampu utama proyektor mobil modern tipe HIR2. Memiliki output lumen lebih tinggi dari lampu halogen standar.', '• Tipe: HIR2 (9012)\r\n• Tegangan: 12V\r\n• Daya: 55 Watt\r\n• Fitting: PX22D', 'https://beta-career.starpartsmotor.com/9012CLC%2055W%2012V%20PX22D%2010X10X1%202F%20OSRAM.png', NULL, NULL, '9012CLC 55W 12V PX22D 10X10X1 2F OSRAM | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM 9012CLC 55W 12V PX22D 10X10X1 2F OSRAM', 0, 1, 16, '2026-10-21 04:26:33', '2026-10-21 06:50:36'),
(46, 8, 'BA 2525W', 'osram-ba-2525w', 'OSRAM Bilux M5 12V 25/25W', 'Lampu bohlam pijar standar daya 25 Watt untuk motor bebek seri lawas atau skuter.', '• Tipe: M5 Kaki 1\r\n• Tegangan: 12V\r\n• Daya: 25/25 Watt', 'https://beta-career.starpartsmotor.com/BA%202525W.png', NULL, NULL, 'BA 2525W | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM BA 2525W', 0, 1, 17, '2026-10-21 04:26:33', '2026-10-21 06:51:47'),
(47, 8, 'BA 3535W', 'osram-ba-3535w', 'OSRAM Bilux M5 12V 35/35W', 'Lampu bohlam pijar pengganti daya menengah (35 Watt) untuk headlamp motor bebek atau motor standar.', '• Tipe: M5 Kaki 1\r\n• Tegangan: 12V\r\n• Daya: 35/35 Watt', 'https://beta-career.starpartsmotor.com/BA%203535W.png', NULL, NULL, 'BA 3535W | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM BA 3535W', 0, 1, 18, '2026-10-21 04:26:33', '2026-10-21 06:53:55'),
(48, 8, 'H4 2525W P15D-25-1 (CB)', 'osram-h4-2525w-p15d-25-1-cb', 'Lampu Motor Halogen M5 25/25W Cool Blue', 'Bohlam motor kaki satu (M5) dengan bentuk kaca besar ala H4, warna kaca biru menghasilkan sinar keputihan.', '• Tipe: M5 (Mirip H4)\r\n• Tegangan: 12V\r\n• Daya: 25/25 Watt\r\n• Warna Cahaya: Cool Blue', 'https://beta-career.starpartsmotor.com/H4%202525W%20P15D-25-1%20(CB).png', NULL, NULL, 'H4 2525W P15D-25-1 (CB) | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM H4 2525W P15D-25-1 (CB)', 0, 1, 19, '2026-10-21 04:26:33', '2026-10-21 06:54:51'),
(49, 8, 'H4 3535W ALS', 'osram-h4-3535w-als', 'OSRAM 64185ALS (HS1/H4 35W All Season)', 'Lampu utama halogen sepeda motor sport tipe H4 varian All Season (ALS). Menghasilkan pendar kuning khas tembus hujan.', '• Tipe: H4/HS1\r\n• Tegangan: 12V\r\n• Daya: 35/35 Watt\r\n• Warna Cahaya: Kekuningan (All Season)', 'https://beta-career.starpartsmotor.com/H4%203535W%20ALS.png', NULL, NULL, 'H4 3535W ALS | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM H4 3535W ALS', 0, 1, 20, '2026-10-21 04:26:33', '2026-10-22 01:25:25'),
(50, 8, 'H4 3535W CB', 'osram-h4-3535w-cb', 'OSRAM 64185CB (HS1/H4 35W Cool Blue)', 'Lampu utama halogen sepeda motor sport tipe H4 varian Cool Blue (CB). Menghasilkan sinar putih kebiruan.', '• Tipe: H4/HS1\r\n• Tegangan: 12V\r\n• Daya: 35/35 Watt\r\n• Warna Cahaya: Putih (Cool Blue)', 'https://beta-career.starpartsmotor.com/H4%203535W%20CB.png', NULL, NULL, 'H4 3535W CB | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM H4 3535W CB', 0, 1, 21, '2026-10-21 04:26:33', '2026-10-22 01:26:10'),
(51, 8, 'H4 3535W', 'osram-h4-3535w', 'OSRAM 64185 (HS1/H4 35W Standar)', 'Bohlam halogen bening H4 standar motor, ideal sebagai suku cadang pengganti asli yang setara dengan bawaan pabrik.', '• Tipe: H4/HS1\r\n• Tegangan: 12V\r\n• Daya: 35/35 Watt\r\n• Tipe Bohlam: Halogen Standar Bening', 'https://beta-career.starpartsmotor.com/H4%203535W.png', NULL, NULL, 'H4 3535W | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM H4 3535W', 0, 1, 22, '2026-10-21 04:26:33', '2026-10-22 01:26:45'),
(52, 8, 'N6835BC 44W13.5VP15D-25-120XBLI14FNEOLX', 'osram-n6835bc-44w13-5vp15d-25-120xbli14fneolx', 'OSRAM LED Neo T19 / M5', 'Varian lampu LED modern penerus seri T19 M5 untuk motor bebek dan matic, cahaya optimal anti panas.', '• Tipe: M5/T19\r\n• Tegangan: 13.5V\r\n• Daya: 4 Watt\r\n• Tipe Bohlam: LED', 'https://beta-career.starpartsmotor.com/N6835BC%2044W13.5VP15D-25-120XBLI14FNEOLX.png', NULL, NULL, 'N6835BC 44W13.5VP15D-25-120XBLI14FNEOLX | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM N6835BC 44W13.5VP15D-25-120XBLI14FNEOLX', 0, 1, 23, '2026-10-21 04:26:33', '2026-10-22 01:27:30'),
(53, 8, 'P215W', 'osram-p215w', 'OSRAM 7528 (P21/5W Stop Lamp)', 'Bohlam lampu belakang (Tail Light / Stop Light) dua filamen. Digunakan untuk lampu senja dan rem sekaligus.', '• Tipe: P21/5W (Kaki 2)\r\n• Tegangan: 12V\r\n• Daya: 21 Watt (Rem) / 5 Watt (Senja)', 'https://beta-career.starpartsmotor.com/P215W.png', NULL, NULL, 'P215W | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM P215W', 0, 1, 24, '2026-10-21 04:26:33', '2026-10-22 01:28:25'),
(54, 8, 'OSRAM HALOGEN STANDAR BA 353W', 'osram-halogen-standar-ba-353w', 'OSRAM Halogen Bilux 35/35W (Typo M5/H4)', 'Lampu bohlam halogen universal pengganti untuk lampu depan sepeda motor. (Kemungkinan sistem typo dari 35/35W).', '• Tegangan: 12V\r\n• Daya: 35/35 Watt\r\n• Tipe Bohlam: Halogen Standar', 'https://beta-career.starpartsmotor.com/OSRAM%20HALOGEN%20STANDAR%20BA%20353W.png', NULL, NULL, 'OSRAM HALOGEN STANDAR BA 353W | OSRAM | PT Star Parts Motor', NULL, 'Lampu OSRAM OSRAM HALOGEN STANDAR BA 353W', 0, 1, 25, '2026-10-21 04:26:33', '2026-10-22 01:40:31');

-- --------------------------------------------------------

--
-- Struktur dari tabel `product_categories`
--

CREATE TABLE `product_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(180) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `product_categories`
--

INSERT INTO `product_categories` (`id`, `name`, `slug`, `description`, `image`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Ban Motor FDR', 'ban-motor-fdr', 'Produk ban motor FDR untuk berbagai kebutuhan kendaraan.', NULL, 1, 1, '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(2, 'Lampu OSRAM', 'lampu-osram', 'Produk pencahayaan kendaraan OSRAM.', NULL, 2, 1, '2026-10-05 04:21:40', '2026-10-05 04:21:40'),
(3, 'Tayori', 'tayori', 'Produk otomotif dan sparepart Tayori.', 'uploads/categories/tayori-cabt-nobg_20261022153733_3ad1144b.png', 3, 1, '2026-10-05 04:21:40', '2026-10-22 08:37:36'),
(4, 'Rakuda', 'rakuda', 'Produk baterai dan kebutuhan otomotif Rakuda.', NULL, 4, 1, '2026-10-05 04:21:40', '2026-10-19 01:23:02'),
(5, 'FDR Tire', 'fdr-tire', 'Lini ban FDR untuk pemakaian harian, sport touring, dan berbagai kebutuhan berkendara.', 'uploads/general/display-ban-fdr.webp', 3, 1, '2026-10-19 03:48:24', '2026-10-19 03:48:24'),
(6, 'FDR Ultimate', 'fdr-ultimate', 'Lini FDR Ultimate dengan fokus kompon dan performa untuk grip serta touring.', 'uploads/categories/fdr-tire-ultimate-logo-png-seeklogo-425601_20261031132315_3f64acfd.png', 2, 1, '2026-10-19 03:48:24', '2026-10-31 06:23:15'),
(7, 'FDR Champion', 'fdr-champion', 'Lini ban FDR Champion untuk kebutuhan balap dan performa lintasan.', 'uploads/categories/logo-champion-nobg_20261031132157_e7d08db3.png', 1, 1, '2026-10-19 03:48:24', '2026-10-31 06:21:57'),
(8, 'OSRAM', 'osram', 'Katalog produk lampu OSRAM. Deskripsi dan spesifikasi tiap produk dapat dilengkapi melalui admin.', 'https://beta-career.starpartsmotor.com/OHS70.png', 4, 1, '2026-10-21 04:26:33', '2026-10-21 04:26:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `site_settings`
--

CREATE TABLE `site_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `setting_key` varchar(150) NOT NULL,
  `setting_value` longtext DEFAULT NULL,
  `setting_type` enum('text','textarea','number','image','url','email','phone','html') NOT NULL DEFAULT 'text',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `site_settings`
--

INSERT INTO `site_settings` (`id`, `setting_key`, `setting_value`, `setting_type`, `created_at`, `updated_at`) VALUES
(1, 'site_name', 'PT Star Parts Motor', 'text', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(2, 'site_tagline', 'Operational Excellence', 'text', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(3, 'site_description', 'Distributor dan partner distribusi produk otomotif berkualitas.', 'textarea', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(4, 'site_logo', '', 'image', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(5, 'site_favicon', '', 'image', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(6, 'phone_primary', '+62226036801', 'phone', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(7, 'phone_secondary', '', 'phone', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(8, 'whatsapp', '08112103384', 'phone', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(9, 'email', '', 'email', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(10, 'address', 'Jl. Soekarno-Hatta No.159, Babakan Ciparay, Kec. Babakan Ciparay, Kota Bandung, Jawa Barat 40223', 'textarea', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(11, 'google_maps_url', '', 'url', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(12, 'facebook_url', 'https://www.facebook.com/starpartsjabar', 'url', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(13, 'instagram_url', 'https://www.instagram.com/starparts_jabar/?hl=en', 'url', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(14, 'youtube_url', 'https://youtube.com/@starpartsmotorjawabarat7986?si=WBnpimqLeKHqQqQz', 'url', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(15, 'tiktok_url', 'https://www.tiktok.com/@starpartsmotor?is_from_webapp=1&sender_device=pc', 'url', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(16, 'footer_text', '© PT Star Parts Motor', 'text', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(17, 'hero_title', 'Partner Distribusi Otomotif Terpercaya', 'text', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(18, 'hero_subtitle', 'Menyediakan produk berkualitas dan layanan distribusi profesional untuk kebutuhan otomotif.', 'textarea', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(19, 'hero_button_text', 'Lihat Produk', 'text', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(20, 'hero_button_url', 'products.php', 'url', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(21, 'about_title', 'Tentang Star Parts Motor', 'text', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(22, 'about_content', 'PT STAR PARTS MOTOR merupakan distributor profesional yang bergerak di bidang penyediaan ban luar, ban dalam, serta spareparts kendaraan roda dua (2W) dan roda empat (4W). Berdiri sejak 19 September 2005 di Jalan Raya Holis, kami saat ini dipercaya oleh PT Suryaraya Rubberindo Industries (SRI) untuk mendistribusikan produk FDR di area Jawa Barat Bagian Selatan, meliputi Bandung, Garut, Tasikmalaya, Ciamis, Pangandaran, hingga Sukabumi.\r\n\r\nSeiring dengan pesatnya peningkatan permintaan dari mitra bisnis, operasional kami sempat berpindah ke kawasan Pergudangan Cibolerang guna mengakomodasi kapasitas yang lebih besar. Kini, Star Parts Motor berdiri kokoh di fasilitas gedung baru yang beralamat di Jalan Soekarno Hatta No. 159 A, Babakan Ciparay, Kota Bandung.', 'html', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(23, 'about_image', '', 'image', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(24, 'vision', 'Menjadi perusahaan distibusi sparepart kendaraan bermotor yang berkomitmen, terdepan, terpercaya dan berorientasi pada kepuasaan pelanggan', 'textarea', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(25, 'mission', '1. Menyediakan produk sparepart kendaraan bermotor yang berkualitas dengan harga kompetitif\r\n2. Membangun jaringan distribusi yang cepat, tepat, dan menjangkau seluruh wilayah\r\n3. Memberikan pelayanan terbaik dan solusi bagi pelanggan\r\n4. Mengembangkan SDM yang berintegritas & profesional', 'textarea', '2026-10-05 04:21:39', '2026-11-20 02:44:18'),
(26, 'stat_years', '20+', 'text', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(27, 'stat_partners', '1000+', 'text', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(28, 'stat_regions', 'Jawa Barat', 'text', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(29, 'stat_products', '100+', 'text', '2026-10-05 04:21:39', '2026-10-05 04:21:39'),
(30, 'home_page_title', 'PT Star Parts Motor | Distributor Produk Otomotif', 'text', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(31, 'home_page_description', 'PT Star Parts Motor sebagai partner distribusi produk otomotif berkualitas untuk kebutuhan bisnis dan kendaraan.', 'textarea', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(32, 'home_og_image', '', 'image', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(33, 'products_page_title', 'Produk | PT Star Parts Motor', 'text', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(34, 'products_page_description', 'Jelajahi katalog produk otomotif Star Parts Motor dari berbagai brand dan kategori.', 'textarea', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(35, 'products_og_image', '', 'image', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(36, 'news_og_image', '', 'image', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(37, 'contact_page_title', 'Hubungi Kami | PT Star Parts Motor', 'text', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(38, 'contact_page_description', 'Hubungi PT Star Parts Motor untuk informasi produk, distribusi, dan peluang kerja sama.', 'textarea', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(39, 'contact_image', '', 'image', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(40, 'privacy_page_title', 'Privacy Policy | PT Star Parts Motor', 'text', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(41, 'privacy_page_description', 'Kebijakan privasi dan penggunaan data pada website PT Star Parts Motor.', 'textarea', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(42, 'terms_page_title', 'Terms & Conditions | PT Star Parts Motor', 'text', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(43, 'terms_page_description', 'Syarat dan ketentuan penggunaan website PT Star Parts Motor.', 'textarea', '2026-10-08 04:20:32', '2026-10-08 04:20:32'),
(44, 'site_author', 'PT Star Parts Motor', 'text', '2026-10-08 04:20:41', '2026-10-08 04:20:41'),
(45, 'meta_title', 'PT Star Parts Motor | Distributor Produk Otomotif', 'text', '2026-10-08 04:20:41', '2026-11-20 02:44:18'),
(46, 'meta_description', 'PT Star Parts Motor sebagai partner distribusi produk otomotif berkualitas untuk kebutuhan bisnis dan kendaraan.', 'textarea', '2026-10-08 04:20:41', '2026-11-20 02:44:18'),
(47, 'meta_keywords', 'ban motor, sparepart motor, distributor otomotif, Star Parts Motor, Distributor ban FDR, Distributor Ban Motor Jawa Barat', 'text', '2026-10-08 04:20:41', '2026-11-20 02:44:18'),
(48, 'news_page_title', 'Berita & Aktivitas | PT Star Parts Motor', 'text', '2026-10-08 04:20:41', '2026-10-08 04:20:41'),
(49, 'news_page_description', 'Berita, informasi produk, aktivitas dan perkembangan terbaru PT Star Parts Motor.', 'textarea', '2026-10-08 04:20:41', '2026-10-08 04:20:41'),
(50, 'about_page_title', 'Tentang Kami | PT Star Parts Motor', 'text', '2026-10-08 04:20:41', '2026-10-08 04:20:41'),
(51, 'about_page_description', 'Mengenal PT Star Parts Motor sebagai partner distribusi produk otomotif.', 'textarea', '2026-10-08 04:20:41', '2026-10-08 04:20:41'),
(52, 'career_page_title', 'Karir | PT Star Parts Motor', 'text', '2026-10-08 04:20:41', '2026-10-08 04:20:41'),
(53, 'career_page_description', 'Peluang karir dan informasi bergabung bersama PT Star Parts Motor.', 'textarea', '2026-10-08 04:20:41', '2026-10-08 04:20:41'),
(54, 'about_history_title', 'Membangun Distribusi yang Berkelanjutan', 'text', '2026-10-08 04:20:41', '2026-10-08 04:20:41'),
(55, 'about_history_content', '', 'html', '2026-10-08 04:20:41', '2026-10-08 04:20:41'),
(56, 'about_commitment_title', 'Komitmen Kami', 'text', '2026-10-08 04:20:41', '2026-10-08 04:20:41'),
(57, 'about_commitment_content', '', 'html', '2026-10-08 04:20:41', '2026-10-08 04:20:41'),
(72, 'image_webp_quality', '82', 'number', '2026-10-08 04:20:53', '2026-10-08 04:20:53'),
(73, 'image_variant_widths', '480,768,1200,1600,1920', 'text', '2026-10-08 04:20:53', '2026-10-08 04:20:53'),
(74, 'content_editor_note', 'Gunakan konten yang jelas, orisinal, dan membantu calon pelanggan.', 'text', '2026-10-08 04:21:01', '2026-10-08 04:21:01'),
(76, 'cta_title_prefix', 'Siap Menjadi', 'text', '2026-10-08 04:21:08', '2026-10-08 04:21:08'),
(77, 'cta_title_highlight', 'Mitra Star Parts Motor?', 'text', '2026-10-08 04:21:08', '2026-10-08 04:21:08'),
(78, 'cta_text', 'Mari bangun kerja sama jangka panjang dan tumbuh bersama dalam industri otomotif.', 'textarea', '2026-10-08 04:21:08', '2026-10-08 04:21:08'),
(79, 'cta_whatsapp_text', 'Hubungi via WhatsApp', 'text', '2026-10-08 04:21:08', '2026-10-08 04:21:08'),
(80, 'cta_button_text', 'Hubungi Kami', 'text', '2026-10-08 04:21:08', '2026-10-08 04:21:08'),
(81, 'cta_button_url', 'contact.php', 'url', '2026-10-08 04:21:08', '2026-10-08 04:21:08'),
(83, 'about_page_heading', 'Membangun Distribusi Otomotif yang Lebih Baik', 'text', '2026-10-20 02:06:42', '2026-10-20 02:06:42'),
(84, 'about_page_intro', 'Kenali PT Star Parts Motor dan komitmen kami dalam mendukung kebutuhan distribusi serta kerja sama di industri otomotif.', 'textarea', '2026-10-20 02:06:42', '2026-10-20 02:06:42'),
(87, 'linkedin_url', 'https://www.linkedin.com/company/pt-star-parts-motor/home/', 'text', '2026-10-22 04:43:59', '2026-11-20 02:44:18'),
(88, 'distribution_title', 'Jaringan Distribusi Kami', 'text', '2026-10-22 04:43:59', '2026-11-20 02:44:18'),
(89, 'distribution_content', 'PT Star Parts Motor memiliki jaringan distribusi otomotif yang terintegrasi untuk memastikan kelancaran suplai ke bengkel mitra dan jaringan ritel. Cakupan wilayah layanan resmi kami meliputi:\r\n\r\n• Jawa Barat Selatan: Distributor Resmi Ban Motor FDR.\r\n• Seluruh Jawa Barat: Distributor Utama produk Osram, Tayori, Rotary, dan HQ Federal.\r\n\r\nKami berkomitmen memberikan layanan pengiriman yang cepat dan andal untuk mendukung pertumbuhan bisnis mitra kami di wilayah tersebut.', 'text', '2026-10-22 04:43:59', '2026-11-20 02:44:18'),
(90, 'ecom_vat_rate', '11', 'number', '2026-11-24 03:52:48', '2026-11-24 03:52:48'),
(91, 'ecom_reservation_minutes', '45', 'number', '2026-11-24 03:52:48', '2026-11-24 03:52:48'),
(92, 'ecom_currency', 'IDR', 'text', '2026-11-24 03:52:48', '2026-11-24 03:52:48');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_affiliates`
--

CREATE TABLE `spm_affiliates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `affiliate_code` varchar(20) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(40) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `social_platform` varchar(40) NOT NULL DEFAULT 'other',
  `social_profile_url` varchar(500) NOT NULL,
  `status` enum('pending','approved','rejected','suspended') NOT NULL DEFAULT 'pending',
  `commission_rate` decimal(5,2) NOT NULL DEFAULT 5.00,
  `payout_method` varchar(30) DEFAULT NULL,
  `payout_account_name` varchar(150) DEFAULT NULL,
  `payout_account_number` varchar(100) DEFAULT NULL,
  `payout_bank` varchar(100) DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_affiliates`
--

INSERT INTO `spm_affiliates` (`id`, `affiliate_code`, `full_name`, `email`, `phone`, `password_hash`, `social_platform`, `social_profile_url`, `status`, `commission_rate`, `payout_method`, `payout_account_name`, `payout_account_number`, `payout_bank`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 'STAR3DC0', 'tama harsa', 'pratamahm@gmail.com', '6283849973128', '$2y$10$/GDB9tmQ80/3F6cdqMQ5ZesV/2Tsmk/3JxuilAvHuTpRtflspqrhy', 'tiktok', 'https://instagram.com/tamaakai', 'approved', 5.00, NULL, NULL, NULL, NULL, '2026-12-07 03:29:50', '2026-12-01 03:24:15', '2026-12-07 03:29:50'),
(2, 'A82BF', 'Anne', 'yoane@fekon.uniga.ac.id', '6285179789986', '$2y$10$Pe.aJ/vpP7rDxkRcBWIcqe2NBK3SGDUgElJN9XdJgbz419L2MVIVO', 'other', '', 'approved', 5.00, NULL, NULL, NULL, NULL, NULL, '2026-12-03 01:33:44', '2026-12-03 01:35:06');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_affiliate_clicks`
--

CREATE TABLE `spm_affiliate_clicks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `affiliate_id` bigint(20) UNSIGNED NOT NULL,
  `referral_code` varchar(20) NOT NULL,
  `landing_path` varchar(500) NOT NULL DEFAULT '/',
  `referrer_host` varchar(190) DEFAULT NULL,
  `utm_source` varchar(100) DEFAULT NULL,
  `utm_medium` varchar(100) DEFAULT NULL,
  `utm_campaign` varchar(150) DEFAULT NULL,
  `visitor_hash` char(64) NOT NULL,
  `checkout_started_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_affiliate_orders`
--

CREATE TABLE `spm_affiliate_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `affiliate_id` bigint(20) UNSIGNED NOT NULL,
  `order_ref` varchar(80) NOT NULL,
  `order_total` decimal(18,2) NOT NULL DEFAULT 0.00,
  `commission_rate` decimal(5,2) NOT NULL DEFAULT 5.00,
  `commission_amount` decimal(18,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending_review','approved','rejected','paid') NOT NULL DEFAULT 'pending_review',
  `verification_note` varchar(500) DEFAULT NULL,
  `payout_request_id` bigint(20) UNSIGNED DEFAULT NULL,
  `verified_by` int(10) UNSIGNED DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_affiliate_payouts`
--

CREATE TABLE `spm_affiliate_payouts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `affiliate_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(18,2) NOT NULL DEFAULT 0.00,
  `payout_method` varchar(30) NOT NULL,
  `account_name` varchar(150) NOT NULL,
  `account_number` varchar(100) NOT NULL,
  `bank_name` varchar(100) DEFAULT NULL,
  `status` enum('pending','approved','paid','rejected') NOT NULL DEFAULT 'pending',
  `scheduled_for` datetime DEFAULT NULL,
  `admin_note` varchar(500) DEFAULT NULL,
  `requested_at` datetime NOT NULL DEFAULT current_timestamp(),
  `processed_at` datetime DEFAULT NULL,
  `processed_by` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_affiliate_social_accounts`
--

CREATE TABLE `spm_affiliate_social_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `affiliate_id` bigint(20) UNSIGNED NOT NULL,
  `platform` varchar(40) NOT NULL DEFAULT 'other',
  `account_label` varchar(100) DEFAULT NULL,
  `profile_url` varchar(500) NOT NULL,
  `url_hash` char(64) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_affiliate_social_accounts`
--

INSERT INTO `spm_affiliate_social_accounts` (`id`, `affiliate_id`, `platform`, `account_label`, `profile_url`, `url_hash`, `created_at`) VALUES
(1, 1, 'tiktok', NULL, 'https://instagram.com/tamaakai', '6862b7bf994f9dcdd10fcce0d01b2c04c70ddfca14ecac80674fc6f07ce88741', '2026-12-01 04:02:47');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_affiliate_verifications`
--

CREATE TABLE `spm_affiliate_verifications` (
  `affiliate_id` bigint(20) UNSIGNED NOT NULL,
  `ktp_number` varchar(40) DEFAULT NULL,
  `npwp_number` varchar(40) DEFAULT NULL,
  `ktp_file_path` varchar(500) DEFAULT NULL,
  `npwp_file_path` varchar(500) DEFAULT NULL,
  `whatsapp_status` enum('pending','verified','rejected') NOT NULL DEFAULT 'pending',
  `document_status` enum('incomplete','pending','verified','rejected') NOT NULL DEFAULT 'incomplete',
  `admin_note` varchar(500) DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `verified_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_customers`
--

CREATE TABLE `spm_ecom_customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_type` enum('b2c','b2b') NOT NULL DEFAULT 'b2c',
  `company_name` varchar(190) DEFAULT NULL,
  `contact_name` varchar(190) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(40) NOT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `account_status` enum('active','pending','rejected') NOT NULL DEFAULT 'active',
  `price_group` varchar(80) NOT NULL DEFAULT 'retail',
  `tax_number` varchar(80) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_discount_rules`
--

CREATE TABLE `spm_ecom_discount_rules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(190) NOT NULL,
  `target_type` enum('product','category','brand','product_type','price_group','customer') NOT NULL,
  `target_value` varchar(190) NOT NULL,
  `discount_type` enum('percent','fixed') NOT NULL DEFAULT 'percent',
  `discount_value` decimal(18,2) NOT NULL DEFAULT 0.00,
  `min_qty` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `priority` int(11) NOT NULL DEFAULT 10,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_orders`
--

CREATE TABLE `spm_ecom_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_no` varchar(40) NOT NULL,
  `public_token` char(64) NOT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `customer_type` enum('guest','b2c','b2b') NOT NULL DEFAULT 'guest',
  `customer_name` varchar(190) NOT NULL,
  `company_name` varchar(190) DEFAULT NULL,
  `customer_email` varchar(190) NOT NULL,
  `customer_phone` varchar(40) NOT NULL,
  `delivery_method` enum('pickup','courier_manual') NOT NULL DEFAULT 'pickup',
  `shipping_address` text DEFAULT NULL,
  `shipping_city` varchar(120) DEFAULT NULL,
  `shipping_province` varchar(120) DEFAULT NULL,
  `shipping_postal_code` varchar(20) DEFAULT NULL,
  `customer_note` text DEFAULT NULL,
  `subtotal` decimal(18,2) NOT NULL DEFAULT 0.00,
  `discount_total` decimal(18,2) NOT NULL DEFAULT 0.00,
  `shipping_cost` decimal(18,2) NOT NULL DEFAULT 0.00,
  `grand_total` decimal(18,2) NOT NULL DEFAULT 0.00,
  `order_status` enum('awaiting_shipping_quote','pending_payment','paid','processing','shipped','completed','cancelled','expired') NOT NULL DEFAULT 'pending_payment',
  `payment_status` enum('unpaid','pending','paid','expired','failed','refunded') NOT NULL DEFAULT 'unpaid',
  `expires_at` datetime DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_order_items`
--

CREATE TABLE `spm_ecom_order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED DEFAULT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sap_item_code` varchar(100) DEFAULT NULL,
  `product_name` varchar(200) NOT NULL,
  `variant_name` varchar(190) NOT NULL,
  `type_key` varchar(150) DEFAULT NULL,
  `quantity` int(10) UNSIGNED NOT NULL,
  `unit_price` decimal(18,2) NOT NULL,
  `unit_discount` decimal(18,2) NOT NULL DEFAULT 0.00,
  `line_total` decimal(18,2) NOT NULL,
  `discount_rule_name` varchar(190) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_payments`
--

CREATE TABLE `spm_ecom_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(40) NOT NULL DEFAULT 'xendit',
  `reference_id` varchar(80) NOT NULL,
  `payment_session_id` varchar(100) DEFAULT NULL,
  `payment_link_url` text DEFAULT NULL,
  `amount` decimal(18,2) NOT NULL,
  `payment_status` varchar(40) NOT NULL DEFAULT 'created',
  `raw_response` mediumtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_sap_items`
--

CREATE TABLE `spm_ecom_sap_items` (
  `item_code` varchar(100) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `brand` varchar(150) DEFAULT NULL,
  `item_group` varchar(190) DEFAULT NULL,
  `het` decimal(18,2) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_synced_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_ecom_sap_items`
--

INSERT INTO `spm_ecom_sap_items` (`item_code`, `item_name`, `brand`, `item_group`, `het`, `is_active`, `last_synced_at`) VALUES
('01CAB3501', 'CAIRAN ANTI BOCOR 350ML', 'M ONE', 'M-ONE', NULL, 1, '2026-12-10 09:57:29'),
('01CAB5002', 'CAIRAN ANTI BOCOR 500ML', 'M ONE', 'M-ONE', NULL, 1, '2026-12-10 09:57:29'),
('01IR14001', 'IRC TT 70/90-14 NF59', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR14002', 'IRC TT 80/90-14 NR76', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR14005', 'IRC TT 90/80-14 NR76', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR14006', 'IRC TL 80/90-14 NF66', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR16001', 'IRC TT 70/90-16 NR72', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR16002', 'IRC TT 80/90-16 NR72', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR17001', 'IRC TT 250-17 NF47', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR17004', 'IRC TT 70/90-17 NR69', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR17005', 'IRC TT 80/90-17 NR69', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR17006', 'IRC TT 70/90-17 NR73', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR17007', 'IRC TT 80/90-17NR73', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR17008', 'IRC TT 80/90-17 NR78Y', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR17009', 'IRC TT 70/90-17 NR72', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR17010', 'IRC TT 80/90-17 NR72', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR17011', 'IRC TL 100/80-17 RX-01 F', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR18005', 'IRC TT 100/90 18 NR25', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01IR18006', 'IRC TL 130/70-17 RX-01R', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01MIC14001', '80/90-14 TL PILOT STREET', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01MIC14002', '90/90-14 TL PILOT STREET', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01MIC14011', '80/80-14 TL M29S', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01MIC14012', '90/80-14 TL M29S', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01MIC14021', '110/80-14 TL M45', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01MIC14031', 'MICHELLIN 90/80-14 TL CITY GP', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01MIC14032', 'MICHELLIN 80/90-14 TL CITY GP', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01MIC14033', 'MICHELLIN 90/90-14 TL CITY GP', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01MIC17001', '70/90-17 TL PILOT SPORTY', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01MIC17002', '80/90-17 TL PILOT SPORTY', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('01MIC17003', '90/80-17 TL PILOT SPORTY', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('020016', 'MICHELIN 100/80-14 48P PILOT STREET TL', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14001', 'CORSA TL S-01 70/90-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14002', 'CORSA TL S-01 80/90-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14003', 'CORSA TL S-01 90/90-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14004', 'CORSA TL S-33 100/80-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14005', 'CORSA TL S-33 110/80-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14006', 'CORSA TL S-33 80/80-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14007', 'CORSA TL S-33 90/80-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14010', 'CORSA TL SS-R 70/90-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14011', 'CORSA TL SS-R 80/90-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14012', 'CORSA TL SS-R 90/90-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14013', 'CORSA TL R-46 90/80-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14014', 'CORSA TL R26 80/80-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14015', 'CORSA TL R26 90/80-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14016', 'CORSA TL R26 100/80-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO14017', 'CORSA TL S22 80/90-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO16001', 'CORSA TL S22 70/90-16', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO16002', 'CORSA TL S22 80/90-16', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO16003', 'CORSA TL S22 90/90-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17001', 'CORSA TL S-123 70/90-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17002', 'CORSA TL S-123 80/90-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17003', 'CORSA TL S-123 90/70-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17010', 'CORSA TL S-01 100/80-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17011', 'CORSA TL S-01 70/90-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17012', 'CORSA TL S-01 80/90-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17013', 'CORSA TL S-123 100/70-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17014', 'CORSA TL S-123 110/70-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17015', 'CORSA TL S-01 90/80-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17016', 'CORSA TL S-123 120/70-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17017', 'CORSA TL S-123 100/90-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17018', 'CORSA TL S-123 130/70-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17019', 'CORSA TL R93 120/60-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17020', 'CORSA TL R93 150/60-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17021', 'CORSA TL R99 90/80-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17022', 'CORSA TL R99 100/80-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17023', 'CORSA TL R99 130/70-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17027', 'CORSA TL S-33 80/80-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02CO17028', 'CORSA TL S-33 90/80-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14001', 'ZENEOS TL ZN75 80/80-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14002', 'ZENEOS TL ZN75 90/80-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14003', 'ZENEOS TL ZN88 70/90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14004', 'ZENEOS TL ZN88 80/90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14005', 'ZENEOS TL ZN88 90-90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14006', 'ZENEOS TL ZN61 70/90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14007', 'ZENEOS TL ZN61 80/90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14008', 'ZENEOS TL ZN61 90/90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14009', 'ZENEOS TL ZN62 80/80-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14010', 'ZENEOS TL ZN62 90/80-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14011', 'ZENEOS TL ZN62 100/80-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14012', 'ZENEOS TL ZN62 120/70-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14013', 'ZENEOS TL ZN77 70/90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14014', 'ZENEOS TL ZN77 80/90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14015', 'ZENEOS TL ZN77 90/90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14016', 'ZENEOS TL ZN88 70/80-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14017', 'ZENEOS TL TURINO 80/90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14018', 'ZENEOS TL TURINO 90/90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14019', 'ZENEOS TL TURINO 100/90-14', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14020', 'ZENEOS TL TURINO ZN33 120/70-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14021', 'ZENEOS TL ZN62 130/60-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14022', 'ZENEOS TL TURINO ZN33 150/60-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE14023', 'ZENEOS TL ZN62 160/60-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17001', 'ZENEOS TL ZN75 80/80-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17002', 'ZENEOS TL ZN75 90/80-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17003', 'ZENEOS TL ZN88 70/90-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17004', 'ZENEOS TL ZN88 80/90-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17005', 'ZENEOS TL ZN88 90/90-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17006', 'ZENEOS TL ZN62 80/80-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17007', 'ZENEOS TL ZN62 90/80-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17008', 'ZENEOS TL ZN62 120/70-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17009', 'ZENEOS TL ZN62 150/60-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17010', 'ZENEOS TL ZN75 70/80-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17011', 'ZENEOS TL ZN75 80/90-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17012', 'ZENEOS TL ZN75 100/70-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17013', 'ZENEOS TL ZN77 70/90-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17014', 'ZENEOS TL ZN77 80/90-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17015', 'ZENEOS TL ZN77 90/90-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17016', 'ZENEOS TL ZN88 70/80-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17017', 'ZENEOS TL ZN88 80/80-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17018', 'ZENEOS TL ZN88 100/70-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17019', 'ZENEOS TL ZN91 150/60-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17020', 'ZENEOS TL TURINO 110/70-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('02ZE17021', 'ZENEOS TL TURINO 130/70-17', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('03IR14001', 'IRC TUBE 70.90-14', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('03IR14002', 'IRC TUBE 80.90-14', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('03IR14003', 'IRC TUBE 90.90-14', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('03IR16001', 'IRC TUBE 70.90-16', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('03IR16002', 'IRC TUBE 80.90-16', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('03IR17001', 'IRC TUBE 225.250-17 (70.90-17)', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('03IR17002', 'IRC TUBE 275-17 (80.90-17)', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('03IR18001', 'IRC TUBE 225.250-18', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('03IR18002', 'IRC TUBE 275.300-18', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('03IR18003', 'IRC TUBE 275-18', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('03IR18004', 'IRC TUBE 325.400-18', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('10001', 'TOP 1 SMO MC 20W-50 - PURPLE - 800CC - 24 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10004', 'TOP 1 SMO MC EVOLUTION 15W-50 - NATURAL - 800CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10014', 'TOP 1 ACTION PLUS 10W-40 - NATURAL - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10025', 'TOP 1 EVOLUTION RACING 10W-60 - NATURAL - 1 LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10034', 'TOP 1 SMO HP PLUS 10W-40 - NATURAL - 1 LT - 24 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10036', 'TOP 1 SMO HP PLUS 10W-30 - NATURAL - 1 LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10037', 'TOP 1 EVOLUTION 5W-40 - NATURAL - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10049', 'TOP 1 HEAVY DUTY GREASE (LITHIUM) - BROWN - 1 LBS - 24 CUP', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10050', 'TOP 1 HI TEMP GREASE - BLUE - 15.91 KG - 1 PAIL', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10051', 'TOP 1 CHASIS GREASE - BROWN - 1 LBS - 24 CUP', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10055', 'TOP 1 HI TEMP GREASE - BLUE - 1 LBS - 24 CUP', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10056', 'TOP 1 BRAKE FLUID DOT 3 (CLEAR) - CLEAR - 300 ML - 24 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10057', 'TOP 1 BRAKE FLUID (RED) - RED - 300 ML - 24 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10058', 'TOP 1 CARZ INJECTOR & CARBURETOR CLEANER - CLEAR - 326 GR - 12 SPRAY CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10059', 'TOP 1 POWER BOOSTER - NATURAL - 500 ML - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10060', 'TOP 1 POWER STEERING FLUID - RED - 300 ML - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10064', 'TOP 1 RUST GUARD 80 - NATURAL - 326 GR - 12 SPRAY CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10135', 'TOP 1 ACTION PLUS 10W-40 - NATURAL - 800 CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10142', 'TOP 1 ACTION MATIC 20W-40 - NATURAL - 800 CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10153', 'TOP 1 ACTION MATIC 10W-30 - NATURAL - 800 CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10154', 'TOP 1 ACTION 20W-40 - NATURAL - 800 CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10155', 'TOP 1 EVOLUTION 5W-30 - NATURAL - 1 LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10157', 'TOP 1 2T LOW SMOKE - NATURAL - 700 CC - 24 BOTTLE', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10161', 'TOP 1 SMO EVOLUTION 0W-40 - NATURAL - 4LT - 6 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10169', 'TOP 1 BRAKE FLUID DOT 4 (CLEAR) - CLEAR - 50 ML - 24 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10172', 'TOP 1 SYNTHETIC CHAIN WAX - CLEAR - 400 ML - 12 SPRAY CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10173', 'TOP 1 SYNTHETIC CHAIN WAX - CLEAR - 82 ML - 24 SPRAY CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10180', 'TOP 1 SMO HP 20W-50 - GREEN - 1 LT - 24 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10181', 'TOP 1 SDO HD PLUS 10W-30 - NATURAL - 5 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10182', 'TOP 1 EVOLUTION 5W-30 - NATURAL - 4 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10183', 'TOP 1 EVOLUTION 5W-50 - NATURAL - 4 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10186', 'TOP 1 ACTION PLUS 10W-30 - NATURAL - 800 CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10187', 'TOP 1 SMO HP 20W-50 - GREEN - 4 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10194', 'TOP 1 ATF DEXTRON III - RED - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10197', 'TOP 1 SGO 80W-90 -  - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10201', 'TOP 1 BRAKE FLUID (RED) - RED - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10202', 'TOP 1 SDO HD NEW 15W-40 - NATURAL - 5 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10204', 'TOP 1 EVOLUTION DIESEL 5W-40 - NATURAL - 5 LT - 4 GALON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10207', 'TOP 1 EVOLUTION 5W-40 - NATURAL - 4 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10209', 'TOP 1 SDO HD PLUS 10W-30 - NATURAL - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10210', 'TOP 1 SDO HD NEW 15W-40 - NATURAL - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10212', 'TOP 1 SMO HP PLUS 10W-40 - NATURAL - 4 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10213', 'TOP 1 SMO HP PLUS 10W-30 - NATURAL - 4 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10214', 'TOP 1 ACTION 20W-50 - NATURAL - 800 CC - 24 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10216', 'TOP 1 SMO MC 20W-50 - PURPLE - 1 LT - 24 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10218', 'TOP 1 EVOLUTION DIESEL 5W-40 - NATURAL - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10227', 'TOP 1 ATF MV - RED - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10228', 'TOP 1 EVOLUTION MOTO 10W-30 - NATURAL - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10233', 'TOP 1 SDO HD 15W-40 - GREEN - 1 LT - 24 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10234', 'TOP 1 CHASIS GREASE (BROWN) - BROWN - 15 KG - 1 PAIL', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10235', 'TOP 1 CHASIS GREASE (GREEN) - GREEN - 1 LBS - 24 CUP', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10238', 'TOP 1 MOTORCYCLE POWER BOOSTER -  - 50 ML - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10240', 'TOP 1 ACTION MATIC 10W-40 - NATURAL - 1 LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10244', 'TOP 1 ACTION MATIC GEAR OIL - NATURAL - 100 ML - 24 BOTTLE', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10245', 'TOP 1 BRAKE FLUID (RED) - RED - 50 ML - 24 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10272', 'TOP 1 ACTION MATIC 10W-40 - NATURAL - 800 CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10305', 'TOP 1 BRAKE FLUID DOT 3 (CLEAR) - CLEAR - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10306', 'TOP 1 BRAKE FLUID DOT 3 (CLEAR) - CLEAR - 50 ML - 24 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10307', 'TOP 1 SUPER CHAIN CLEANER -  - 150 ML - 24 SPRAY', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10308', 'TOP 1 MC BEARING GREASE - DARK RED - 250 GR - 12 CUP', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10309', 'TOP 1 SMO HP SPORT 15W-50 - NATURAL - 1 LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10310', 'TOP 1 SMO HP SPORT 15W-50 - NATURAL - 4 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10312', 'TOP 1 SGO MB 90 - RED - 1 LT - 24 CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10313', 'TOP 1 SGO HD 140 - RED - 1 LT - 24 CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10315', 'TOP 1 SMO EVOLUTION OEM SERIES IV 5W-30 - NATURAL - 4LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10317', 'TOP 1 SGO LSD 75W-90 - NATURAL - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10319', 'TOP 1 SMO HP PLUS 5W-30 - NATURAL - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10320', 'TOP 1 HP PLUS 5W/30 4 GLN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10323', 'TOP 1 EVOLUTION OEM SERIES I 5W-40 - NATURAL - 4 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10325', 'TOP 1 EVOLUTION OEM SERIES IV 5W-40 - NATURAL - 4 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10329', 'TOP 1 POWER BOOSTER DIESEL - NATURAL - 500 ML - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10330', 'TOP 1 ZENZATION 10W-40 - NATURAL - 4 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10331', 'TOP 1 SDO BLEND 15W-40 - GREEN - 5 LT - 4 GALLON', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10332', 'TOP 1 ACTION MATIC GEAR OIL - NATURAL - 120 ML - 24 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10333', 'TOP 1 ZENZATION 10W-40 - NATURAL - 1 LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10334', 'TOP 1 SYNTHETIC CHAIN WAX - CLEAR - 150 ML - 24 SPRAY CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10335', 'TOP 1 CVT GREASE - NATURAL - 6 GR - 20 SACHET', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10338', 'TOP 1 SMO EVOLUTION 0W-40 - NATURAL - 1LT - 12 BTL', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10341', 'TOP 1 ACTION RACING 7.5W-40 - NATURAL - 800 CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10344', 'TOP 1 FORK OIL FOR HONDA - NATURAL - 150 ML - 24 BOTTLE', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10345', 'TOP 1 FORK OIL FOR YAMAHA - NATURAL - 150 ML - 24 BOTTLE', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10348', 'TOP 1 ATF CVT - RED - 1 LITRE - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10349', 'TOP 1 CLASSIC MC 20W-50 - NATURAL - 800 CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10350', 'TOP 1 CLASSIC MATIC 10W-40 - NATURAL - 800 CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10351', 'TOP 1 SUPER COOLANT - GREEN - 4 LT - 6 GALLON', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10352', 'TOP 1 ULTIMATE COOLANT -  - 5 LT - 4', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10353', 'TOP 1 POWER COOLANT GREEN -  - 4 LT - 6', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10354', 'TOP 1 POWER COOLANT -  - 1 LT - 24', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10357', 'TOP 1 PCMO SAE 15W-40 -  - 200 LT - 1 DRUM', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10358', 'TOP 1 GP 15W-40 - NATURAL - 1 LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10359', 'TOP 1 CLASSIC AUTO 10W-40 - NATURAL - 1 LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10362', 'TOP 1 COMBO DESEMBER CERIA 2W', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10365', 'TOP 1 POWER COOLANT (PINK 001) - PINK - 1 LT - 24 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10366', 'TOP 1 POWER COOLANT (PINK 001) - PINK - 4 LT - 6 GALLON', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10367', 'TOP 1 POWER COOLANT (GREEN 001) - GREEN - 1 LT - 24 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10368', 'TOP 1 POWER COOLANT (GREEN 001) - GREEN - 4 LT - 6 GALLON', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10376', 'TOP 1 RUST GUARD 80 - CLEAR - 500 ML - 12 SPRAY CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10377', 'TOP 1 CARZ INJECTOR & CARBURETOR CLEANER -  -  - 500 ML 12 SPRAY CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10379', 'TOP1 ATF EVOLUTION MV-RED-1LT-12 BOTTLE', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10380', 'TOP 1 SMO HP PLUS 10W-40 NATURAL 1 LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10381', 'TOP 1 SMO EVOLUTION 10W-40 - NATURAL - 1LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10382', 'TOP 1 SMO EVOLUTION 10W-30 - NATURAL - 1LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10383', 'TOP 1 SDO EVOLUTION DIESEL 10W-30 - NATURAL - 1LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10385', 'TOP 1 EVOLUTION 5W 30 - NATURAL - 1LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10386', 'TOP 1 EVOLUTION MATIC 10W-40  - 1 LT - 12 BOTTLE', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10387', 'TOP 1 EVOLUTION MC 10W-30 - NATURAL - 800CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10388', 'TOP 1 EVOLUTION MC 10W-40 - NATURAL - 1LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10389', 'TOP 1 EVOLUTION MATIC 10W-40 - NATURAL - 800CC - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10390', 'TOP 1 EVO ENGINE TUNE UP -  NATURAL - 500 ML - 12 BOTTLE', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10391', 'TOP 1 SYNTHETIC CHAIN LUBE-NATURAL-82 ML-24 SPRAY CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10392', 'TOP 1 SYNTHETIC CHAIN LUBE - CLEAR - 150 ML - 24 SPRAY CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10394', 'TOP 1 SMO EVOLUTION 0W-20 - NATURAL - 1LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10397', 'TOP 1 SMO HP 20W-50-GREEN-1LT-12 CAN', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('10399', 'TOP 1 SMO MC 20W-50 - PURPLE - 800 ML - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('10400', 'TOP 1 ATF DEXTRON III - RED - 1L - 12 CAN', 'TOP 1', 'TOP 1 SPECIALITY', NULL, 1, '2026-12-10 09:57:29'),
('10401', 'TOP 1 SMO MC 20W-50 - PURPLE - 1LT - 12 CAN', 'TOP 1', 'TOP 1 OIL 2W', NULL, 1, '2026-12-10 09:57:29'),
('11A016', 'PROTOURING (MOTORCYCLE OLI 20W/50 API SG 800)', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:29'),
('11G032', 'OCTANE BOOSTER (MOTORCYCLE)', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:29'),
('12208-413-003', 'SEAL KLEP GL', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('122209-GB4-681', 'SEAL KLEP GRAND', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('1357CW', '02B 1.2W 12V BAY15D10XBLI24FOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('13780-77500', 'AIR FILTER FUTURA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('13780-79510/67022', 'AIR FILTER JIMNY', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('1457R', '3W 12V BAY15D FS2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('15600-41010', 'OIL FILTER KIJANG DIESEL/DYNA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('15601-33021', 'OIL FILTER KIJANG 1300/1500', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('15601-87103', 'OIL FILTER HIJET/ZEBRA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('15601-87305/309', 'OIL FILTER TAF/DELTA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('15601-87702', 'OIL FILTER ZEBRA/FEROZA/ESPA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160007', 'CHAIN KIT - AH-06401-KEV-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160037', 'ACTION 1 SHOCK ABSORBER (NSP) - AH 52400-KEV-00  - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160038', 'ACTION 1 SHOCK ABSORBER (NSP) - AH 52400-KPH-00  - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160042', 'SHOCK ABSORBER - AY-F2210-RXK-HD - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160043', 'CHAIN  - A1-428-100L-4R - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160044', 'CHAIN  - A1-428-104L-4R - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160045', 'CHAIN  - A1-428-106L-4R - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160046', 'ACTION 1 CHAIN (NSP) A1-428-110L-4R  - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160047', 'CHAIN  - A1-428-112L-4R - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160050', 'CHAIN KIT - AH-06401-KWB-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160056', 'SHOCK ABSORBER - AY-F2210-JMX-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160057', 'ACTION 1 SHOCK ABSORBER (NSP) - AS-62100-SHO-00  - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160058', 'ACTION 1 SHOCK ABSORBER (NSP) - AS-62100-SMA-00  - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160069', 'CHAIN KIT - AH-06401-KCJ-00 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160070', 'CHAIN KIT - AH-06401-KCJ-OR - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160074', 'ACTION 1 CHAIN (NSP) - A1-428H-112L-4R  - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160075', 'ACTION 1 CHAIN (NSP) - A1-520-106L-4R  - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160081', 'DRIVE BELT - AH-23100-KVY-00 - 20  PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160082', 'DRIVE BELT - AH-23100-KVB-00 - 20  PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160083', 'DRIVE BELT - AY-E7641-5TL-00 - 20  PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160106', 'ACTION 1 DRIVE CHAIN KIT (NSP) - AY-WF01A-SCO-00  - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160108', 'ACTION 1 DRIVE CHAIN KIT (NSP) - AS-27600-THU-00  - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160110', 'DRIVE CHAIN KIT - AK-P0804-N5R-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160112', 'DRIVE CHAIN KIT - AK-P0804-N25-OR - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160113', 'MC ROLLER WEIGHT - AH-2212A-KVB-13 - 50 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160114', 'MC ROLLER WEIGHT - AH-2212A-KVY-12 - 50 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160115', 'MC ROLLER WEIGHT - AY-17632-MIO-11 - 50 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160116', 'MC CAM CHAIN KIT - AH-06141-KRS-00 - 50 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160117', 'MC CAM CHAIN KIT - AH-06141-GN5-00 - 50 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160119', 'DURATION BRAKE SHOE - AH-43125-KPH-NA - 48 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160124', 'ACTION 1 BRAKE SHOE (NSP) - AY-F5330-FZR-NA  - 48 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160129', 'DRIVE CHAIN KIT - AH-06401-KWW-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160131', 'DURATION BRAKE PAD - AH-06455-KR3-OE - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160132', 'ACTION BRAKE PAD - AH-06455-KPP-OE - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160133', 'DURATION BRAKE PAD - AH-06455-T01-OE - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160134', 'DURATION BRAKE PAD - AH-06455-KWB-OE - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160136', 'DURATION BRAKE PAD - AS-59300-THU-OE - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160137', 'DURATION BRAKE PAD - AY-W0045-FZR-OE - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160138', 'DURATION BRAKE PAD - AY-WOO45-JMX-OE - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160143', 'ACTION 1 DRIVE BELT KIT (NSP) - AY-E7641-5TL-KIT  - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160144', 'ACTION 1 DRIVE BELT KIT', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160145', 'DRIVE CHAIN KIT- AH-06401-KPH-HD - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160147', 'DRIVE CHAIN KIT - AH-06401-KTL-HD - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160148', 'DRIVE CHAIN KIT - AY-W001A-JMX-HD - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160149', 'ACTION 1 DRIVE CHAIN KIT (NSP) - AY-W001A-VGN-HD - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160150', 'ACTION 1 DRIVE CHAIN KIT (NSP) - AY-WF01A-JUZ-HD - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160162', 'DRIVE CHAIN KIT(AH-06401-GN5-01)', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160165', 'DRIVE CHAIN KIT(AH-06401-KEH-01)', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160166', 'ACTION 1 DRIVE CHAIN KIT -  - AH-06401-KPH-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160167', 'ACTION 1 DRIVE CHAIN KIT -  - AH-06401-KWB-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160168', 'ACTION 1 DRIVE CHAIN KIT -  - AH-06401-KWW-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160169', 'ACTION 1 DRIVE CHAIN KIT -  - AH-06401-KTL-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160170', 'DRIVE CHAIN KIT(AH-06401-KEV-01)', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160172', 'ACTION 1 DRIVE CHAIN KIT -  - AK-P0804-N25-R1 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160174', 'ACTION 1 DRIVE CHAIN KIT -  - AS-27000-SMA-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160175', 'ACTION 1 DRIVE CHAIN KIT -  - AS-2700B-FU5-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160176', 'DRIVE CHAIN KIT( AS-27600-THU-01)', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160177', 'ACTION 1 DRIVE CHAIN KIT -  - AY-W001A-JMX-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160178', 'DRIVE CHAIN KIT(AY-W001A-VGN-01)', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160179', 'ACTION 1 DRIVE CHAIN KIT -  - AY-W001A-VZR-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160180', 'ACTION 1 DRIVE CHAIN KIT -  - AY-W001A-VIX-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160181', 'DRIVE CHAIN KIT(AY-WE01A-RXK-01)', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160182', 'ACTION 1 DRIVE CHAIN KIT -  - AY-WF01A-JUZ-01 - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160183', 'DRIVE CHAIN KIT(AY-WF01A-SCO-01)', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160184', 'ACTION 1 CLUTCH WEIGHT SET - AH-22535-KVY-00 - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160186', 'ACTION 1 DRIVE CHAIN KIT (NSP) - AY-WF01A-NJX-01  - 10 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('160188', 'ACTION 1 CLUTCH WEIGHT SET - AH-22535-KVB-00 - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('16510-73002', 'OIL FILTER CARRY/JIMNY/KATANA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('1699', 'GEAR SET YAMAHA VEGA R NEW', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170001', 'DURATION BATTERY -  - DM5Z-3B-PRK - 6 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170004', 'TIRE TUBE SCOOTER - D1-250/275-14TUBE - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170005', 'TIRE TUBE SCOOTER - D1-275/300-14TUBE - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170006', 'TIRE TUBE NON SCOOTER - D1-225/250-17TUBE - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170007', 'TIRE TUBE NON SCOOTER - D1-250/275-17TUBE - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170008', 'TIRE TUBE NON SCOOTER - D1-275-17TUBE - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170009', 'TIRE TUBE NON SCOOTER - D1-275/300-18TUBE - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170010', 'DURATION FILTER -  - D1-OFTO-TB001-00 - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170011', 'DURATION FILTER -  - D1-OFTO-BZ010-00 - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170012', 'DURATION FILTER -  - D1-OFH4-PLC30-00 - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170013', 'DURATION FILTER -  - D1-OFTO-06010-00 - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170014', 'DURATION FILTER -  - D1-OFTO-YZZC5-00 - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170015', 'DURATION FILTER -  - D1-OFNI-65F00-00 - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170016', 'DURATION FILTER -  - D1-OFS4-61A01-00 - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170017', 'DURATION TIRE -  - D1-80/90-14 TL991 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170018', 'DURATION TIRE -  - D1-90/90-14 TL991 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170019', 'DURATION TIRE -  - D1-100/80-14 TL991 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170020', 'DURATION TIRE -  - D1-80/80-17 RC881 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170021', 'DURATION TIRE -  - D1-90/80-17 RC881 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170022', 'DURATION TIRE -  - D1-250-17 RG771 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170023', 'DURATION TIRE -  - D1-275-17 RG771 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170024', 'BUSI RACING - FR5TCSUC - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170025', 'BUSI RACING - FR6TCSUC - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170026', 'SPARK PLUG RACING (NSP) - KR5TCSU - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170027', 'DURATION BATTERY -  - DTZ5S-MFK - 8 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170028', 'DURATION BATTERY -  - DM5Z-3B-MFK - 8 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170029', 'DURATION BEARING -  - D1-6301-2RS - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170030', 'DURATION BEARING -  - D1-6300-2RS - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170031', 'DURATION BEARING -  - D1-6201-2RS - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170032', 'DURATION BEARING -  - D1-6203-2RS - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170033', 'DURATION BEARING -  - D1-6304 - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170034', 'DURATION BEARING -  - D1-6205 - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170035', 'DURATION BEARING -  - D1-6004-2RS - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170036', 'DURATION BEARING -  - D1-6202-2RS - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170037', 'DURATION BEARING -  - D1-6302-2RS - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170038', 'DURATION BATTERY -  - DM7B-4B-MFK - 6 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170039', 'AIR FILTER - D1-AFTO-21030-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170040', 'DURATION AIR FILTER (PTC) - D1-AFTO-0M020-00  - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170041', 'AIR FILTER - D1-AFTO-16020-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170042', 'AIR FILTER - D1-AFTO-BZ050-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170043', 'DURATION AIR FILTER (PTC) - D1-AFNI-ED000-00-20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170044', 'DURATION AIR FILTER (PTC) - D1-AFS4-65J00-00  - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170045', 'DURATION AIR FILTER (PTC) - D1-AFH4-REA-00  - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170047', 'BUSI RACING - KR6TC11SU - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170048', 'AIR FILTER - D1-AFTO-0C010-00 - 8 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170049', 'BUSI RACING - KR6TCSU - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170050', 'BUSI RACING - KR5TC11SU - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170051', 'BUSI RACING - FR5TC11SU - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170052', 'BUSI RACING - KR6TM11SU - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170053', 'BUSI RACING - DKR7TC9SU - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170054', 'SPARK PLUG RACING -  - AR7CSU - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170055', 'SPARK PLUG RACING -  - BR6TC9SU - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170057', 'SPARK PLUG RACING -  - BR7H9SU - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170058', 'SPARK PLUG RACING -  - BR8TC9SU - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170059', 'SPARK PLUG RACING -  - ER8TC10SU - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170060', 'SPARK PLUG RACING -  - ER7TC10SU - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170061', 'SPARK PLUG RACING -  - ER5TCSU - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170062', 'SPARK PLUG RACING -  - ER4TCSU - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170063', 'BUSI DOUBLE IRIDIUM - KR6TDI - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170064', 'SPARK PLUG DOUBLE IRIDIUM (NSP) - FR5T11D1  - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170065', 'BUSI DOUBLE IRIDIUM - KR6TMDI - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170066', 'BUSI DOUBLE IRIDIUM - DKR7TDI - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170067', 'SPARK PLUG DOUBLE IRIDIUM (NSP) - KR6B13D1  - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170068', 'SPARK PLUG DOUBLE IRIDIUM -  - AR7DI - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170069', 'SPARK PLUG DOUBLE IRIDIUM -  - BR7DI - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170070', 'DURATION SPARK PLUG DOUBLE IRIDIUM (NSP) - DR8T9D1', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170071', 'SPARK PLUG DOUBLE IRIDIUM -  - BR8DI - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170072', 'SPARK PLUG DOUBLE IRIDIUM -  - FR9DI - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170073', 'SPARK PLUG DOUBLE IRIDIUM -  - ER5TDI - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170074', 'DURATION TIRE -  - D1-250-17 HT333 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170075', 'DURATION TIRE -  - D1-275-17 HT333 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170076', 'DURATION TIRE -  - D1-300-17 HT333 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170077', 'DURATION TIRE -  - D1-70/90-17 RC828 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170078', 'DURATION TIRE -  - D1-80/90-17 RC828 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170079', 'DURATION TIRE -  - D1-80/80-14 TL991 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170080', 'DURATION TIRE -  - D1-90/80-14 TL991 - 1 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170081', 'BUSI DOUBLE IRIDIUM - LDR7TDI - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170083', 'SPARK PLUG RACING -  - FR5TCSU - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170085', 'SPARK PLUG DOUBLE IRIDIUM -  - D7T9DI - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170086', 'SPARK PLUG RACING -  - D7TC9SU - 200 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170087', 'DURATION EVOLUTION WIPER BLADE  - DWB-014-EVO - 10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170088', 'DURATION EVOLUTION WIPER BLADE  - DWB-016-EVO - 10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170092', 'DURATION EVOLUTION WIPER BLADE  - DWB-020-EVO - 10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170093', 'DURATION EVOLUTION WIPER BLADE  - DWB-022-EVO - 10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170094', 'DURATION EVOLUTION WIPER BLADE  - DWB-024-EVO - 10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170095', 'DURATION EVOLUTION WIPER BLADE  - DWB-026-EVO - 10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170097', 'DURATION CONVENTIONAL WIPER BLADE (NSP) - DWB-012-JRD  - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170098', 'DURATION CONVENTIONAL WIPER BLADE (NSP) - DWB-013-JRD  - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170099', 'DURATION CONVENTIONAL WIPER BLADE (NSP) - DWB-014-JRD  - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170100', 'DURATION CONVENTIONAL WIPER BLADE (NSP) - DWB-015-JRD  - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170102', 'DURATION CONVENTIONAL WIPER BLADE (NSP) - DWB-017-JRD  - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170104', 'DURATION CONVENTIONAL WIPER BLADE (NSP) - DWB-019-JRD  - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170105', 'DURATION CONVENTIONAL WIPER BLADE (NSP) - DWB-020-JRD  - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170106', 'DURATION CONVENTIONAL WIPER BLADE (NSP) - DWB-021-JRD  - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170107', 'DURATION CONVENTIONAL WIPER BLADE (NSP) - DWB-022-JRD  - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170108', 'DURATION CONVENTIONAL WIPER BLADE (NSP) - DWB-024-JRD  - 30 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170123', 'SPARK PLUG DOUBLE IRIDIUM (NSP) - KR5TDI - 25 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170124', 'DURATION BRAKE SHOE -  - DH-45120-001-00 - 48 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170125', 'DURATION BRAKE SHOE -  - DH-43130-KVB-00 - 48 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170126', 'DURATION BRAKE SHOE -  - DY-F530K-MIO-00 - 48 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170128', 'DURATION BRAKE PAD -  - DY-W0045-JMX-00 - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170130', 'DURATION BRAKE PAD -  - DH-06455-T01-00 - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170131', 'DURATION BRAKE PAD -  - DH-06455-KWB-00 - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170132', 'DURATION BRAKE PAD -  - DH-06455-KR3-00 - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170133', 'DURATION BRAKE PAD -  - DS-69100-SFU-00 - 60 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170141', 'DURATION SHOCK ABSORBER -  - DH-52400-KEV-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170142', 'DURATION SHOCK ABSORBER -  - DH-52400-KPH-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170143', 'DURATION SHOCK ABSORBER -  - DH-52400-KTM-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170144', 'DURATION SHOCK ABSORBER -  - DH-52400-KVB-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170145', 'DURATION SHOCK ABSORBER -  - DY-F2210-JMX-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170146', 'DURATION SHOCK ABSORBER -  - DY-F2210-MIO-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170147', 'DURATION SHOCK ABSORBER -  - DY-F2210-RXK-HD - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170148', 'DURATION DRIVE BELT -  - DH-23100-KVB-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170149', 'DURATION DRIVE BELT -  - DH-23100-KVY-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170150', 'DURATION DRIVE BELT -  - DH-23100-KZL-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29');
INSERT INTO `spm_ecom_sap_items` (`item_code`, `item_name`, `brand`, `item_group`, `het`, `is_active`, `last_synced_at`) VALUES
('170151', 'DURATION DRIVE BELT -  - DH-23100-KZR-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170152', 'DURATION DRIVE BELT -  - DY-E7641-5TL-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170153', 'DURATION DRIVE BELT -  - DY-E7641-54P-00 - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170154', 'DURATION DRIVE BELT KIT (NSP) - DH-23100-KVB-KIT - 20 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170155', 'DURATION DRIVE BELT KIT-  - DH-23100-KVY-KIT - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170156', 'DURATION DRIVE BELT KIT (NSP) - DY-E7641-5TL-KIT - 20 SET', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170157', 'DURATION DRIVE BELT KIT-  - DH-23100-KZL-KIT - 20 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170159', 'DURATION SPARK PLUG ULTRA IRIDIUM (NSP) - KR6TMUI - 25 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170161', 'DURATION SPARK PLUG ULTRA IRIDIUM (NSP)-LDR7TUI-25 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170163', 'SPARK PLUG ULTRA IRIDIUM (NSP) - BR6TUI - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170164', 'SPARK PLUG ULTRA IRIDIUM (NSP) - AR7UI - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170165', 'SPARK PLUG ULTRA IRIDIUM (NSP) - BR8TUI - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170166', 'SPARK PLUG ULTRA IRIDIUM (NSP) - BR8UI - 100 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170167', 'DURATION RED BEARING - DR-6301-2RS-10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170168', 'DURATION RED BEARING - DR-6201--2RS - 10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170169', 'DURATION RED BEARING - DR-6300-2RS-10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170170', 'DURATION RED BEARING - DR-6004-2RS - 10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170171', 'DURATION RED BEARING - DR-6203-2RS - 10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('170172', 'DURATION RED BEARING - DR-6202-2RS - 10 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('17801-35030', 'AIR FILTER KIJANG DIESEL 98 UP', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('17801-87304', 'AIR FILTER TAFT GT', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('17801-87304P', 'AIR FILTER TAFT GT+K', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('17801-87506', 'AIR FILTER HIJET/ZEBRA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('17801-87710', 'AIR FILTER HIJET 1000,S70,S65,S', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('17801-87Z04', 'AIR FILTER ESPASS', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('180003', 'TOP 1 OIL FILTER (SS) TOP-BZ010 - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('180004', 'TOP 1 OIL FILTER (SS) TOP-PLC30-00  - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('180006', 'TOP 1 OIL FILTER (SS) TOP-65F00-00  - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('180007', 'TOP 1 OIL FILTER (SS) TOP-61J00-00  - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('180009', 'TOP 1 OIL FILTER (SS) TOP-TB001-00  - 24 PCS', 'TOP 1', 'TOP 1 SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('190006', 'REDZONE GENUINE OIL 4W 10W-40 - NATURAL - 1L - 24 BTL', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('190007', 'REDZONE GENUINE OIL 4W 20W-50 - NATURAL - 1LT - 24 BTL', 'TOP 1', 'TOP 1 OIL 4W', NULL, 1, '2026-12-10 09:57:29'),
('2020903066017', 'MCTR 70/90-14 SPARTAX TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021003056014', 'MCTR 80/90-14 SPORT XR EVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021003060011', 'MCTR 80/90-14 FLEMMO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021003095013', 'MCTR 80/90-14 HOVER TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021103056013', 'MCTR 90/90-14 SPORT XR EVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021103060010', 'MCTR 90/90-14 FLEMMO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021103095012', 'MCTR 90/90-14 HOVER TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021104075013', 'MCTR 90/90-17 FLEMMO PRO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021202056013', 'MCTR 100/90-12 SPORT XR EVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021202097016', 'MCTR 100/90-12 VELOGRIP TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021203084015', 'MCTR 100/90-14 FLEMINO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021503095018', 'MCTR 90/80-14 HOVER TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021504066017', 'MCTR 90/80-17 SPARTAX TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021603095017', 'MCTR 100/80-14 HOVER TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021703090011', 'MCTR 110/80-14 SPORT ZEVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2021903056015', 'MCTR 100/70-14 SPORT XR EVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022002090016', 'MCTR 110/70-12 SPORT ZEVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022003102015', 'MCTR 110/70-14 BLAZE MP ROAD', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022004092018', 'MCTR 110/70-17 MAXTREME TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022006056018', 'MCTR 110/70-13 SPORT XR EVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022006097011', 'MCTR 110/70-13 VELOGRIP TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022006102012', 'MCTR 110/70-13 BLAZE MP ROAD', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022102100011', 'MCTR 120/70-12 SPORT ZEVO ULTIMATE TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022103052012', 'MCTR 120/70-14 SPORT MP-27', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022103090014', 'MCTR 120/70-14 SPORT ZEVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022103095019', 'MCTR 120/70-14 HOVER TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022104092017', 'MCTR 120/70-17 MAXTREME TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022106090011', 'MCTR 120/70-13 SPORT ZEVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022106102011', 'MCTR 120/70-13 BLAZE MP ROAD', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022107103017', 'MCTR 120/70-15 BLAZE MP TOURER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022202100010', 'MCTR 130/70-12 SPORT ZEVO ULTIMATE TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022204092016', 'MCTR 130/70-17 MAXTREME TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022206056016', 'MCTR 130/70-13 SPORT XR EVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022206097019', 'MCTR 130/70-13 VELOGRIP TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022206102010', 'MCTR 130/70-13 BLAZE MP ROAD', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022304092015', 'MCTR 140/70-17 MAXTREME TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022306090019', 'MCTR 140/70-13 SPORT ZEVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022306102019', 'MCTR 140/70-13 BLAZE MP ROAD', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2022706090015', 'MCTR 140/60-13 SPORT ZEVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2023002056019', 'MCTR 110/90-12 SPORT XR EVO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2023002097012', 'MCTR 110/90-12 VELOGRIP TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2023302056016', 'MCTR 130/80-12 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2023403103015', 'MCTR 150/70-14 BLAZE MP TOURER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2072504099017', 'MCTR 60/80-17 DRAXSTAR', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2121603052017', 'MCTR 100/80-14 SPORT MP-27', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('2121603061019', 'MCTR 100/80-14 SPORT MP-76', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('23100-KVBA-9030', 'RCVS HONDA VARIO', 'MITSUBOSHI', 'MITSUBOSHI', NULL, 1, '2026-12-10 09:57:29'),
('23100-KVY-9010-1', 'RCVS HONDA BEAT / SCOOPY', 'MITSUBOSHI', 'MITSUBOSHI', NULL, 1, '2026-12-10 09:57:29'),
('23100-KZR-601', 'RCVS HONDA VARIO 125 (INJECTION)', 'MITSUBOSHI', 'MITSUBOSHI', NULL, 1, '2026-12-10 09:57:29'),
('231356', 'ELF MOTO 4 PRO 20W-50 0.8L', 'ELF 2W', 'ELF 2W', NULL, 1, '2026-12-10 09:57:29'),
('231357', 'ELF MOTO 4 PRO 20W-50 1L', 'ELF 2W', 'ELF 2W', NULL, 1, '2026-12-10 09:57:29'),
('231532', 'ELF MOTO 4 ROAD 10W-40 1L', 'ELF 2W', 'ELF 2W', NULL, 1, '2026-12-10 09:57:29'),
('231534', 'ELF MOTO 4 GOLD 10W-40 1L', 'ELF 2W', 'ELF 2W', NULL, 1, '2026-12-10 09:57:29'),
('231535', 'ELF MOTO 4 GOLD 15W-40 0.8L', 'ELF 2W', 'ELF 2W', NULL, 1, '2026-12-10 09:57:29'),
('231536', 'ELF MOTO 4 SCOOTER 10W-30 0.8L', 'ELF 2W', 'ELF 2W', NULL, 1, '2026-12-10 09:57:29'),
('231537', 'ELF MOTO 4 SCOOTER 20W-40 0.8L', 'ELF 2W', 'ELF 2W', NULL, 1, '2026-12-10 09:57:29'),
('231871', 'ELF SCOOTER 4 CITY 10W-40 1L', 'ELF 2W', 'ELF 2W', NULL, 1, '2026-12-10 09:57:29'),
('231872', 'ELF SCOOTER 4 CITY 10W-40 0.8L', 'ELF 2W', 'ELF 2W', NULL, 1, '2026-12-10 09:57:29'),
('23303-87308/9', 'FUEL FILTER TAF NEW', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('256067', 'MICHELIN 90/80-14 REINF PILOT STREET TL', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('25SH-84', 'CAM CHAIN KIT GRAND', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('25SH-88', '\"CAM CHAIN KIT FIT,LGND\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('25SH-90', '\"CAM CHAIN KIT BLADE,REVO\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('2721', '\"1,2W 12V W2X4.6D 5XFS10 BR\"', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2741', '\"1,2W 24V W2X4,6D 5XFS10 LF\"', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('27601-46G00', 'RCVS SUZUKI SPIN / SKY WAVE', 'MITSUBOSHI', 'MITSUBOSHI', NULL, 1, '2026-12-10 09:57:29'),
('2780CW', '02B0 5W12VW2 1x9 5D10XBLI24F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2821', '\"2821 3W 12V W2, 1X9,5D 5XFS10\"', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2821 3W 12V', 'W3W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2825', '\"2825 5W 12V W2,1X9,5D 5XFS10 LF\"', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2825 2W', '2825 5W 12V W2,1X9,5D 5XFS10 LF', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2825 5W 12V', 'W5W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2825DW', '3.1 1W 12V W2.1X9.5D 10XBLI2 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2827', '2827 ORANGE5W12VW2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2827 ORANGE', 'W5W AMBER', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2827DC', '02B 5W 12VW2, 1X9, 5D10XBLI20S', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2845', '2845 5W 24V W2.1X9.5D 5XFS10 BR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2880CW', '1W 12V W2.1x9.5D 5x2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('2880SW', '1W 12V W2.1x9.5D 5x2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('30101249', 'REPSOL MXR 2T (TC) 12*0,7 L', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101254', 'REPSOL MXR 3 20W-50, API SG/JASO MA (0,8 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101255', 'REPSOL MXR 3 20W-50, API SG/JASO MA (1 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101256', 'REPSOL MXR 5 20W-40, API SL/JASO MA2 (0,8 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101257', 'REPSOL MXR 5 20W-40, API SL/JASO MA2 (1 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101258', 'REPSOL MXR MATIC 10W-30, API SL/JASO MB (0,8 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101259', 'REPSOL MXR MATIC 10W-30, API SL/JASO MB (1 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101260', 'REPSOL MXR MATIC 20W-40, API SL/JASO MB (0,8 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101261', 'REPSOL MXR MATIC 20W-40, API SL/JASO MB (1 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101262', 'REPSOL MXR PLUS  10W-40, API SN/JASO MA2 (0,8 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101263', 'REPSOL MXR PLUS  10W-40, API SN/JASO MA2 (1 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101268', 'REPSOL MXR 3 15W-40, API SG/JASO MA (0,8 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101269', 'REPSOL MXR 3 15W-40, API SG/JASO MA (1 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101270', 'REPSOL MXR MATIC PLATINUM 10W-40, API SN/JASO MB (0,8 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101271', 'REPSOL MXR MATIC PLATINUM 10W-40, API SN/JASO MB (1 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101273', 'REPSOL MS GEAR 10W-30 SJ/JSO MA  (0,12 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101279', 'REPSOL MXR 2T (TC) 12*1 L', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101281', 'REPSOL MXR PLATINUM 5AE 10W-40, API SN JASO MA2 (0,8 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('30101282', 'REPSOL MXR PLATINUM 5AE 10W-40, API SN JASO MA2 (1 Ltr)', 'REPSOL', 'REPSOL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('31340-12030', 'OIL FILTER COLT DIESEL T200/CA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('320632', 'MICHELIN 80/80-14 REINF PILOT STREET TL', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('3893', '4W 12V BA9S 5XFS10', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('3930', '4W 24V BA9S 5XFS10 LF', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('44D-E7641-00', 'RCVS XEON', 'MITSUBOSHI', 'MITSUBOSHI', NULL, 1, '2026-12-10 09:57:29'),
('5-13211-018-0', 'OIL FILTER PANTHER 2300/CHEV', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('5-14215-003-0', 'AIR FILTER PANTHER 2300/CHEV', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('5007', '5007 5W 12V BA15S VS800 LF TR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('5007 THA', '5007 THA 5W 12V BA15S 5XFS10 FB', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('5008', '5008 10W 12V BA15S 5XFS10 BR ITALY', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('5008 THA', '5008 10W 12V BA15S 5XFS10 2F OSRAM THAILAND', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('5009', '5009 10W 12V BAU15S 5XFS10 LF OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('54P-E7641-00', 'RCVS MIO J', 'MITSUBOSHI', 'MITSUBOSHI', NULL, 1, '2026-12-10 09:57:29'),
('550025215', 'Adv 4T AX5 15W-40 (SL/MA) 12*0.8L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550025237', 'Adv 4T AX5 15W-40 (SL/MA) 12*1L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550043362', 'Adv 4T AX7 Scooter 10W-40 (SM/MB) 12*0.8L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550043365', 'Adv 4T AX7 10W-40 (SM/MA2) 12*0.8L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550043366', 'Adv 4T AX7 10W-40 (SM/MA2) 12*1L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550044598', 'Adv Scooter Gear Oil 24*0.12L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550044709', 'Adv 4T AX5 Scooter 10W-30 (SL/MB) 12*0.8L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550045616', 'Adv 4T Ultra Scooter 5W-40 (SN/MB)12*1L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550045643', 'Adv 4T Ultra 15W-50 (SN/MA2) 12*1L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550047302', 'Adv SX 2 12*0.7L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550048593', 'Adv 4T AX5 Scooter 20W-40 (MB) 12*0.8L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550048828', 'Adv 4T AX7 Scooter 10W-30 (SM/MB) 12*0.8L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550049044', 'Adv 4T AX3 20W-50 (SG/MA) 12*1L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550049045', 'Adv 4T AX3 20W-50 (SG/MA) 12*0.8L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550049625', 'Adv 4T Ultra 10W-40 (SN/MA2) 12*1L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550051177', 'Adv 4T AX7 Scooter 10W-40 (SM/MB) 12*1L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550052209', 'Adv 4T Ultra 15W-50 (SN/MA2) 12*1L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550054809', 'AX7 SC 10W-40 0.8L DAN GEAR OIL 0.12L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550058592', 'Adv 4T AX5 15W-40 (SL/MA2) 12*1L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550058593', 'Adv 4T AX5 15W-40 (SL/MA2) 12*0.8L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550062460', 'Adv 4T AX7 10W-40 (SN/MA2) 12*1L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550062461', 'Adv 4T AX7 10W-40 (SN/MA2) 12*0.8L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550062462', 'Adv 4T AX7 Scooter 10W-40 (SN/MB) 12*1L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550062463', 'Adv 4T AX7 Scooter 10W-40 (SN/MB) 12*0.8L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550062464', 'Adv 4T AX7 Scooter 10W-30 (SN/MB) 12*0.8L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('550066664', 'Adv Scooter Gear Oil 24*0.12L', 'SHELL', 'SHELL OLI 2W', NULL, 1, '2026-12-10 09:57:29'),
('5627', '5W 24V BA15S 5XFS10 LF', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('5637', '5637 10W 24V BA15S 5XFS10 BR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('5TL-E7641-01', 'RCVS MIO / NOUVO', 'MITSUBOSHI', 'MITSUBOSHI', NULL, 1, '2026-12-10 09:57:29'),
('62150CBA', '62150CBA-HCB 55W 12V P14.5S 10X2 4F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62150CBH', 'H1 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62150CBH+', '55W 12V P14.5S 10X2 APAC', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62150CBM', 'H1 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62150FBR', '62150FBR 55W 12V P14.5S HCB2 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62151CBH+', '55W 12V PK22S 10X2 APAC', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62151FBR', '62151FBR 55W 12V PK22S HCB2 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62185CBH', '01B 35/35W 12V', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62193CBA', '62193CBA-HCB 60/55W 12V P43T 10X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62193CBH', 'H4 12V 60/55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62193CBH+', '62193CBH+ 60/55W 12V P43T 10X2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62193CBM', 'H4 12V 60/55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62193FBR', '60/55W 12V P43T 10x2 APAC OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62200SBP', '100W 12V P14.5S 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62201SBP', '100W 12V PK22S FS1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62203', '62203 100/80W 12V P43T 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62203 RALLY', 'H4 12V 100/80W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62204', '100/90W 12V P43T 100X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62204 RALLY', 'H4 12V 100/90W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62204CLC', '100/90W 12V P43T 10X10X12F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62210CBH', 'H7 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62210CBH+', '62210CBH+ 55W 12V PX26D 10X2 APAX OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62210CBM', 'H7 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62210FBR', '62210FBR 55W 12V PX26D HCB2 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62211CBA', '62211CBA-HCB 55W 12V PGJ19-2 10X2 4F OSR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62211CBH+', '55W 12V PGJ19-2 10X2 APAC', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62211FBR', '62211FBR 55W 12V PGJ19-2 10X24FOSR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62212FBR', '62212FBR 35W 12V PGJ19-1 10X2 4F OSR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62213CBH+', '65W 12V PGJ19-5 10X2 APAC', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62218', '62218 130/90W 12V P43T 100x1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62218 RALLY', 'H4 12V 130/90W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62219FBR', '19W 12V PGJ19-3 10X2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62241', '100W 24 V P14.5S 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62243', '100W 24V PK22S FS1 OS', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62248', '100/90W 24V P43T 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62249', '62249 100W 24V PK22S 10X10X1 APAC', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62249 RALLY', 'H4 24V 130/90W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('62325', 'BA 25/25W', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62327', 'BA 35/35W', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62327ALS', 'BA 35/35W ALS', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62327CB', 'BA 35/35W CB', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62327SVS', 'BA 35/35W SVS', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62334', 'H4 18/18W', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62335', 'H4 25/25W P15D-25-1', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62335CB', 'H4 25/25W P15D-25-1 (CB)', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62336', 'H4 30/30W P15D-25-1', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62337', 'H4 35/35W', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62337ALS', 'H4 35/35W ALS', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62337CB', 'H4 35/35W CB', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62337SVS', 'H4 35/35W SVS', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62347', 'H5 35/35W', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62348', 'H5 35/30W', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('62357', 'H6 35/35W', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('64111 5W 12V', 'T5W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64132', '64132 6W 12V BAX9S', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64132 6W 12V', 'H6W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64136 21W 12V', 'H21W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64138', '21W 24V BAY9S 5XFS10 LF', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64150', '\"64150 55W 12V P14,5S\"', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64150 ALS', 'H1 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64150 SVS', 'H1 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64150ALS', '\"H1 55W 12VP14,5SL 10X10X1\"', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64150CBI', '\"64150CBI 55W 12V P14,5S 10X2BOX -ASOSRAM\"', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64150NBP', 'H1 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64150NBR', 'H1 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64150NBU', '55W 12V P14.5S HCB2BOX', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64150NL', '64150NL-HCB 55W 12VP14', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64151', 'H3 55W 12V PK22S 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64151 ALS', 'H3 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64151ALS', '64151ALS 55W 12V PK22S', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64151NBU', '64151NBU 55W 12V PK22S 10x2 EN-AS OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64155', '\"H1 70 24VP14,5SL\"', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64156', 'H3 70W 24V PK22S', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('6418', '6418 5W 12V SV8.5-8 5XFS10 BR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64185', '35/35W PX43T 100X1 EN OSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('64185ALS', '35/35W 12VPX43T10XBLI1OSRAM (ALS)', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('64185CB', '35/35W PX43T (CB)', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('64193', '64193 60/55W 12V P45T', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64193 SVS', 'H4 12V 60/55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64193 ULT', '64193 ULT 60/55W 12V P43T 10X10X1 1A OSR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64193ALS', '64193ALS 60/55W 12V P43T 10x10x1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64193NBL', 'HCB 60/55W 12V', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64193NBP', 'H4 12V 60/55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64193NBR', 'H4 12V 60/55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64193NBU', '60/55W 12V P43T HCB2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64193NL', '64193NL HCB 60/55W 12VP43T10BOXFL', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64196', 'H4 75/70W 24V P43T 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64196 LTS', 'H4 24V 75/70W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64196TSP', '64196TSP 75/70W 24V P43T', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64198', 'H4 12V 60/55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64198SB', '64198SB 60/55W 12V P45T', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64199', 'H4 24V 75/70W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64203', '100/80W 12V P45T 10x10x1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64210', '64210 55W 12V PX26D', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64210 ALL', 'H7 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64210 SVS', 'H7 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64210NBP', 'H7 12V 55W PX26D', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64210NBR', 'H7 12V 55W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64210NBU', '64210NBU 55W 12V PX26 D 10X2BOX', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64211', '55W 12V PGJ19-2 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64211FBR', '64211FBR 55W 12V PGJ19-2 10x2 APAC OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64211KR', '55W 12V PGJ19-2 10X10X1 2F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64211NBU', '55W 12V PGJ19-2 HCB2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64211NL', '64211NL-HCB 55W 12V 10X2FLOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64212', '35W 12V PGJ19-1 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64212FBR', '64212FBR 55W 12V PGJ19-1 HCB2 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64213', '64213 65W 12V 10X10X1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64215', '70W 24V PX26d 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64217 RALLY', 'H7 12V 65W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64219L+', '19W 12V PGJ 19-3 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('6424', '\"5W 24V SV8,5-8 LF UNV 5X10\"', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('6431CW', '0.5W 12V SV8.5-8 5x1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('6431SW', '0.5W 12V SV8.5-8 5x1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('6438', '\"10W 12V SV 8,5-8 LF 5X10\"', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('64510NL', '64510NL-HCB 55W 12VP14', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('65210CW', '65210CW 14W 12V PX26D 4X2 1A OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('65211CW', '65211CW 14W 12V PGJ19-2 4X2 1A OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('65219CW', '10W 12V PGJ19 4X2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('65319CW', '65319CW 10W 12VPGJ19-X 4X2 4F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('66040 UVS 35W', 'D2S (OLD BASE)', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('66042 UVS 35W', 'D1S (OLD BASE)', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('66204CW', '66204CW 25/25W 12V P43T 30X2 4F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('66211CW', '66211CW 25W 12V 30X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('66240', '35W P32D-2 10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('66250', '35W P32D-3 10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('66350', '66350 35W 42V PK32D-6 4X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('66440', '35W P32D-5 FS1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('66450', '35W P32D-6 10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('69005/6CW', '69005/6CW 25W12VP20/22D30X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('69005CBH+', '60W 12V P20D 10X2BOX-AS', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('69006CBH+', '51W 12V P22D 10X2BOX-AS', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('69012CW', '69012CW 25W 12V 30X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('696105', 'MICHELIN 120/70-14 61P REINF PILOT STREET TL', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('7185CW', '7185CW 5/6W 12V PX43T 4F 0SRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('7225', '7225 21/4W 12V BAZ15D', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7335', '25/25W 12V P15D-25-1 10x10x12F OSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('7335B', '25/25W 12V P15D-25-1 10x10x12F OSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('7337', '32/32W 12V P15D-25-1 10x10x12F OSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('7356CW', '02B 1.2W 12V BA15S 10XBLI24F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7457YE', '1W 12V BAU15S FS2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7504', '21W 12V WX3XX16D UNV1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7504 21W 12V', 'WY21W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7505', '7505 21W 12V W3X16D', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7505 21W 12V', 'W21W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7506', '7506 21W 12V BA15S 5XFS10 BR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7506 21W 12V', 'P21W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7506 SVK', '7506 21W 12V BA15S 5XFS10 OSRAM SLOVAKIA', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7506 THA', '7506 21W 12V BA15S 5XFS10 BR THAILAND', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7507', '21W 12V BAU15S 5XFS1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7507 21W 12V', 'PY21W AMBER', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7507DC', '02B 21W 12V BAU15S 10XBLI2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7511', '7511 21W 24V BA15S 5XFS10 BR OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7515', '21/5W 12V W3X16Q 5X10', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7515 21/5W 12V', 'W21/5W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7528', '21W /5W 12V BAY15D UNV1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7528 21/5W 12V', 'P21/5W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7528 SVK', '7528 SLOVAKIA 21/5W 12V BAY15D 1A OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7528 SVK - 21/5W', '7528 SLOVAKIA 21/5W 12V BAY15D 1A OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7537', '7537 21/5W 24V BAY15D 5XFS10 BR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7537 21/5W 24V', 'P21/5W 24V', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7705YE', '1W 12V W3X16D FS2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7715R', '3W 12V W3X16Q FS2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('7735 YE', '7735 YE 5/5W 13,5V P15D-25-1 OSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('7735CW', '7735CW 5/6W 13,5V P15D-25-1 OSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('7935CW', '7935CW 5/6W 13,5VP15D-25-120XBLI1FS4F', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('7952', 'R2 24V 55/50W', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('8-94334-906-0', 'AIR FILTER PANTHER 2500', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('8-94430-983-1', 'OIL FILTER PANTHER 2500/ALF 7', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('881', '881 27W 12V PGJ13', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('9005', '60W 12V P20D 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('9005FBR', '60W 12V P20D HCB2BOX', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('9005NBU', '9005NBU 60W 12V P20D 10X2BOX', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('9006', '51W 12V P22D 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('9006CBI', '9006CBI 51W 12V P22D 10X2BOX -AS OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('9006FBR', '51W 12V P22D HCB2BOX', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('9006NBU', '51W 12V P22D HCB2BOX', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('9012', '55W 12V PX22D 10X10X1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('919818', 'MICHELIN 110/80-14 59P REINF PILOT STREET TL', '', 'MICHELIN BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('921', '16W 12V W2.1X9.5D UNV1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('921 2W', '921 - 16W 12V W2.1X9.5D UNV1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('92910 10W 12V', 'W2 1X9.5D 5XFS10', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('94193', '94193 60/55W 12V P43T 10X10X1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('94196', '94196 75/70W 24V P43T 10X10X1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('A45261B46DC', '64151CLC 55W 12V PK22S 10X10X1 2F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('A45263332DC', '64156CLC 70W 24V PK22S 10X10X1 2F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('A60472D08DC', '64196CLC 75/70W 24V P43T 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AA3112629DC', '64155CLC 70W 24V P14,5S 10X10X1 2F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AA3933932DC', '64193CLC 60/55W 12V P43T 10X10X1 2F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AA698310002', '62261SBP 80W 12V PX26D 10X10X1 1A OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AB3666108HA', '2825DRP-02B 1W 12VW2.1X9.5D5XBLI22BOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AB4094606HA', '2827DYP-02B 1W 12V W2.1X9.5D5X2QR2BOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AB4551809DC', '3893DWP-02B 1W 12V BA9S BLI2       OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM085040872', '3157DRP-02B 1,7W12VW2.5X16Q5XBLI22BOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM085090672', '7505DWP-02B 1,4W12V W3X16D5XBLI22B2OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM085100672', '7505DYP-02B 1,3W12V W3X16D5XBLI22B2OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM085130672', '7528DRP-02B 1,7W 12V BAY15D5XBLI22BOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM085160672', '7505DRP-02B 1,4W12V W3X16D5XBLI22B2OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM100321172', '2827NA 5W 12V W2.1X9.5D 5XFS10 1AOSOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM186480013', '64151NL-HCB 55W 12V PK22S 10X2BOXFLOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM2315004HA', '67219CW 8,2W 12V PGJ19-X 4X2 1A    OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM2321202HA', '828DWP 1.8W 12V PG18.5D-1 10X 1 2B', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM284970072', '6438DWP-01B 1W 12V SV 8,5-8 5XBL 1 2B', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM2865902DC', '64211CLC 55W 12V PGJ19-2 10X10X1 2F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM2920506HA', '2604CW 6,7W 12V PG20-7 4X2 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM2920509HA', '2604DWP-1BL 6,7W 12VPG20-710XBLI12BOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM331290155', '46204CW 25/25W 12V P43T 3XFS10X2 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM331300155', '46211CW 25W 12V PGJ19-X 3XFS10X2 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM334710155', '92910A 10W 12V W2.1X9.5D 5XFS10 2F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM346390472', '921DWP-02B2W 12V W2.1X9.5D5XBLI22B1OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM346400472', '921DRP-02B 1.4W12VW2.1X9.5D5X2QR2B1OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM3522300DC', '64215CLC 70W 24V PX26D 10X10X1 2F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM3562300DC', '36211YE 25W 12V PGJ19-X 3XFS10X2 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM357820055', 'B6150CW 20W 12V P14.5S 3XFS10X2 4F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM357830055', 'B5210CW 20W 12V PX26D 3XFS10X2 4F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM357840055', 'B6211CW 20W 12V PGJ19-X 3XFS10X2 4F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM357850055', 'B9005/6CW 20W 12V P20/22D3XFS10X2 4F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM357860055', 'B9012CW 20W 12V PX22D 3XFS10X2 4F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM357870055', 'B6204CW 20/20W P43T 3XFS10X2 4F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM374760172', '7506DWP-02B 1,4W 12VBA15S5XBLI2QR2BOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM374770172', '7506DRP-02B 1,4W 12VBA15S5XBLI2QR2BOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM374790172', '7507DYP-02B 1,3W12VBAU15S5XBLI2QR2BOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM374800172', '7515DWP-02B 1,7W12VW3X16Q5XBLI2QR2BOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM374810172', '7515DRP-02B 1,7W12VW3X16Q5XBLI2QR2BOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM376870055', '7285CW 5/5.5W 12V PX43T 12XBLI 1 4F 0SRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('AM383170055', 'LEDAS101-BK 4X1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM3859200DC', '64211CLC 55W 12V PGJ19-2 10X10X1 2FOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM387650055', '7285YE 4.5/4.5W 12V PX43T 12XBLI14FOSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('AM3918100JG', '9005CLC 60W 12V P20D 10X 10X 1 2F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM3918200JG', '9006CLC 51W 12V P22D 10X 10X 1 2F', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM3918300JG', '9012CLC 55W 12V PX22D 10X10X1 2F   OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM3918400DC', '64212CLC 35W 12V PGJ19-1 10X10X1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM398290102', '64193NB200-HCB6055W 12VP43T5X2TR2BQR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4030900DC', '7935YE 5/6W 13,5VP15D-25-120XBL1 4F', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('AM418070555', 'F6211CW 27W 12V PGJ19-X 3XFS10X2 4FOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM418080555', 'F9005/6CW 27W 12V P20/22D3XFS10X24FOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM418090455', 'F9012CW 27W 12V PX22D 3XFS10X2 4F  OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM418100555', 'F6204CW 25W 12V P43T 3XFS10X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM420090055', '2980CW 1.5W 12VW2.1X9.5D 100XBLI2VER OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM420110055', '9705CW 2,5W 12V W3X16D 40XBLI2VER OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM420120055', '9456CW 2.5W 12V BA15S 40XBLI2VER     OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM420130055', '9715R 2/0.2W 12V W3X16Q 40XBLI2VER OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM420140055', '9457R 2/0W 12V BAY15D 40XBLI2VER OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM420150055', '9705Y 2.5W 12V W3X16D 40XBLI2VER OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM420160055', '9456Y 2.5W 12V BAU15S 40XBLI2VER OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM429100155', 'D5210CW 25W 12V PX26D 3X10X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM429110155', 'D6211CW 25W 12V PGJ19-X 3X10X2 4F  OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM429120155', 'D9005/6CW 25W 12V P20/22D 3X10X2 4FOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM429130155', 'D9012CW 25W 12V PX22D 3X10X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM429140155', 'D6204CW 25W 12V P43T 3X10X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4421401DC', 'XLS L1BNE W02 6.6W 12V 10X2        OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4421501DC', 'XLS L1BNE WY02 6.8W 12V 10X2 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4608000VN', 'OSCB12 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4608200VN', 'OSCB14 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4608300VN', 'OSCB16 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4608400VN', 'OSCB17 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4608500VN', 'OSCB18 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4608600VN', 'OSCB19 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4608700VN', 'OSCB20 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4608800VN', 'OSCB21 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4608900VN', 'OSCB22 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4609000VN', 'OSCB24 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4609100VN', 'OSCB26 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4609200VN', 'OSFB14', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4609300VN', 'OSFB15 5XBLI1 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4609400VN', 'OSFB16', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4609500VN', 'OSFB17', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4609600VN', 'OSFB18', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4609800VN', 'OSFB20', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4610000VN', 'OSFB22', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4610100VN', 'OSFB24', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4610200VN', 'OSFB26', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM461180155', '64210DWESY-HCB 16W12VPX26D 5X22.43COSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM461200055', '64176DWESY4/17W12VPGJ23T-1VS135PPL OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM476960055', 'G6150CW 50W 12V P14.5S 3XFS10X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM476970055', 'G5210CW 50W 12V PX26D 3XFS10X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM476990055', 'G6211CW 50W 12V PGJ19-X 3XFS10X2 4FOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM477000055', 'G9005/6CW 50W 12V P20/22D3XFS10X24FOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM477010055', 'G9012CW 50W 12V PX22D 3XFS10X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM477020055', 'G6204CW 50W 12V P43T 3XFS10X2 4F   OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM486400055', 'D6211YE 25W 12V PGJ19-X 3XFS10X2 4FOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM486410055', 'D9005/6YE 25W 12V P20/22D3XFS10X24F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM488220055', '8035BC 5/6W 13.5VP15D-25-120XBLI14FOSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('AM497760055', 'OHS70 12V 60X1 OSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('AM497790055', 'OHT75 12V 20X1 SET OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM497800055', 'OHT88 12V 20X1 SET OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4996000VN', 'OSHB14', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4996100VN', 'OSHB16', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4996200VN', 'OSHB17', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4996300VN', 'OSHB18', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4996400VN', 'OSHB19', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4996500VN', 'OSHB20', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4996600VN', 'OSHB21', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4996700VN', 'OSHB22', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4996800VN', 'OSHB24', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4996900VN', 'OSHB26', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4997000VN', 'OSHB28', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM4997100VN', 'OSHB30', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM503280202', '64193NB220-2HB6055W 12VP43T5X2 OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM5051900DC', 'N6835BC 4/4W13.5VP15D-25-120XBLI14FNEOLX', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('AM506350055', 'H6211CW 80W 12V PGJ19-X 3XFS10X2 4FOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM506380055', 'H6204CW 80W 12V P43T 3XFS10X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM506870055', 'I5210CW 50W 12V PX26D 3XFS10X2 4F  OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM506880055', 'I6211CW 50W 12V PGJ19-X 3XFS10X2 4FOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM506890055', 'I9005/6CW 50W 12V P20/22D3XFS10X24FOSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM506910055', 'I6204CW 50W 12V P43T 3XFS10X2 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM5072400DC', '7955CW 7/7W 13,5VP15D-25-120XBLI14FOSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('AM509100055', '166140CW 45W PK32-2/3 3XFS10X2 4F  OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM509110055', '166340CW 45W PK32-5/6 3XFS10X2 4F  OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM532420055', 'LEDMHL101 12V 6X2 OSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('AM537270055', '8135CW 5/6W 12V P15D-25-120XBLI1VEROSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('AM5376300DC', '7035CW 3/3W 12V P15D-25-1 10X10X1  OSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:29'),
('AM539270055', 'LDS01BC 30W 12V 10X1 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM539280055', 'LDT01BC 80W 12V 10X1 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('AM539290055', 'CSW01 180W 12V 10X1 4F OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('CABG 350', 'Cairan Anti Bocor Genstar 350 ML', 'GENSTAR CABG', 'GENSTAR CAIRAN BD', NULL, 1, '2026-12-10 09:57:29'),
('CABT 350 ML', 'Cairan Anti Bocor Tayori 350 ml', 'TAYORI', 'TAYORI CAIRAN BD', NULL, 1, '2026-12-10 09:57:29'),
('CB14CRS001', 'CORSA TL CROSS-S 80/90-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('CB14CRS002', 'CORSA TL CROSS-S 90/90-14', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('CB17R26003', 'CORSA TL R26 90/80-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('CB17R26004', 'CORSA TL R26  100/80-17', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('CFG-LD-CPAK-0-21', 'CHAIN LUBE & DEGREASER', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('CT14S01001', 'CORSA TT 70/90-14 S01 TUBETYPE', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('CT14S01002', 'CORSA TT 80/90-14 S01 TUBETYPE', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('CT17S01001', 'CORSA TT 70/90-17 S01 TUBETYPE', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('CT17S01002', 'CORSA TT 80/90-17 S01 TUBETYPE', 'CORSA', 'CORSA BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('DH1 HIDKIT XENON', 'DH1 4200KHIDKIT 35W 12V FS1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('DH1 HIDKIT XENON F10', 'DH16000KHIDKIT35W12VFS10', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29');
INSERT INTO `spm_ecom_sap_items` (`item_code`, `item_name`, `brand`, `item_group`, `het`, `is_active`, `last_synced_at`) VALUES
('DH116000KHIDKIT', 'DH116000KHIDKIT 35W 12V 4X1 G2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('DH11HIDKIT XENON', 'DH114200KHIDKIT 35W 12V FS1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('DH4 6000K HID KIT', 'DH4 HID 35W 85V6000K P43T 5X2 G2   OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('DH4 HIDKIT XENON', 'DH4 4200KHIDKIT 35W 12V FS1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('DH4HIDKIT XENON', 'DHB4 HIDKIT XENON HB4 12V35W 4200KFS1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('DH7 HIDKIT XENON', 'DH7 4200KHIDKIT 35W 12V 4X1 G2', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('DH7 HIDKIT XENON FS', 'DH76000KHIDKIT35W12VFS', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('DHB3HIDKIT XENON', 'DHB34200KHIDKIT 35W 12V FS1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('DHB3HIDKIT6000 XENON', 'DHB36000KHIDKIT 35W 12V FS1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('DHB4HIDKIT XENON', 'DHB46000KHIDKIT35W12VFS10', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:29'),
('DMFDR000001', 'FDR Spartax TL 120/70 update 2', 'FDR', 'FDR BAN LUAR', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0001', 'OLI SHELL TEST UPDATE API 1', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0003', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0004', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0005', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0006', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0007', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0008', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0009', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0013', 'OLI SHELL TEST UPDATE 8', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0014', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0015', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0016', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0017', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0018', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0019', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0020', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0021', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0022', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0023', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0024', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0025', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0026', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0028', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0029', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0030', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0031', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0032', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0033', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0034', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSL0039', 'OLI SHELL TEST', 'SHELL', 'SHELL OLI 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0001', 'OSRAM Lampu Utama Halogen Variasi Sport 35/35W update 6', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0002', 'OSRAM Lampu Utama Halogen Variasi Vespa 35/35W update 2', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0003', 'OSRAM Lampu Utama Halogen Variasi Bebek/Matic 25/25W update 1', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0004', 'OSRAM Lampu Utama Halogen Variasi Bebek/Matic 35/35W update 6', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0005', 'OSRAM Lampu Utama Halogen Variasi Bebek/Matic 35/35W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0006', 'OSRAM Lampu Utama Halogen Standrad Vespa 35/35W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0007', 'OSRAM Lampu Utama Halogen Standrad Bebek/Matic 18/18W new', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0008', 'OSRAM Lampu Utama Halogen Standrad Bebek/Matic 25/25W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0009', 'OSRAM Lampu Utama Halogen Standrad Bebek/Matic 30/30W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0010', 'OSRAM Lampu Utama Halogen Standrad Bebek/Matic 35/35W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0011', 'OSRAM Lampu Utama Halogen Standrad Bebek/Sport 35/35W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0014', 'OSRAM Lampu Utama LED Cool White Sport 35/35W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0015', 'OSRAM Lampu Utama LED Cool White Bebek/Matic 25/25W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0016', 'OSRAM Lampu Utama LED Cool White Bebek/Matic 35/35W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0017', 'OSRAM Lampu Utama LED Yellow Bebek/Matic 5/5W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0018', 'OSRAM Lampu Utama LED Yellow Bebek/Matic 5/6W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0019', 'OSRAM Lampu Utama PIJAR Standrad Bebek/Matic 32/32W', 'OSRAM', 'OSRAM 2W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0020', 'OSRAM Lampu Utama Halogen Standrad H1 55W update 5', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0021', 'OSRAM Lampu Utama Halogen Standrad H1 100W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0022', 'OSRAM Lampu Utama Halogen Standrad H1 70W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0023', 'OSRAM Lampu Utama Halogen Standrad H1 100W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0024', 'OSRAM Lampu Utama Halogen Standrad H3 55W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0025', 'OSRAM Lampu Utama Halogen Standrad H3 100W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0026', 'OSRAM Lampu Utama Halogen Standrad H3 70W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0027', 'OSRAM Lampu Utama Halogen Standrad H3 100W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0028', 'OSRAM Lampu Utama Halogen Standrad H4 60/55W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0029', 'OSRAM Lampu Utama Halogen Standrad H4 100/80W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0030', 'OSRAM Lampu Utama Halogen Standrad H4 100/90W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0031', 'OSRAM Lampu Utama Halogen Standrad H4 130/90W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0032', 'OSRAM Lampu Utama Halogen Standrad H4 75/70W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0033', 'OSRAM Lampu Utama Halogen Standrad H4 100W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0034', 'OSRAM Lampu Utama Halogen Standrad H4 100/90W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0035', 'OSRAM Lampu Utama Halogen Standrad H4 130/90W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0036', 'OSRAM Lampu Utama Halogen Variasi H4 60/55W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0037', 'OSRAM Lampu Utama HID HID Standard D1S 35W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0038', 'OSRAM Lampu Utama HID HID Kit H11 35W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0040', 'OSRAM Lampu Utama LED LED HL H4 25/25W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0041', 'OSRAM Lampu Utama LED LED Premium H4 25/25W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0042', 'OSRAM Lampu Utama LED LED Yellow H8/H11/H16 10W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0043', 'OSRAM Lampu Utama LED LED XLZ H7 20W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0044', 'OSRAM Lampu Signal LED Kabin Festoon 0.5W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0045', 'OSRAM Lampu Signal LED Mundur W16W 1.4W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0047', 'OSRAM Lampu Signal LED REM P21/5W 3W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0048', 'OSRAM Lampu Signal LED SEIN PY21W 1W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0049', 'OSRAM Lampu Signal LED SENJA/PLAT NO/KABIN W5W 5W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0050', 'OSRAM Lampu Signal Standar SPEEDOMETER T5 1.2W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0051', 'OSRAM Lampu Signal Standar Kabin C5W 5W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0052', 'OSRAM Lampu Signal Standar Mundur W16W 16W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0053', 'OSRAM Lampu Signal Standar REM W21/5W 21/5W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('DMOSR0054', 'OSRAM Lampu Signal Standar SEIN R5W 21W', 'OSRAM', 'OSRAM 4W', NULL, 0, '2026-12-10 03:17:20'),
('E19716', 'MCTB 3,00/3,25-17', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('E19816', 'MCTB 3,00/3,25-18', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('E80716', 'MCTB 2,25/2,50-17', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('E81816', 'MCTB 2,50/2,75-18', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('E82716', 'MCTB 2,75-17', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('E83716', 'MCTB 60/80 / 60/90-17', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('E84716', 'MCTB 2.00-50/90-60/80-17', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('E86416', 'MCTB 2,50/2,75-14', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('E86716', 'MCTB 2,50/2,75-17', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('E87416', 'MCTB 2,75/3,00-14', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('E87716', 'MCTB 2,75/3,00 80/90 / 90/80-17', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('ecm0002', 'tes ban', 'FDR', 'FDR BAN LUAR', NULL, 0, '2026-12-10 03:17:20'),
('ecm0004', 'test insert item', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0005', 'test insert item', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0006', 'test insert item', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0007', 'test insert item', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0008', 'test insert item', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0009', 'test insert item', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0010', 'test insert item', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0011', 'test insert item', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0012', 'test insert item', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0013', 'test insert item', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0014', 'Test Ban Dalam ecom update log 2', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0017', 'Test Ban Dalam ecom', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0018', 'Test Ban Dalam ecom', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0019', 'Test Ban Dalam ecom', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0020', 'Test Ban Dalam ecom', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0021', 'Test Ban Dalam ecom', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0022', 'Test Ban Dalam ecom', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0023', 'Test Ban Dalam ecom public', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0024', 'Test Ban Dalam ecom', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0025', 'Test Ban Dalam ecom update', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ecm0026', 'Test Ban Dalam ecom', 'FDR', 'FDR BAN DALAM', NULL, 0, '2026-12-10 03:17:20'),
('ECM021022', 'Test FDR', 'FDR', 'FDR BAN LUAR', NULL, 0, '2026-12-10 03:17:20'),
('ECMTEST01', 'TEST FLAG UPDATE', 'FDR', 'FDR BAN LUAR', NULL, 0, '2026-12-10 03:17:20'),
('FDR-90-90-14', 'FDR 90/90-14 Updated', 'FDR', 'M-ONE', NULL, 0, '2026-12-10 03:17:20'),
('FED-B-001', 'BEARING  60/22-2RS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-002', 'BEARING  62/22-2RS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-003', 'BEARING  6201-2RS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-004', 'BEARING  6300-2RS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-005', 'BEARING  6301-2RS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-006', 'BEARING  6007', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-007', 'BEARING  6202-2RS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-008', 'BEARING  6203-2RS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-009', 'BEARING  6205-2RS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-010', 'BEARING  6305', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-011', 'BEARING  6306', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-012', 'BEARING  6904', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-013', 'BEARING  6905', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-014', 'BEARING  6906', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-015', 'BEARING  6205-2RS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-016', 'BEARING  6302-2RS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-B-017', 'BEARING  6303-2RS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-001', 'BRAKE PAD KIT HONDA BEAT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-002', 'BRAKE PAD KIT HONDA BEAT F1/VARIO TECH', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-003', 'BRAKE PAD KIT HONDA BLADE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-004', 'BRAKE PAD KIT HONDA PCX-150 (FRONT)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-005', 'BRAKE PAD KIT HONDA PCX-150 (REAR)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-006', 'BRAKE PAD KIT HONDA SUPRA X', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-007', 'BRAKE PAD KIT HONDA VARIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-008', 'BRAKE PAD KIT HONDA VARIO 150 ESP NEW', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-009', 'BRAKE PAD KIT YAMAHA JUPITER MX', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-010', 'BRAKE PAD KIT YAMAHA MIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-011', 'BRAKE PAD KIT YAMAHA MIO M3/JUPT MX KING', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-012', 'BRAKE PAD KIT YAMAHA VIXION R', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-013', 'BRAKE PAD KIT SUZUKI SATRIA-150 NEW (REAR)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-BP-014', 'BRAKE PAD KIT HONDA GL-PRO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-CS-001', 'CONE STIR SET HONDA SCOOPY', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-CS-002', 'CONE STIR SET YAMAHA MIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-CS-003', 'CONE STIR SET HONDA SUPRA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-CS-004', 'CONE STIR SET YAMAHA NMAX', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-G-TUBE 250-R14', 'BAN DALAM 250/275X14', 'FEDERAL BA', 'FEDERAL BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FED-G-TUBE 250-R17', 'BAN DALAM 225/250X17', 'FEDERAL BA', 'FEDERAL BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FED-G-TUBE 275-R14', 'BAN DALAM 275/300X14', 'FEDERAL BA', 'FEDERAL BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FED-G-TUBE 275-R17', 'BAN DALAM 250/275X17', 'FEDERAL BA', 'FEDERAL BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FED-GO-001', 'GEAR OIL MATIC 100 ML', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GO-002', 'GEAR OIL MATIC 120 ML', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GP-001', 'GEAR PKT 14/36T(428HG-100L)STEEL45# HONDA GRAND', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GP-002', 'GEAR PKT 14/35T(428HG-104L)STEEL45# HONDA KARISMA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GP-003', 'GEAR PKT 15/36T(428HG-104L)STEEL45# YAMAHA JUPITER-Z', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GP-004', 'GEAR PKT 15/35T(428HG-100L)STEEL45# YAMAHA VEGA-R NEW', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GP-005', 'GEAR PKT 14/42T(428HG-124L)STEEL45# HONDA MEGA PRO NEW 2011/VERZA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GP-006', 'GEAR PKT 13/45T(428HG-120L)STEEL45# HONDA SUPRA (13/45T)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GP-007', 'GEAR PKT 13/40T(428HG-110L)STEEL45# HONDA SUPRA FIT NEW (13/40T)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GP-008', 'GEAR PKT 14/37T(428HG-106L)STEEL45# HONDA BLADE NEW (2012)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GP-009', 'GEAR PKT 14/35T(428HG-100L)STEEL45# SUZUKI SMASH', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GP-010', 'GEAR PAKET 15/36T(428HG-104L)STEEL45# YAMAHA JUPITER-Z', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-GP-011', 'GEAR PKT 15/40T(428HG-108L)STEEL45# YAMAHA VEGA-ZR-NEW', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBC-001', 'KABEL CLUTCH HONDA MEGAPRO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBC-002', 'KABEL CLUTCH HONDA TIGER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBC-003', 'KABEL CLUTCH HONDA WIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBC-004', 'KABEL CLUTCH SUZUKI SATRIA F-150', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBC-005', 'KABEL CLUTCH YAMAHA VIXION', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBG-001', 'KABEL GAS COMP HONDA BEAT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBG-002', 'KABEL GAS COMP (2PCS) HONDA BEAT ESP (K25) (A&B)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBG-003', 'KABEL GAS COMP HONDA BEAT F1', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBG-004', 'KABEL GAS COMP HONDA SUPRA-X', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBG-005', 'KABEL GAS COMP HONDA WIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBG-006', 'KABEL GAS COMP YAMAHA MIO/MIO SOUL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBG-007', 'KABEL GAS COMP (2PCS) YAMAHA VIXION NEW (A&B)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBG-008', 'KABEL GAS COMP (2PCS) YAMAHA X-RIDE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBR-001', 'KABEL REM HONDA BEAT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBR-002', 'KABEL REM HONDA BEAT F1 NEW', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBR-003', 'KABEL REM HONDA BEAT STREET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBR-004', 'KABEL REM HONDA GRAND', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBR-005', 'KABEL REM HONDA VARIO 150 F1/VARIO 125 ESP', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBR-006', 'KABEL REM HONDA WIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBR-007', 'KABEL REM YAMAHA MIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KBS-001', 'KABEL SPEEDO (DISC BRAKE) HONDA BEAT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KR-001', 'KAMPAS REM HONDA KARISMA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KR-002', 'KAMPAS REM HONDA MEGAPRO-NEW/BEAT/VARIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KR-003', 'KAMPAS REM HONDA SUPRA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KR-004', 'KAMPAS REM YAMAHA JUPITER-MX/VEGA R NEW', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KR-005', 'KAMPAS REM YAMAHA MIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KR-006', 'KAMPAS REM YAMAHA RX-K NEW', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KR-007', 'KAMPAS REM YAMAHA FORCE-1', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KR-008', 'KAMPAS REM HONDA MEGAPRO-NEW/BEAT/VARIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-KR-009', 'KAMPAS REM HONDA GL-PRO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-MR-001', 'MASTER REM KIT HONDA BEAT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-MR-002', 'MASTER REM KIT  HONDA SUPRA-X', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-MR-003', 'MASTER REM KIT  YAMAHA JUPITER MX / MIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-RS-001', 'ROTAK+SARINGAN HONDA BEAT F1 ESP (K81)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-SB-001', 'SHOCK BELAKANG HONDA BEAT F1/BEAT INJECTION', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-SB-002', 'SHOCK BELAKANG HONDA GENIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-SB-003', 'SHOCK BELAKANG (CROME)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-SB-004', 'SHOCK BELAKANG HONDA VARIO 125 F1/VARIO 150 F1', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-SB-005', 'SHOCK BELAKANG HONDA WIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-SB-006', 'SHOCK BELAKANG YAMAHA MIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-SB-007', 'SHOCK BELAKANG (BLACK) YAMAHA NMAX (BLACK)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-001', 'VS BELT HONDA BEAT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-002', 'VS BELT HONDA BEAT (2020)/GENIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-003', 'VS BELT (INJ) HONDA BEAT NEW/BEAT F1', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-004', 'VS BELT HONDA BEAT POP ESP F1', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-005', 'VS BELT HONDA NEW SCOOPY ESP (2018)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-006', 'VS BELT HONDA PCX-150 (2018)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-007', 'VS BELT HONDA PCX-160', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-008', 'VS BELT HONDA VARIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-009', 'VS BELT HONDA VARIO 150 F1', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-010', 'VS BELT (INJ) HONDA VARIO CBS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-011', 'VS BELT HONDA VARIO-160', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-012', 'VS BELT YAMAHA AEROX-155', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-013', 'VS BELT YAMAHA MIO M3', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-014', 'VS BELT YAMAHA MIO/MIO SOUL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-015', 'VS BELT YAMAHA NMAX', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-016', 'VS BELT PKT HONDA BEAT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-017', 'VS BELT PKT HONDA BEAT (2020)/GENIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-018', 'VS BELT PKT (INJ) HONDA BEAT NEW/BEAT F1', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-019', 'VS BELT PKT HONDA BEAT POP ESP F1', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-020', 'VS BELT PKT HONDA NEW SCOOPY ESP(2018)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-021', 'VS BELT PKT HONDA NMAX', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-022', 'VS BELT PKT HONDA PCX-150 (2018)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-023', 'VS BELT PKT HONDA PCX-160', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-024', 'VS BELT PKT HONDA VARIO', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-025', 'VS BELT PKT HONDA VARIO 150 F1', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-026', 'VS BELT PKT (INJ) HONDA VARIO CBS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-027', 'VS BELT PKT HONDA VARIO-160', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-028', 'VS BELT PKT YAMAHA AEROX-155', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-029', 'VS BELT PKT YAMAHA MIO-M3', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED-VB-030', 'VS BELT PKT YAMAHA MIO/MIO SOUL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FED2.25/2.50-17', 'MCTB 2.25/2.50-17', 'FEDERAL BA', 'FEDERAL BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('FED2.75-17', 'MCTB 2.75-17', 'FEDERAL BA', 'FEDERAL BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0C-BLAD-0-20', 'CAM CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0C-FITL-0-20', 'CAM CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0C-SUPR-0-20', 'CAM CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-ATHL-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-BLAD-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-BLAD-0-20-DRO', 'GEAR SET HONDA BLADE', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-BYSO-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-C15R-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-CR15-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-F1ZR-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-GPR1-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-GPRO-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-GPRO-0-20-DRO', 'GEAR SET HONDA MEGA PRO', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-GRAN-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-GRAN-0-20-DRO', 'GEAR SET HONDA GRAND', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-JMXN-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-JUM-0-20-DRO', 'GEAR SET YAMAHA JUPITER MX', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-JUMX-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-JUPZ-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-JUPZ-0-20-DRO', 'GEAR SET YAMAHA JUPITER Z', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-JZFI-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-JZNE-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-KARS-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-KARS-0-20-DRO', 'GEAR SET HONDA KARISMA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-N15R-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-NBLA-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-NMPR-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-NSMA-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-NVIX-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-REVO-0-20', '\"CHAIN KIT REVO,FIT NEW\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-REVO-0-20-DRO', 'GEAR SET HONDA SUPRA FIT NEW', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-RXKI-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-SATR-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-SFN1-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-SFN2-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-SHAX-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-SHOG-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-SMAS-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-SUHI-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-SUPP-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-SUPP-0-20-DRO', 'GEAR SET HONDA SUPRA 100', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-THUN-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-TIGE-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-TIGE-0-20-NFS', 'CHAIN KIT DC TIGER', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-TITA-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-VERZ-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-VEZR-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-VEZR-0-20-DRO', 'GEAR SET YAMAHA VEGA ZR', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-VIK1-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-VIXI-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-VNEW-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-VNEW-0-20-DRO', 'GEAR SET YAMAHA VEGA R NEW', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FFG-0D-VZRN-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-50-0060-0-20', 'CAM CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-50-0062-0-20', 'CAM CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-50-0082-0-20', 'CAM CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-50-0084-0-20', 'CAM CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-50-0086-0-20', 'CAM CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-50-0088-0-20', 'CAM CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-50-0090-0-20', 'CAM CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-50-0098-0-20', 'CAM CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-50-0100-0-20', 'CAM CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-51-0084-0-20', 'CAM CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-70-0096-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-70-0098-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-70-0100-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-70-0102-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-70-0104-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-70-0106-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-70-0108-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0098-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0100-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0102-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0104-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0106-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0108-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0110-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0112-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0114-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0116-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0118-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0120-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0124-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-90-0128-0-20', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-D4-0086-0-20', 'SILENT CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-D4-0088-0-20', 'SILENT CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-D4-0090-0-20', 'SILENT CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-D4-0092-0-20', 'SILENT CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-D4-0096-0-20', 'SILENT CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-D4-0104-0-20', 'SILENT CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FFG-OD-REVO-0-20', 'CHAIN KIT', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FG-000037', 'FMO REXTRON 10W-40 GASOLINE 1L', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FG-000038', 'FMO REXTRON 10W-40 GASOLINE 4', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FG-000039', 'FMO REXTRON 5W-30 GASOLINE 1L', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FG-GS 1', 'GEAR SET SUPRA', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FG-GS 1 1', 'GEAR SET SUPRA FIT NEW', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FG-GS 2', 'GEAR SET GRAND', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FG-GS 5 1', 'GEAR SET JUPITER Z', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FG-GS 5 2', 'GEAR SET JUPITER MX', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FG-GS 6 1', 'GEAR SET VEGA R NEW', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FG-GS 6 2', 'GEAR SET VEGA ZR', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FG-M 50 1', 'FEDGRAND M 50 80/90-14', 'FED G', 'FED-G BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('FG-M 50 2', 'FEDGRAND M 50 90/90-14', 'FED G', 'FED-G BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('FG-M 51', 'FEDGRAND M 51 70/90-14', 'FED G', 'FED-G BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('FG-M 51 1', 'FEDGRAND M 51 80/90-14', 'FED G', 'FED-G BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('FG-M 51 2', 'FEDGRAND M 51 90/90-14', 'FED G', 'FED-G BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('FG-M 52 1', 'FEDGRAND M 52 100/80-14', 'FED G', 'FED-G BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('FG-M 52 2', 'FEDGRAND M 52 110/80-14', 'FED G', 'FED-G BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('FG-M 85 2', 'FEDGRAND M 85 70/90-17', 'FED G', 'FED-G BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('FG-M 85 3', 'FEDGRAND M 85 80/90-17', 'FED G', 'FED-G BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('FG-OIL', 'FED-G OIL 0,8 CC', 'FED G', 'FED-G OIL', NULL, 1, '2026-12-10 09:57:29'),
('FG-OIL MATIC/CC', 'FED-G OIL MATIC SJ10W-30 MB 0.8CC', 'FED G', 'FED-G OIL', NULL, 1, '2026-12-10 09:57:29'),
('FG-S 83 2', '2.50-17FG-S 83(SMASH)', 'FED G', 'FED-G BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FG-S 83 3', '2.75-17FG-S 83(SMASH)', 'FED G', 'FED-G BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FG-S 85 2', '2.50-17FG-S 85(SATRIA)', 'FED G', 'FED-G BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FG-S 85 3', '2.75-17FG-S 85(SATRIA)', 'FED G', 'FED-G BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FG-S 86 2', '2.50-17FG-S 86(SUPORT)', 'FED G', 'FED-G BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FG-S 86 3', '2.75-17FG-S 86(SUPORT)', 'FED G', 'FED-G BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FG-S 87 2', '2.50-17FG-S 87(BINTANG)', 'FED G', 'FED-G BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FG-S 87 3', '2.75-17FG-S 87(BINTANG)', 'FED G', 'FED-G BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FG-S 88 2', '2.50-17FG-S 88(SUPRA)', 'FED G', 'FED-G BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FG-S 88 3', '2.75-17FG-S 88(SUPRA)', 'FED G', 'FED-G BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('FG06455KEV00200', 'BRAKE PAD (H.BLADE)', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FG06455KEV00201', 'BRAKE PAD (H.BEAT)', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FG06455KEV00250', 'BRAKE PAD (H.VARIO)', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FG45120000100150', 'BRAKE SHOE HONDA', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FG4STS839500250', 'BRAKE PAD (YMH JUP MX)', 'FED G', 'FED-G PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FO. GEAR/120 ML', 'FO. GEAR SJ 10 W/30W JASO MB R', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FO. UT50/L NEXT-G', 'FO. UTEC 20W-50 JASO MA/SJ 1 L', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FO. UTM10 30/CC', 'FO. MATIC UTEC 10W-30 JASO MB', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FO. Y-MATIC 40/CC', 'FO. MATIC Y 20W-40 JASO MB/SJ', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FO.FLICK30/CC NEXT-G', 'FO. MATIC FLICK 10W-30 JASO M', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FO.FLICK40/CC NEXT-G', 'FO. MATIC FLICK 10W-40 JASO M', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FO.UT50/CC NEXT-G', 'FO. UTEC 20W-50 JASO MA/SJ 800', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FO.XX30/CC', 'FO. XX 10W-30 JASO MA2/SL 800 CC', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FO.XX30/L', 'FO. XX 10W-30 JASO MA2/SL 1000', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FO.XX50/CC NEXT-G', 'FO. XX 20W-50 JASO MA/SJ 800 CC', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FO.XX50/L NEXT-G', 'FO. XX 20W-50 JASO MA/SJ 1 LT', 'FEDERAL', 'FEDERAL OIL', NULL, 1, '2026-12-10 09:57:29'),
('FP-061F1-KEG-2101', 'GASKET KIT,FUL/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061F1-KEH-2101', 'GASKET KIT,FUL/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061F1-KEV-2101', 'GASKET KIT,FUL/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061F1-KFL-2101', 'GASKET KIT,FUL/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061F1-KG2-2101', 'GASKET KIT,FUL/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061F1-KPH-2101', 'GASKET KIT,FUL/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061F1-KVB-2101', 'GASKET KIT,FUL/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061T1-GN8-2101', 'GASKET KIT,TOP/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061T1-KEG-2101', 'GASKET KIT,TOP/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061T1-KEH-2101', 'GASKET KIT,TOP/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061T1-KEV-2101', 'GASKET KIT,TOP/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061T1-KFL-2101', 'GASKET KIT,TOP/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061T1-KPH-2101', 'GASKET KIT,TOP/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-061T1-KVB-2101', 'GASKET KIT,TOP/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06381-383-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06381-446-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06381-GB5-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06381-GF6-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06381-KCN-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06381-KFM-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06381-KPH-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06381-KVB-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06381-KVY-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06381-KWB-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06381-KY0-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06435-KPP-2700', 'PAD SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06435-KSP-2700', 'PAD SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06455-KEV-2700', 'PAD SET,FR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06455-KPP-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06455-KVB-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06455-KVB-2710', 'PAD SET,FR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06455-KVY-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-06455-KWB-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11603-JMX-2110', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11611-CRY-2110', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11611-FO1-2110', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11611-RXK-2110', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11612-CRY-2110', 'RING SET (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11612-FO1-2110', 'RING SET (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11612-RXK-2110', 'RING SET (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11613-CRY-2110', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11613-FO1-2110', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11613-RXK-2110', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11614-CRY-2110', 'RING SET (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11614-FO1-2110', 'RING SET (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11614-RXK-2110', 'RING SET (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11615-CRY-2110', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11615-FO1-2110', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-11615-RXK-2110', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12105-SHO-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12111-S5R-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12111-S5R-2710', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12111-SAT-2710', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12111-SHO-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12111-SMA-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12111-SPI-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12111-THU-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12113-S5R-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12113-S5R-2710', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12113-SAT-2710', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12113-SHO-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12113-SMA-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12113-SPI-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12113-THU-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12115-S5R-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12115-S5R-2710', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12115-SAT-2710', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12115-SHO-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12115-SMA-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12115-SPI-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12115-THU-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12141-SAT-2120', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12141-SHO-2110', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12141-SPI-2110', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12141-THU-2110', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12143-SAT-2120', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12143-SHO-2110', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12143-SPI-2110', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12143-THU-2110', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12145-SAT-2120', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12145-SHO-2110', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12145-SPI-2110', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12145-THU-2110', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12161-S5R-2310', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12161-SAT-2310', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12161-SKD-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12161-SMA-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12161-SPI-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12161-THU-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P1-S5R-2300', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P1-S5R-2310', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P1-SAT-2310', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P1-SHO-2300', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P1-SMA-2300', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P1-SPI-2300', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P1-THU-2300', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P3-S5R-2300', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P3-S5R-2310', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P3-SAT-2310', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P3-SHO-2300', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P3-SMA-2300', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29');
INSERT INTO `spm_ecom_sap_items` (`item_code`, `item_name`, `brand`, `item_group`, `het`, `is_active`, `last_synced_at`) VALUES
('FP-121P3-SPI-2300', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P3-THU-2300', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P5-S5R-2300', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P5-S5R-2310', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P5-SAT-2310', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P5-SHO-2300', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P5-SMA-2300', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P5-SPI-2300', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-121P5-THU-2300', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-1223A-CRY-2200', 'TENSIONER SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12361-035-2400', 'CAP,TAPPET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-12361-383-2400', 'CAP,HOLE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-129A1-SHO-2700', 'VALVE SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-129A1-SMA-2700', 'VALVE SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13011-GN5-2200', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13011-KBB-2200', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13011-KEG-2200', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13011-KFL-2200', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13011-KPH-2200', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13011-KVB-2200', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13011-KVY-2200', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13011-KWB-2200', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13012-GN5-2200', 'RING SET (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13012-KBB-2200', 'RING SET (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13012-KEG-2200', 'RING SET (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13012-KFL-2200', 'RING SET (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13012-KPH-2200', 'RING SET (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13012-KVB-2200', 'RING SET (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13012-KVY-2200', 'RING SET (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13012-KWB-2200', 'RING SET (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13013-GN5-2200', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13013-KBB-2200', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13013-KEG-2200', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13013-KFL-2200', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13013-KPH-2200', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13013-KVB-2200', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13013-KVY-2200', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13013-KWB-2200', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13014-GN5-2200', 'RING SET (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13014-KBB-2200', 'RING SET (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13014-KEG-2200', 'RING SET (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13014-KFL-2200', 'RING SET (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13014-KPH-2200', 'RING SET (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13014-KVB-2200', 'RING SET (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13014-KVY-2200', 'RING SET (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13014-KWB-2200', 'RING SET (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13015-GN5-2200', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13015-KBB-2200', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13015-KEG-2200', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13015-KFL-2200', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13015-KPH-2200', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13015-KVB-2200', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13015-KVY-2200', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13015-KWB-2200', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13101-GN5-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13101-KBB-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13101-KCM-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13101-KEH-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13101-KFV-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13101-KPH-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13101-KVB-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13101-KVY-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13101-KWB-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13102-GN5-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13102-KBB-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13102-KCM-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13102-KEH-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13102-KFV-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13102-KPH-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13102-KVB-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13102-KVY-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13102-KWB-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13103-GN5-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13103-KBB-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13103-KCM-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13103-KEH-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13103-KFV-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13103-KPH-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13103-KVB-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13103-KVY-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13103-KWB-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13104-GN5-2700', 'PISTON (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13104-KCM-2700', 'PISTON (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13104-KEH-2700', 'PISTON (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13104-KFV-2700', 'PISTON (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13104-KPH-2700', 'PISTON (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13104-KVB-2700', 'PISTON (0.75).', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13104-KVY-2700', 'PISTON (0.75).', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13104-KWB-2700', 'PISTON (0.75).', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13105-GN5-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13105-KCM-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13105-KEH-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13105-KFV-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13105-KPH-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13105-KVB-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13105-KVY-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-13105-KWB-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P1-GN5-2200', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P1-KBB-2200', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P1-KCM-2200', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P1-KEH-2200', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P1-KFV-2200', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P1-KPH-2200', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P1-KVB-2200', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P1-KVY-2200', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P1-KWB-2200', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P2-GN5-2200', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P2-KBB-2200', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P2-KCM-2200', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P2-KEH-2200', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P2-KFV-2200', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P2-KPH-2200', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P2-KVB-2200', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P2-KVY-2200', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P2-KWB-2200', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P3-GN5-2200', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P3-KBB-2200', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P3-KCM-2200', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P3-KEH-2200', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P3-KFV-2200', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P3-KPH-2200', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P3-KVB-2200', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P3-KVY-2200', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P3-KWB-2200', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P4-GN5-2200', 'PAKET PISTON 0.75', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P4-KCM-2200', 'PAKET PISTON 0.75', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P4-KEH-2200', 'PAKET PISTON 0.75', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P4-KFV-2200', 'PAKET PISTON 0.75', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P4-KPH-2200', 'PAKET PISTON 0.75', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P4-KVB-2200', 'PAKET PISTON 0.75', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P4-KVY-2200', 'PAKET PISTON 0.75', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P4-KWB-2200', 'PAKET PISTON 0.75', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P5-GN5-2200', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P5-KCM-2200', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P5-KEH-2200', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P5-KFV-2200', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P5-KPH-2200', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P5-KVB-2200', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P5-KVY-2200', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-131P5-KWB-2200', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-14305-SMA-2110', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-14431-383-2100', 'ARM,VALVE ROCKER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-14431-384-2100', 'ARM,VALVE ROCKER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-14431-GN5-2100', 'ARM,VALVE ROCKER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-14502-086-2200', 'ROLLER,CAM CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-1450A-439-2200', 'TENSIONER SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-1450A-KBB-2200', 'TENSIONER SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-1450A-KW1-2200', 'TENSIONER SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-145P0-086-2110', 'PAKET CAM CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-145P0-KRS-2100', 'PAKET CAM CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-145P0-KWB-2100', 'PAKET CAM CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-14610-086-2210', 'GUIDE,CAM CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-14670-035-2200', 'SPROCKET,GUIDE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-14711-KFM-2700', 'VALVE,IN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-14711-KPH-2700', 'VALVE,IN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-147A1-107-2700', 'VALVE SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-147A1-439-2700', 'VALVE SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-147A1-GN5-2700', 'VALVE SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-147A1-KBB-2700', 'VALVE SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-147A1-KCM-2700', 'VALVE SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-147A1-KFM-2700', 'VALVE SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-147A1-KPH-2700', 'VALVE SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-147A1-KW1-2700', 'VALVE SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-16100-GBG-2110', 'CARBURETOR ASSY', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-16155-413-2100', 'VALVE,FLOAT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-16155-883-2100', 'VALVE,FLOAT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-16155-KJ9-2100', 'VALVE,FLOAT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-16155-KRS-2100', 'VALVE,FLOAT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-16321-FO1-2700', 'DISK SET,CLUTCH 5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-16321-JMX-2700', 'DISK SET,CLUTCH 4', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-16321-JUZ-2700', 'DISK SET,CLUTCH 5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-16321-RXK-2700', 'DISK SET,CLUTCH 6', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17205-GN5-2500', 'ELEMENT,CLEANER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-1763A-MIJ-2700', 'ROLLER SET,WEIGHT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-1763A-MIO-2700', 'ROLLER SET,WEIGHT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-GF6-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-GN5-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-KCJ-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-KCJ-2710', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-KEH-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-KEV-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-KG2-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-KPH-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-KTL-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-KTM-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-KVB-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-17910-KVG-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-18300-KPH-2110', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-18300-KTM-2110', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-18350-GN5-2200', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-18350-KEV-2200', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-18350-KRS-2100', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-18350-KTL-2100', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-18350-KVR-2100', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-21400-SAT-2700', 'DISK SET,CLUTCH 5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-21400-SHO-2700', 'DISK SET,CLUTCH 5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-21400-SMA-2700', 'DISK SET,CLUTCH 4', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-21400-THU-2700', 'DISK SET,CLUTCH 5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-21501-SHO-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-21501-SMA-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-2165A-SPI-2700', 'ROLLER SET,WEIGHT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22110-GN5-2200', 'OUTER COMP,CLUTCH', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22110-KEV-2200', 'OUTER COMP,CLUTCH', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22110-KPH-2200', 'OUTER COMP,CLUTCH', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-2212A-KVB-2700', 'ROLLER SET,WEIGHT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-2212A-KVY-2700', 'ROLLER SET,WEIGHT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-2212A-KWN-2700', 'ROLLER SET,WEIGHT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22201-166-2700', 'DISK SET,CLUTCH 5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22201-GB0-2700', 'DISK SET,CLUTCH 3', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22201-KBW-2700', 'DISK SET,CLUTCH 4', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22201-KPH-2700', 'DISK SET,CLUTCH 4', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22201-KPM-2700', 'DISK SET,CLUTCH 5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22201-KWB-2700', 'DISK SET,CLUTCH 3', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22201-KWW-2700', 'DISK SET,CLUTCH 3', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22201-KWW-2710', 'DISK SET,CLUTCH 3', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22201-KY1-2700', 'DISK SET,CLUTCH 5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22201-KYZ-2700', 'DISK SET,CLUTCH 4', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22201-MR8-2700', 'DISK SET,CLUTCH 4', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22530-KPH-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22535-KFL-2700', 'WEIGHT,PRIM (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22535-KFL-2710', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22535-KPH-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22535-KVB-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22535-KVY-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22535-KWB-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22631-GN5-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22870-GF6-2700', 'CABLE COMP,CLUTCH', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22870-KCJ-2700', 'CABLE COMP,CLUTCH', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22870-KEH-2700', 'CABLE COMP,CLUTCH', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-22870-KG2-2700', 'CABLE COMP,CLUTCH', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23100-KVB-2100', 'V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23100-KVY-2100', 'V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23100-KZR-2100', 'V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23120-GN5-2200', 'GEAR,PRIMARY DRIV', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23120-KFM-2200', 'GEAR,PRIMARY DRIV', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23120-KPH-2200', 'GEAR,PRIMARY DRIV', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-231PA-KVB-2700', 'PAKET V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-231PA-KVY-2700', 'PAKET V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-231PA-KZR-2700', 'PAKET V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-232A0-KVB-2100', 'FACE ASSY,SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-232A5-KVY-2100', 'FACE ASSY,SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23801-GF6-2700', 'SPROCKET,DRIVE 14', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23801-KC6-2700', 'SPROCKET,DRIVE 15', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23801-KCT-2700', 'SPROCKET,DRIVE 14', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23801-KEV-2700', 'SPROCKET,DRIVE 15', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23801-KK1-2700', 'SPROCKET,DRIVE 13', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-23801-KPH-2700', 'SPROCKET,DRIVE 14', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-24701-KEV-2700', 'PEDAL,GEAR /M', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-25H-84', 'CHAIN,CAM', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-25H-88', 'CHAIN,CAM', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-25H-90', 'CHAIN,CAM', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-25H-98', 'CHAIN,CAM', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-27511-SMA-2700', 'SPROCKET,DRIVE 14', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-27511-TOR-2700', 'SPROCKET,DRIVE 14', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-27601-SPI-2100', 'V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-276PA-SPI-2700', 'PAKET V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-28300-KC5-2700', 'ARM ASSY.,KICK STARTER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-28300-KEV-2700', 'ARM ASSY.,KICK STARTER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-28BCS15', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-30400-KCJ-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-30400-KVB-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-30410-GB6-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-30410-GN5-2110', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-30410-KEH-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-30410-KG2-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-30410-KPH-2100', 'CDI UNIT DIGITAL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-30410-KVY-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-30410-KWB-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-30410-KYE-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-30700-GN5-2700', 'CAP,SUPPRESSOR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31120-GN5-2100', 'STATOR COMP /M', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31120-KEV-2100', 'STATOR COMP', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31120-KPH-2100', 'STATOR COMP /M', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31120-KTL-2100', 'STATOR COMP /M', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31120-KTM-2100', 'STATOR COMP /M', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31120-KVB-2100', 'STATOR COMP /M', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31120-KVY-2100', 'STATOR COMP /M', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31213-KEE-2100', 'BRUSH SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-312A1-187-2100', 'BRUSH SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-312A1-KPH-2100', 'BRUSH SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-312A1-KW1-2100', 'BRUSH SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31600-KG1-2100', 'RECTIFIER,REG', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31600-KPH-2100', 'RECTIFIER,REG', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31600-KRS-2100', 'RECTIFIER,REG', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-31600-KVB-2100', 'RECTIFIER,REG', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-32800-SHO-2100', 'RECTIFIER,REG', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-32800-SMA-2100', 'RECTIFIER,REG', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-32900-S5R-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-32900-SAT-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-32900-SMA-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-34901-066-2100', 'BULB,HL 12V25/25W', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-34901-KEV-2100', 'BULB,HL 12V35/30W', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-34901-KPH-2100', 'BULB,HL 12V32/32W', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-34906-GB6-2100', 'BULB,TL 12V18/5W', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-34910-SHN-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-34910-SHO-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-34910-SMA-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-35010-GN5-2210', 'KEY SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-35010-KEV-2200', 'KEY SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-35010-KPH-2200', 'KEY SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-35860-GBG-2200', 'SWITCH,STARTER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-37260-KC5-2700', 'CABLE,TACHOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-37260-KEH-2700', 'CABLE,TACHOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-38110-GN5-270B', 'HORN COMP,12V BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-38110-GN5-270C', 'HORN COMP,12V CHR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-38110-KPH-270B', 'HORN COMP,12V', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-38300-KEV-2200', 'RELAY ASSY,WINKER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-38501-KPH-2200', 'SWITCH,STARTER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-41241-GB4-2700', 'DAMPER SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-41241-KFL-2700', 'DAMPER SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-41241-KSP-2700', 'DAMPER SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-41241-KW7-2700', 'DAMPER SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-41241-KWB-2700', 'DAMPER SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-GF6-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-GN5-221C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-KCJ-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-KEG-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-KEH-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-KEV-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-KPH-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-KTL-221C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-KTL-222C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-KWB-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-KWW-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-KYE-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-412P1-KYZ-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-420-102', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-420-104', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-420-108', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-42601-GN5-220B', 'HUB,RR WHEEL BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-42601-GN5-220S', 'HUB,RR WHEEL SLV', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-42601-KPH-210S', 'HUB,RR WHEEL SLV', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-42701-028-2200', 'RIM,RR WHL 140X18', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-42701-030-2200', 'RIM,RR WHL 140X17', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-42701-086-2200', 'RIM,FR WHL 120X17', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-42701-383-2200', 'RIM,RR WHL 160X17', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-42701-399-2200', 'RIM,RR WHL 160X18', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-428-100', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-428-102', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-428-104', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-428-106', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-428-108', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-428-110', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-428-112', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-428-120', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-428-128', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-43120-362-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-43125-KGA-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-43125-KPH-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-4312A-362-2700', 'SHOE SET,BRAKE + SPRING', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-4312A-KGA-2700', 'SHOE SET,BRAKE + SPRING', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-43130-KVB-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-4313A-KVB-2700', 'SHOE SET,BRAKE + SPRING', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-43450-KVB-2700', 'CABLE, RR BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-43450-KVY-2700', 'CABLE, RR BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-436AA-SHO-2200', 'PILLION KIT (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-44830-GF6-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-44830-GN5-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-44830-KC6-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-44830-KCJ-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-44830-KEH-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-44830-KEV-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-44830-KEV-2710', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-44830-KTL-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-44830-KVB-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-44830-KVY-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-45105-KG2-2700', 'PAD SET,FR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-45120-001-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-4512A-001-2700', 'SHOE SET,BRAKE + SPRING', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-45450-GN5-2700', 'CABLE,FR BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-45450-KEV-2700', 'CABLE,FR BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-45450-KPH-2700', 'CABLE,FR BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-45450-KPH-2710', 'CABLE,FR BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-507AA-KEH-2200', 'PILLION KIT (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-507AA-KEV-2200', 'PILLION KIT (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-51401-KEV-2700', 'SPRING,FR FORK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-51401-KPH-2700', 'SPRING,FR FORK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-51490-GN5-2700', 'SEAL SET,FR FORK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-51490-KC5-2700', 'SEAL SET,FR FORK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-51490-KGH-2700', 'SEAL SET,FR FORK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-520-106', 'CHAIN,DRIVE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-52400-KVB-2700', 'SHOCK ABS,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-52A00-GF6-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-52A00-GN5-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-52A00-KC5-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-52A00-KCJ-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-52A00-KEV-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-52A00-KPH-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-52A00-KTM-270B', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-52A00-KWB-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-53100-KG2-2100', 'PIPE STEERING HAN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-53205-KEV-211B', 'COVER,FR HDL BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-53205-KPH-211B', 'COVER,FR HANDLE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-53205-KTL-220B', 'COVER,FR HDL BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-53205-KTL-221B', 'COVER,FR HDL BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-53205-KTM-220B', 'COVER,FR HDL BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-53206-KRS-2200', 'COVER,RR HANDLE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-53206-KTM-2200', 'COVER,RR HANDLE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-5320A-KTL-2200', 'COVER,RR HANDLE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-532A1-028-2100', 'RACE SET,STEERING', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-532A1-GN5-2100', 'RACE SET,STEERING', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-54410-RC1-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-54410-THU-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-5441A-THU-2700', 'SHOE SET,BRAKE + SPRING', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-58100-SHN-2700', 'CABLE,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-58100-SHO-2700', 'CABLE,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-58300-S5R-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-58300-SHN-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-58300-SHO-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-58300-SMA-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-59100-TOR-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-59300-THU-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6000', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6001', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6004', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6007', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-61100-GN5-210B', 'FENDER,FR (BLK)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-61100-KEV-210B', 'FENDER,FR (BLK)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-61100-KPH-210B', 'FENDER A,FR (BLK)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-61100-KTL-220B', 'FENDER,FR (BLK)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-61100-KTM-220B', 'FENDER,FR (BLK)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-61101-GBG-210B', 'FENDER A,FR BLK/5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-61102-GBG-210B', 'FENDER B,FR BLK/5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6200', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6201', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62012Z', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6201RS', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6202', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6203', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62032Z', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6203RS', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6204', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6205', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6207', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62100-SAT-2700', 'SHOCK ABS,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62100-SKD-2700', 'SHOCK ABS,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62100-SPI-2700', 'SHOCK ABS,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62A00-S5R-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62A00-S5R-2710', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62A00-SHO-2710', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62A00-SKW-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62A00-SMA-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62A00-SMN-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-62A00-THU-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-63/22', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-63/28', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6300', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-63002Z', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6300RS', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6301', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-63012Z', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6301RS', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6302', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6304', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-6305', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-64110-SHO-220B', 'HUB,RR WHEEL BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-64110-SHO-220S', 'HUB,RR WHEEL SLV', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-64110-SMA-220B', 'HUB,RR WHEEL BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-64110-SMA-220S', 'HUB,RR WHEEL SLV', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-64303-GN5-2100', 'COVER,MAIN PIPE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-64320-KEV-2100', 'COVER,MAIN PIPE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-64410-SPI-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-645P1-S5N-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-645P1-SAT-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-645P1-SAT-221C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-645P1-SHO-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-645P1-SMA-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-645P1-SMN-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-645P1-THU-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-64651-SHO-2700', 'DAMPER SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-69100-SPI-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-80100-KEV-2100', 'FENDER,RR (BLK)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-81801-FZR-2100', 'BRUSH SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-81801-JUZ-2100', 'BRUSH SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-82RH-100', 'CHAIN,CAM', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-82RH-102', 'CHAIN,CAM', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29');
INSERT INTO `spm_ecom_sap_items` (`item_code`, `item_name`, `brand`, `item_group`, `het`, `is_active`, `last_synced_at`) VALUES
('FP-900A2-333-2220', 'TAPPET ADJUST SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-92RH-100', 'CHAIN,CAM', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-92RH-102', 'CHAIN,CAM', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-92RH-92', 'CHAIN,CAM', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-93822-ALF-2700', 'SPROCKET,DRIVE 14', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-93822-CRY-2700', 'SPROCKET,DRIVE 15', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-93822-RXK-2700', 'SPROCKET,DRIVE 15', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1186-JPZ-2400', 'CAP,TAPPET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E11F1-JPZ-2101', 'GASKET KIT,FUL/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E11F1-VGR-2101', 'GASKET KIT,FUL/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E11F1-VZR-2101', 'GASKET KIT,FUL/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E11T1-JPZ-2101', 'GASKET KIT,TOP/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E11T1-VGR-2101', 'GASKET KIT,TOP/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E11T1-VZR-2101', 'GASKET KIT,TOP/NA', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1603-JPZ-2110', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1603-MIO-2110', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1603-VZR-2200', 'RING SET (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1605-JPZ-2110', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1605-MIO-2110', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1605-VZR-2200', 'RING SET (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1607-JPZ-2110', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1607-MIO-2110', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1607-VZR-2200', 'RING SET (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1631-CRY-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1631-FO1-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1631-JPZ-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1631-MIO-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1631-RXK-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1631-VZR-2700', 'PISTON (STD)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1635-CRY-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1635-FO1-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1635-RXK-2700', 'PISTON (0.25)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1636-CRY-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1636-FO1-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1636-JPZ-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1636-MIO-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1636-RXK-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1636-VZR-2700', 'PISTON (0.50)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1637-CRY-2700', 'PISTON (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1637-FO1-2700', 'PISTON (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1637-RXK-2700', 'PISTON (0.75)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1638-CRY-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1638-FO1-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1638-JPZ-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1638-MIO-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1638-RXK-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1638-VZR-2700', 'PISTON (1.00)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1650-JMX-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1650-JPZ-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1650-MIO-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1650-RXK-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E1651-VZR-2300', 'CONN ROD KIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P1-CRY-2300', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P1-FO1-2300', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P1-JPZ-2300', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P1-MIO-2300', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P1-RXK-2300', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P1-VZR-2300', 'PAKET PISTON STD', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P5-CRY-2300', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P5-FO1-2300', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P5-RXK-2300', 'PAKET PISTON 0.25', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P6-CRY-2300', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P6-FO1-2300', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P6-JPZ-2300', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P6-MIO-2300', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P6-RXK-2300', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P6-VZR-2300', 'PAKET PISTON 0.50', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P7-CRY-2300', 'PAKET PISTON 0.75', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P7-FO1-2300', 'PAKET PISTON 0.75', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P7-RXK-2300', 'PAKET PISTON 0.75', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P8-CRY-2300', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P8-FO1-2300', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P8-JPZ-2300', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P8-MIO-2300', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P8-RXK-2300', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E16P8-VZR-2300', 'PAKET PISTON 1.00', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E21A1-CRY-2700', 'VALVE SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E4711-JPN-2100', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E4711-JPZ-2100', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E4711-VGN-2100', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E4711-VGR-210C', 'MUFFLER,EXHAUST', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E6321-VIN-2700', 'DISK SET,CLUTCH 5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E6321-VIX-2700', 'DISK SET,CLUTCH 5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E6321-VZR-2700', 'DISK SET,CLUTCH', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E6331-JMN-2700', 'DISK SET,CLUTCH 5', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E6620-JMX-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E6620-JPZ-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E6620-MIO-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E6620-VZR-2700', 'WEIGHT PRIMARY (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E7641-MIJ-2100', 'V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E7641-MIO-2100', 'V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E76A0-MIO-2100', 'FACE ASSY,SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E76PA-MIJ-2700', 'PAKET V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-E76PA-MIO-2700', 'PAKET V-BELT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F1511-JMX-220B', 'FENDER,FR (BLK)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F1511-JPZ-220B', 'FENDER,FR (BLK)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F1511-VGN-220B', 'FENDER,FR (BLK)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F2210-JMX-2700', 'SHOCK ABS,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F2210-MIO-2700', 'SHOCK ABS,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F2210-VIX-2700', 'SHOCK ABS,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F22A0-F1Z-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F22A0-FO1-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F22A0-JPZ-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F22A0-RXK-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F22A0-VGN-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F22A0-VGR-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F22A0-VZR-2700', 'SHOCK ABS SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F314A-JPZ-2700', 'SEAL SET,FR FORK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F530A-JMX-2700', 'SHOE SET,BRAKE + SPRING', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F530A-MIO-2700', 'SHOE SET,BRAKE + SPRING', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F530K-JMX-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F530K-MIO-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F530K-VZR-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F5330-F1Z-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F5330-RXK-2700', 'SHOE SET,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F533A-RXK-2700', 'SHOE SET,BRAKE + SPRING', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F5364-RXK-2700', 'DAMPER SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F5364-VZR-2700', 'DAMPER SET,RR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P0-BYS-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P0-VZR-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P1-JZ1-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P2-VIX-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P5-VGN-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P6-JUZ-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P7-CRY-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P7-RXK-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P8-JMX-222C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P9-ALF-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P9-JMX-220C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F54P9-JMX-221C', 'PAKET DRIVE CHAIN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6110-RXK-2100', 'PIPE STEERING HAN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6110-RXK-2110', 'PIPE STEERING HAN', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6143-JMX-220B', 'COVER,FR HDL BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6143-JPZ-220B', 'COVER,FR HDL BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6143-VGN-220B', 'COVER,FR HDL BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6145-JMX-220B', 'COVER,RR HDL BLK', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6145-VGN-2200', 'COVER,RR HANDLE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6301-JMX-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6311-JPZ-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6311-MIO-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6311-MIS-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6311-VGN-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F6351-MIO-2700', 'CABLE,BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-F74AA-JMX-2200', 'PILLION KIT (SET)', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H12V1818H4', 'BULB,H4 12V18/18W', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H12V2525H4', 'BULB,H4 12V25/25W', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H12V3535H4', 'BULB,H4 12V35/35W', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H12V3535H5', 'BULB,H5 12V35/35W', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H1801-MIO-2100', 'BRUSH SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H1960-BYS-2100', 'RECTIFIER,REG', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H1960-JPZ-2100', 'RECTIFIER,REG', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H1960-MIO-2100', 'RECTIFIER,REG', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H1960-VIX-2100', 'RECTIFIER,REG', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H2370-JPZ-2300', 'CAP,SUPPRESSOR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H2370-MIO-2200', 'CAP,SUPPRESSOR', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H3550-FZR-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H3550-JMX-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H3550-JPZ-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H3550-MIO-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H3550-MIS-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H3550-RXK-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H3550-VGR-2700', 'CABLE,SPEEDOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H3560-RXK-2700', 'CABLE,TACHOMETER', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H5540-JMX-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H5540-JPZ-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H5540-MIO-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-H5540-VGR-2100', 'CDI UNIT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-SC205', 'BEARING,BALL', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-W0045-F1Z-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-W0045-FZR-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-W0045-JMX-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-W0045-MIO-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-W0045-RXK-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-W0045-VZR-2700', 'PAD SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-WF631-FZR-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-WF631-RXK-2700', 'CABLE COMP,THROTT', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-XH250-JPZ-2200', 'KEY SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP-XH250-MIO-2200', 'KEY SET', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP451200010700', 'SHOE SET BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FP451200012700', 'SHOE SET BRAKE', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-101-4T0102', 'ENI I-RIDE MOTO 4T MATIC ID 10W-40 12X1.0 LTR', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-101-RO0401', 'Rotra 80W90 100 ml 24x0.1 Ltr', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-2T0710', 'I Ride Moto 2T Plus ID', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-2T0910', 'I Ride Moto 2T Smokeless ID 24x07L', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-2T1010', 'I Ride Moto 2T Plus ID 24x0.7 L', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-2T1010B', 'I Ride Moto 2T Plus ID 24x0.7L [B]', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T0109', '4T SUPER 20W 50 1.2L API SG/CD', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T0401', '4T Super PET 24x0.8 Ltr', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T0502', '4T Super PET 24x1.0 Ltr', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T0602', '4T Supra PET 12x1L', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T0701', '4T Supra PET 12x0.8L', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T1301', '4T Super Hitech 10W40 0.8L API SL-CS 12x0.8 Ltr', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T1302', 'City Hitech 4T 5W40 24x1.0 Ltr', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T1402', '4T Super Hitech 10W40 10L API SL-CS 12x1.0 Ltr', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T1502', '4T Power HD SAE 20W50 API SF/CC 24x0.8 Ltr', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T1601', '4T Matic I Ride Moto ID 10W30 12x0.8 Ltr', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T1701', '4T Matic I Ride Moto ID 10x40W 12x0.8 Ltr', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T1801', 'I RIDE MOTO 4T SUPER ID 20W-50 24x0.8L', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T1902', 'I Ride Moto 4T Super ID 20W-50 24x1L', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-4T2002', 'i-Ride Scooter ID 5W-40 24X1LT CS', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FPRT-102-GM0212', 'Gear Matic 24x0.12 Ltr', 'AGIP', 'AGIP', NULL, 1, '2026-12-10 09:57:29'),
('FSC25-84LE', '\"CAM CHAIN CRY,VGR,JUP\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC25H-100LE', 'CAM CHAIN CB K1', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC25H-60LE', 'CAM STATER', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC25H-62LE', 'CAM STATER', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC25H-82LE', '\"CAM CHAIN C70,CUB\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC25H-84LE', '\"CAM CHAIN GRAND,PRIMA\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC25H-86LE', 'CAM CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC25H-88LE', '\"CAM CHAIN LEGENDA,FIT\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC25H-90LE', '\"CAM CHAIN BLADE,REVO ABS\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC25H-98LE', '\"CAM CHAIN MAX,PRO\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC420SB-100', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC420SB-102', '\"DRIVE CHAIN BLADE, REVO ABS\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC420SB-104', 'DRIVE CHAIN KHARISMA', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC420SB-106', 'DRIVE CHAIN KAZE', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC420SB-108', 'DRIVE CHAIN N VEGA JPZ', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC420SB-96', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC420SB-98', 'DRIVE CHAIN', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-100', '\"DRIVE CHAIN GRAND,JUP\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-102', '\"DRIVE CHAIN BLITZ,ARASHI\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-104', '\"DRIVE CHAIN SUPRA,TOR,JUP Z\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-106', 'DRIVE CHAIN FIT NEW', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-108', '\"DRIVE CHAIN WIN,KAZE\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-110', '\"DRIVE CHAIN GL MAX,KING,RXS\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-112', '\"DRIVE CHAIN PRO NEO,MEGAPRO,GL PRO\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-114', 'DRIVE CHAIN JMX NEW', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-116', 'DRIVE CHAIN CS1', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-118', 'DRIVE CHAIN SCORPIO', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-120', '\"DRIVE CHAIN RXZ,VIX,SAT FU\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-124', '\"DRIVE CHAIN M.PRO NEW,RGR\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-128', 'DRIVE CHAIN SAT 120', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('FSC428-98', '\"DRIVE CHAIN SHO,VGR,SMA\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:29'),
('GBS-1', 'PAKET BRAKESHOE GENSTAR 1', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GJ.200/215X17', 'TUBE GENSTAR 200/215X17', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GJ.225/250X17', 'TUBE GENSTAR 225/250X17', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GJ.250/275X14', 'TUBE  GENSTAR 250/275X14', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GJ.250/275X17', 'TUBE GENSTAR 250/275x17', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GJ.275/300X14', 'TUBE GENSTAR 275/300X14', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9000', 'STANDARD DULL LACQUER', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-901', 'CANDY TONE HONDA RED', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-902', 'CANDY TONE HONDA YELLOW', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-903', 'CANDY TONE HONDA BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-904', 'CANDY TONE YAMAHA GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-905', 'CANDY TONE SUZUKI BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-906', 'CANDY TONE YAMAHA RED', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-907', 'BUNGLON GP RED', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-908', 'BUNGLON GP GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-909', 'BUNGLON GP BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9093', 'STANDARD DARK CHROME YELLOW', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-910', 'BUNGLON GP ALPEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9102', 'METALIC METALLIC YELLOW', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-911', 'BUNGLON GP BROMO', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-913', 'STANDARD DEEP GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9139', 'METALIC METALLIC BLACK', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-914', 'STANDARD ORANGE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9140', 'METALIC PEARL WHITE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9142', 'METALIC RED PURPLE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9143', 'METALIC BLUE PURPLE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9161', 'METALIC MILANO BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9168', 'STANDARD HAPPY RED DOFF', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9172', 'STANDARD GULL YELLOW', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9173', 'STANDARD NINJA GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9174', 'METALIC JUPITER ORANGE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9175', 'METALIC SHOGUN BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9176', 'METALIC M.SHOGUN GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9177', 'STANDARD SHOGUN YELLOW', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9178', 'METALIC OXER ORANGE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9179', 'METALIC METALLIC GRAN PINK', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-918', 'STANDARD PURPLE ANGLE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9189', 'METALIC LAGUNA GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-919', 'STANDARD CARULEAN BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9190', 'METALIC METALLIC RED', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9191', 'METALIC BLUE PEARL', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9192', 'METALIC SONIC BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9193', 'METALIC NEON GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9194', 'METALIC CENTURY BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9195', 'METALIC CELESTIAL BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9196', 'METALIC EMERALD GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9199', 'METALIC METALLIC BROWN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9200', 'METALIC EMPEROR RED', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9210', 'STANDARD EXCLUSIVE MAROON', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9216', 'METALIC CURACAO BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-923', 'STANDARD SIGNAL RED', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-925', 'STANDARD CHROME YELLOW', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9252', 'METALIC NATIER BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9265', 'METALIC ANTRACITE GREY', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-927', 'STANDARD LEAF GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9271', 'METALIC BURGUND RED', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-928', 'STANDARD DARK BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-930', 'STANDARD ROSE PINK', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-935', 'SPECIAL GOLD', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-936', 'METALIC SILVER', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-937', 'STANDARD GRASS GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9380', 'METALIC LIGHT GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9381', 'METALIC GP.GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-939', 'STANDARD BLACK', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-940', 'STANDARD WHITE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-941', 'STANDARD YELLOW', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9431', 'STANDARD STRONG BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9432', 'STANDARD SAPHIRE BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9454', 'STANDARD EXCLUSIVE BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9455', 'STANDARD HINO GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9457', 'STANDARD BELL FLOWER', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9458', 'STANDARD ARTIC WHITE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9459', 'STANDARD EXCLUSIVE GREY', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9461', 'STANDARD L300 TOBACO BROWN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-947', 'STANDARD BALTIC WHITE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9479', 'STANDARD METROPOLITAN BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9502', 'STANDARD INDIGO BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9505', 'STANDARD LEMARI ES GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9511', 'METALIC NEON BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9512', 'METALIC BLUE MOON', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9522', 'STANDARD ARMY GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9540', 'STANDARD CLEAR', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9546', 'STANDARD CAMEL YELLOW', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9548', 'STANDARD COLT YELLOW', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9580', 'METALIC SILVER METALLIC', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9773', 'STANDARD MADORAS BROWN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-979', 'CANDY TONE VARIO PINK', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-980', 'CANDY TONE RAYBAN BLACK', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-984', 'STANDARD BLACK DOF', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-986', 'STANDARD SPECIAL RED', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-988', 'SPECIAL TEMBAGA', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-999', 'SPECIAL SUPER GOLD', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9990', 'STANDARD SUPER WHITE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9991', 'FLUORESCENT RED', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9992', 'FLUORESCENT PINK', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9993', 'FLUORESCENT GREEN', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9994', 'FLUORESCENT BLUE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9995', 'FLUORESCENT YELLOW', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9996', 'FLOURESCENT ORANGE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9997', 'FLAT WHITE (CAT DASAR)', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9998', 'PRIMER GREY (CAT DASAR)', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-9999', 'PRIMER RED (CAT DASAR)', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-CHROME', 'SPECIAL CHROME', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-FLINKOTE', 'SPECIAL BLACK (TAHAN KARAT)', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-HI-TEMP BLACK', 'SPECIAL BLACK (TAHAN PANAS)', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-HI-TEMP SILVER', 'SPECIAL SILVER (TAHAN PANAS)', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GP500-REMOVER', 'SPRAY  PERONTOK CAT SEMPROT', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:29'),
('GRAND/CC', 'GRAND 800CC(20W-50)', 'OLI UNIVERSAL GRAND', 'OLI UNIVERSAL GRAND', NULL, 1, '2026-12-10 09:57:29'),
('GS-43125-KPH-000', 'HONDA KHARISMA\"KPH\"', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GS-45120-001-000', 'SUPRA \"ASPIRA\" & \"FEDERAL\"', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GS-54410-RC1-000', 'SUZUKI', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GS-F5330-FIZ-000', 'YAMAHA \"CUB\" & YAMAHA \"YB 100\"', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GSB-1', 'PAKET BRAKE SHOE GENSTAR 1', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GSB-2', 'PAKET BRAKE SHOE GENSTAR 2', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GSB-3', 'PAKET BRAKE SHOE GENSTAR 3', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('GSB-4', 'PAKET BRAKE SHOE GENSTAR 4', 'GENSTAR', 'GENSTAR', NULL, 1, '2026-12-10 09:57:29'),
('H0001', 'KAOS', '', 'HADIAH', NULL, 1, '2026-12-10 09:57:29'),
('HD-20102-KWB-00', 'GEAR SET BLADE', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('HD-20104-KPH-00', 'DUURO PDC.KHARISMA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('HD-28100-GN5-00', 'GEAR SET GRAND', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('HD-28104-KEV-00', 'DUURO PDC.SUPRA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('HD-28106-KTL', 'DUURO OLD REVO SUPRA FIT NEW', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('HD-28106-KTL-00', '\"DUURO PDC.REVO FIT,FIT NEW\"', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('HD-28112-KEH-00', 'GEAR SET GL PRO', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:29'),
('HK-06381-KFM-110', 'CONN ROD KIT', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-06381-KPH-110', 'CONN ROD KIT', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-06381-KVB-110', 'CONN ROD KIT', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-06381-KVY-110', 'CONN ROD KIT', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13011-GN5-110', 'RING SET (STD)', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13011-KPH-110', 'RING SET (STD)', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13011-KVB-120', 'RING SET (STD)', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13011-KVY-120', 'RING SET (STD)', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13011-KWB-120', 'RING SET (STD)', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13012-GN5-110', '\"RING SET (0,25)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13012-KPH-110', '\"RING SET (0,25)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13012-KVB-120', '\"RING SET (0,25)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13012-KVY-120', '\"RING SET (0,25)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13012-KWB-120', '\"RING SET (0,25)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13013-GN5-110', '\"RING SET (0,50)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13013-KPH-110', '\"RING SET (0,50)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13013-KVB-120', '\"RING SET (0,50)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13013-KVY-120', '\"RING SET (0,50)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13013-KWB-120', '\"RING SET (0,50)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13014-GN5-110', '\"RING SET (0,75)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13014-KPH-110', '\"RING SET (0,75)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13014-KVB-120', '\"RING SET (0,75)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13014-KVY-120', '\"RING SET (0,75)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13014-KWB-120', '\"RING SET (0,75)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13015-GN5-110', '\"RING SET (1,00)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13015-KPH-110', '\"RING SET (1,00)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13015-KVB-120', '\"RING SET (1,00)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13015-KVY-120', '\"RING SET (1,00)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13015-KWB-120', '\"RING SET (1,00)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13021-KPH-110', '\"RING SET (0,25)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13031-KPH-110', '\"RING SET (0,50)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13041-KPH-110', '\"RING SET (0,75)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-13051-KPH-110', '\"RING SET (1,00)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-34901-066-110', '\"BULB,HL 12V-25/25W\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-34906-GB6-110', '\"BULB,HL 12V-18/5W\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-51490-GN5-110', '\"SEAL SET, FR FORK\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-51490-KGH-110', '\"SEAL SET, FR FORK\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-90756-149-841', 'RSD 27x39x10.5', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91201-030-110', 'S 20x34x7', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91201-148-110', 'SD 12x22x5', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91201-179-110', 'S 30x42x4.5', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91201-324-110', 'SD 6.5x14.5x7', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91201-GBG-110', 'S 30x42x4.5', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91202-035-110', 'LSD 18.9x30x5 HS', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91202-GB4-110', 'S 18.9x28x5', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91203-035-110', 'S 17x29x5', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91204-259-110', 'SD 16x28x7 HS', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91204-KPH-110', 'SD 17x30x5', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91205-HB2-110', 'S 13.8x24x5', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91206-286-110', 'SD 14x28x7', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91208-KB4-110', 'SD 11.6x24x10 HS', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91251-KPH-110', 'DD 21x37x7', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('HK-91251-KPH-111', 'DD2 27x40x4.5', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:29'),
('IC-09-162', 'SPOKE SET (ZINC)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-159', 'SPOKE SET (ZINC), 225-17', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-159C', 'SPOKE SET (CHROME), 225-17', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-162', 'SPOKE SET (ZINC), 300-17', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-162C', 'SPOKE SET (CHROME), 300-17', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-164', 'SPOKE SET (ZINC), 300-18', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-164C', 'SPOKE SET (CHROME), 300-18', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-166', 'SPOKE SET (ZINC)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-166C', 'SPOKE SET (CHROME)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-172', 'SPOKE SET (ZINC), 250-18', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-172C', 'SPOKE SET (CHROME), 250-18', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-184', 'SPOKE SET (ZINC), 275-18', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-184C', 'SPOKE SET (CHROME), 275-18', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-196', 'SPOKE SET (ZINC), 275-19', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-10-196C', 'SPOKE SET (CHROME), 275-19', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-12-159', 'SPOKE SET (ZINC), 225-17', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-12-159C', 'SPOKE SET (CHROME), 225-17', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-12N5-3B', 'BATTERY, 12VOLT-5AH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-12V3535-H4', 'HALOGEN BULB, HEADLIGHT 12V 35/35W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-12V3535-H5', 'HALOGEN BULB, HEADLIGHT 12V 35/35W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-12V3535-H6', 'HALOGEN BULB, HEADLIGHT 12V 35/35W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-225-17-P012', 'TIRE 225-17  (MOTIF P012)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-225-17-P022', 'TIRE 225-17  (MOTIF P022)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-225-17-P051', 'TIRE 225-17  (MOTIF P051)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-225-17-P052', 'TIRE 225-17  (MOTIF P052)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-225/250-17', 'TUBE, TIRE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-250-17-P012', 'TIRE 250-17  (MOTIF P012)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-250-17-P022', 'TIRE 250-17  (MOTIF P022)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-250-17-P051', 'TIRE 250-17  (MOTIF P051)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-250-17-P052', 'TIRE 250-17  (MOTIF P052)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-250/275-17', 'TUBE, TIRE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-250/275-18', 'TUBE, TIRE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-25H-100L', 'CHAIN, CAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-25H-82L', 'CHAIN, CAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-25H-84L', 'CHAIN, CAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-25H-86L', 'CHAIN, CAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-25H-88L', 'CHAIN, CAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-25H-98L', 'CHAIN, CAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-275-17-P012', 'TIRE 275-17  (MOTIF P012)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-275-17-P022', 'TIRE 275-17  (MOTIF P022)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-275-17-P051', 'TIRE 275-17  (MOTIF P051)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-275-17-P052', 'TIRE 275-17  (MOTIF P052)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-300/325-17', 'TUBE, TIRE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-300/325-18', 'TUBE, TIRE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-420-000', 'CONNECTING CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-420-100L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-420-104L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-420-110L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-420-98L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-428-000', 'CONNECTING CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-428-100L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-428-104L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-428-106L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-428-108L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-428-110L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-428-112L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-428-120L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-428-128L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-428-96L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-428-98L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-520-106L', 'CHAIN, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6000', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6000ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6001', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6001ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6002ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6003', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6003ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6004ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6200ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6201-2RS', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6201ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6202', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6202ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6203-2RS', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6203ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6204', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6204ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6205', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6205ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-63/28-C3', 'BEARING, BALL (RACING )', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6300', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6300-2RS', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6300ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6301', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6301-2RS', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6301ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6302-2RS', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6302ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6304', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-6304ZZ', 'BEARING, BALL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-82RH-100', 'CHAIN, CAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-82RH-102', 'CHAIN, CAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-92RH-88', 'CHAIN, CAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-92RH-92', 'CHAIN, CAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-A7TC', 'PLUG, SPARK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-CB-06V2525-H4', 'BULB, HEADLIGHT  6V 25/25W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-CB-12V3535-H4', 'BULB, HEADLIGHT 12V 35/35W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-CB-12V3535-H4/B', 'BULB, HEADLIGHT 12V 35/35W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-CB-12V3535-H5', 'BULB, HEADLIGHT 12V 35/35W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-CB-12V3535-H6', 'BULB, HEADLIGHT  12V 35/35W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-CIC3700', 'CARB & INJECTOR CLEANER (370CC)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-CR7EH-9', 'PLUG, SPARK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-D8TC', 'PLUG, SPARK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-DP5000', 'DIESEL PURGE (500 CC)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-E5TC', 'PLUG, SPARK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-E6TC', 'PLUG, SPARK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-FB-12V1000-15S', 'BULB, FLASER 12V 10W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-FB-12V1000-T13', 'BULB, FLASHER 12V 10W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-FSR-012-103', 'RELAY,  WINKER (12 VOLT)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29');
INSERT INTO `spm_ecom_sap_items` (`item_code`, `item_name`, `brand`, `item_group`, `het`, `is_active`, `last_synced_at`) VALUES
('IC-FSR-612-213', 'RELAY,  WINKER (6~12 VOLT) WITH SOUND', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-FSR-612-223', 'RELAY,  WINKER (6~12 VOLT)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-GM2.5A-3C-2', 'BATTERY, 12VOLT-2.5AH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-GM3-3B', 'BATTERY, 12VOLT-3AH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-GM4-3B', 'BATTERY, 12VOLT-4AH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-GM5Z-3B', 'BATTERY, 12VOLT-5AH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB-12V2525-H4', 'HALOGEN BULB, HEADLIGHT 12V 25/25W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB-12V2525-H5', 'HALOGEN BULB, HEADLIGHT 12V 25/25W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB-12V2525-H6', 'HALOGEN BULB, HEADLIGHT 12V 25/25W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB-12V3530-H5', 'HALOGEN BULB, HEADLIGHT 12V 35/30W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB-12V3535-H4', 'HALOGEN BULB, HEADLIGHT 12V 35/35W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB-12V3535-H5', 'HALOGEN BULB, HEADLIGHT 12V 35/35W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB-12V3535-H6', 'HALOGEN BULB, HEADLIGHT 12V 35/35W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB001-B01M', 'HELMET I-SPEED BLACK, RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB001-B02M', 'HELMET I-SPEED BLACK DOF,RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB001-B06M', 'HELMET I-SPEED RED,RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB001-T01M', 'HELMET I-SPEED BLACK, TRANS-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB001-T03M', 'HELMET I-SPEED WHITE, TRANS-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB002-B01M', 'HELMET SAMURAI BLACK,RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB002-B04M', 'HELMET SAMURAI BLUE, RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB002-B08M', 'HELMET SAMURAI GREY DOF, RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB002-T01M', 'HELMET SAMURAI BLACK, TRANS-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB003-B01M', 'HELMET BLADE BLACK, RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB003-B03M', 'HELMET BLADE WHITE, RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB003-B08M', 'HELMET BLADE GREY DOF, RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB003-R03M', 'HELMET BLADE WHITE, RAINBOW-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HB003-T01M', 'HELMET BLADE BLACK, TRANS-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HC002-B01M', 'HELMET ABSTRAK BLACK, RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HC002-B06M', 'HELMET ABSTRAK RED, RAYBEN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HC002-B08M', 'HELMET ABSTRAK GREY DOF,RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HD001-T03M', 'HELMET SMURF WHITE, TRANS-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HD002-B01M', 'HELMET GHOSTBUSTER BLACK, RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HD002-T01M', 'HELMET GHOSTBUSTER BLACK, TRANS-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HD003-B01M', 'HELMET FELIX BLACK, RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HD004-C14M', 'HELMET GARFIELD ORANGE, CLOUR-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-HD005-B01M', 'HELMET SNOOPY BLACK, RAYBAN-M', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-MF3-3B', 'BATTERY, MAINTENANCE FREE 12VOLT-3AH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-MF5Z-3B', 'BATTERY,  MAINTENANCE FREE 12VOLT-5AH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-MF5Z-3B-10', 'BATTERY,  MAINTENANCE FREE 12VOLT-5AH + ELECTROLYTE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-MFTZ-5S', 'BATTERY, MAINTENANCE FREE 12VOLT-3.5AH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-MFTZ-5S-10', 'BATTERY, MAINTENANCE FREE 12VOLT-4AH  + ELECTROLYTE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-MR003', 'MIRROR SET, BACK (SIZE S)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-MR004', 'MIRROR SET, BACK (SIZE M)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-MR005', 'MIRROR SET, BACK (SIZE L)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-MR114', 'MIRROR SET, BACK (SIZE M)-YAMAHA', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-MR224', 'MIRROR SET, BACK (SIZE M) SUZUKI', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-P3700', 'PENETRANT, AEROSOL (12X370 CC)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-SCR3X4-90', 'CHAIN, CAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IC-TB-12V2105-15D', 'BULB, TAILLIGHT 12V 21/5W', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06381-036-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06381-178-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06381-383-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06381-437-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06381-446-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06381-GB5-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06381-GF6-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06381-KFM-003', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06381-KPH-003', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06381-KW6-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06381-KY0-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06430-KPH-003', 'SHOE SET, BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06455-KPP-003', 'PAD SET, FR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06455-KR3-003', 'PAD SET, FR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-06455-KVB-003', 'PAD SET, FR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-12209-107-002', 'SEAL VALVE STEAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-12209-GB4-002', 'SEAL VALVE STEAM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-12237-GB4-003', 'GUIDE, IN VALVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-12237-KBB-003', 'GUIDE, IN VALVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-12237-KPH-003', 'GUIDE, VALVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-12245-GB4-003', 'GUIDE, EX VALVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-12245-KBB-003', 'GUIDE, EX VALVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-12361-035-001', 'CAP, TAPPET ADJUSTING HOLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-12361-383-001', 'CAP, TAPPET ADJUSTING HOLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-12361-KPH-001', 'COVER, TAPPET ADJUSTING HOLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-087-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-098-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-107-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-126-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-439-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-440-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-GN5-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-KBB-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-KC5-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-KEG-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-KFL-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-KG2-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13011-KPH-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-087-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-098-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-107-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-126-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-439-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-440-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-GN5-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-KBB-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-KC5-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-KEG-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-KFL-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-KG2-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13012-KPH-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-087-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-098-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-107-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-126-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-439-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-440-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-GN5-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-KBB-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-KC5-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-KEG-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-KFL-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-KG2-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13013-KPH-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-087-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-098-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-107-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-126-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-439-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-440-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-GN5-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-KBB-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-KC5-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-KEG-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-KFL-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-KG2-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13014-KPH-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-087-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-098-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-107-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-126-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-439-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-440-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-GN5-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-KBB-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-KC5-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-KEG-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-KFL-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-KG2-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13015-KPH-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-087-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-439-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-440-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-GB0-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-GB1-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-GB6-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-GN5-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-GT0-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-KBB-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-KC5-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-KCM-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-KFV-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-KG2-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-KPH-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13101-KPH-003', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-087-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-439-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-440-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-GB0-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-GB1-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-GB6-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-GN5-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-GT0-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-KBB-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-KC5-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-KCM-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-KFV-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-KG2-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-KPH-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13102-KPH-003', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-087-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-439-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-440-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-GB0-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-GB1-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-GB6-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-GN5-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-GT0-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-KBB-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-KC5-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-KCM-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-KFV-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-KG2-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-KPH-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13103-KPH-003', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-087-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-439-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-440-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-GB0-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-GB1-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-GB6-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-GN5-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-GT0-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-KBB-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-KC5-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-KCM-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-KFV-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-KG2-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-KPH-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13104-KPH-003', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-087-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-439-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-440-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-GB0-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-GB1-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-GB6-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-GN5-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-GT0-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-KBB-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-KC5-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-KCM-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-KFV-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-KG2-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-KPH-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13105-KPH-003', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13111-384-000', 'PIN, PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13111-440-000', 'PIN, PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-13111-GB0-000', 'PIN, PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P1-GN5-000', 'PAKET PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P1-KFV-000', 'PAKET PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P1-KPH-000', 'PAKET PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P2-GN5-000', 'PAKET PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P2-KFV-000', 'PAKET PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P2-KPH-000', 'PAKET PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P3-GN5-000', 'PAKET PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P3-KFV-000', 'PAKET PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P3-KPH-000', 'PAKET PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P4-GN5-000', 'PAKET PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P4-KFV-000', 'PAKET PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P4-KPH-000', 'PAKET PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P5-GN5-000', 'PAKET PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P5-KFV-000', 'PAKET PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-131P5-KPH-000', 'PAKET PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14100-GN5-004', 'CAMSHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14100-KEH-004', 'CAMSHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14100-KG2-004', 'CAMSHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14100-KPH-004', 'CAMSHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14101-040-004', 'CAMSHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14101-GB0-004', 'CAMSHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14311-035-004', 'SPROCKET, TIMING (14T)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14321-440-002', 'SPROCKET, CAM 32T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14321-GBG-002', 'SPROCKET, CAM 28T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14430-KPH-002', 'ARM, VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14431-324-002', 'ARM, VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14431-383-002', 'ARM, VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14431-384-002', 'ARM, VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14431-GN5-002', 'ARM, VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14431-KEH-002', 'ARM, VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-1443A-KVB-002', 'ARM COMP, IN VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-1444A-KVB-002', 'ARM COMP, EX VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14502-086-001', 'ROLLER, CAM CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-1450A-439-003', 'TENSIONER SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-1450A-KPH-003', 'TENSIONER SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-1450A-KW1-003', 'TENSIONER SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14610-086-001', 'GUIDE, CAM CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14670-035-001', 'SPROCKET, GUIDE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-087-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-107-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-383-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-439-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-GB6-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-GN5-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-KBB-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-KC6-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-KCM-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-KPH-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-KVB-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-14711-KW1-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-147A1-107-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-147A1-383-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-147A1-439-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-147A1-GB6-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-147A1-GN5-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-147A1-KBB-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-147A1-KC6-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-147A1-KCM-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-147A1-KPH-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-147A1-KVB-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-147A1-KW1-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-15100-GF6-004', 'PUMP ASSY, OIL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-15100-KEH-004', 'PUMP ASSY, OIL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-15100-KPH-004', 'PUMP ASSY, OIL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-160A1-GN5-003', 'CARBURETOR REPAIR KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-160A1-KEV-003', 'CARBURETOR REPAIR KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-160A1-KG2-003', 'CARBURETOR REPAIR KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-16100-GN5-003', 'CARBURETOR ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-16100-KEH-003', 'CARBURETOR ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-16100-KEV-003', 'CARBURETOR ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-16100-KG2-003', 'CARBURETOR ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-16100-KPH-003', 'CARBURETOR ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-17910-383-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-17910-GB0-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-17910-GB6-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-17910-GN5-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-17910-GN8-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-17910-KC5-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-17910-KEV-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-17910-KPH-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-17910-KTM-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-18350-GN5-001', 'MUFFLER, EXHAUST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-18350-KEV-001', 'MUFFLER, EXHAUST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-18350-KPH-001', 'MUFFLER, EXHAUST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-18350-KRS-001', 'MUFFLER, EXHAUST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-18350-KTL-001', 'MUFFLER, EXHAUST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-18350-KTM-001', 'MUFFLER, EXHAUST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22100-KPH-004', 'OUTER COMP, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22110-GN5-004', 'OUTER COMP, CLUTCH (69T)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22110-KEV-004', 'OUTER COMP, CLUTCH (69T)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22201-166-002', 'DISK, CLUTCH  (1 SET = 5 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22201-GB0-002', 'DISK, CLUTCH  (1 SET = 3 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22201-GN5-002', 'DISK, CLUTCH  (1 SET = 4 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22201-KPH-003', 'DISK, CLUTCH  (1 SET = 4 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22201-KY1-002', 'DISK, CLUTCH  (1 SET = 5 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22535-KFL-003', 'WEIGHT, PRIMARY CLUTCH  (SET)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22535-KFL-103', 'CLUTCH ASSY, SHOE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22535-KPH-003', 'WEIGHT, PRIMARY CLUTCH  (SET)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22535-KPH-103', 'CLUTCH ASSY, SHOE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22631-GN5-002', 'WEIGHT, PRIMARY CLUTCH  (SET)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-2263A-GN5-003', 'CLUTCH ASSY, SHOE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22660-GN5-002', 'OUTER ASSY, PRIMARY CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22660-KPH-004', 'OUTER ASSY, PRIMARY CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-2266B-GN5-002', 'OUTER ONLY, PRIMARY CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-2266B-KPH-002', 'OUTER ONLY, PRIMARY CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22870-439-003', 'CABLE COMP, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22870-GF6-003', 'CABLE COMP, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22870-KC5-003', 'CABLE COMP, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22870-KCJ-003', 'CABLE COMP, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-22870-KEH-003', 'CABLE COMP, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23100-KVB-003', 'BELT, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23221-GN5-004', 'COUNTERSHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23221-KG2-004', 'COUNTERSHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23800-040-004', 'SPROCKET, DRIVE 14T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23801-GF6-004', 'SPROCKET, DRIVE 14T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23801-KC6-004', 'SPROCKET, DRIVE 15T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23801-KCT-004', 'SPROCKET, DRIVE 14T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23801-KEV-004', 'SPROCKET, DRIVE 15T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23801-KF9-004', 'SPROCKET, DRIVE 14T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23801-KK1-004', 'SPROCKET, DRIVE 13T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23801-KPH-004', 'SPROCKET, DRIVE 14T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-23801-KW6-004', 'SPROCKET, DRIVE 14T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-24610-GN5-002', 'SPINDLE COMP, GEAR SHIFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-24610-KPH-002', 'SPINDLE COMP, GEAR SHIFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-24701-GN5-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-24701-GN5-003E', 'PEDAL, GEAR CHANGE (BRIGHT 2.8 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-24701-KEV-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-24701-KEV-003E', 'PEDAL, GEAR CHANGE (BRIGHT 2.8 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-24701-KG2-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-24701-KG2-003E', 'PEDAL, GEAR CHANGE (BRIGHT 6.0 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-24701-KPH-003E', 'PEDAL, GEAR CHANGE (BRIGHT 2.8 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-25P1-GN5-000', 'PAKET CAM CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-25P1-KRS-000', 'PAKET CAM CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-28251-GN5-002', 'SPINDLE, KICK STARTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-28251-KPH-002', 'SPINDLE, KICK STARTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-28300-GN5-003', 'ARM, KICK STARTER, SILVER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-28300-KC5-003', 'ARM, KICK STARTER, SILVER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-28300-KC5-103', 'ARM, KICK STARTER, BLACK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-28300-KEV-003', 'ARM, KICK STARTER, SILVER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-28300-KEV-103', 'ARM, KICK STARTER, BLACK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-28300-KPH-003', 'ARM, KICK STARTER, SILVER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30400-KCJ-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30400-KEV-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30410-GB6-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30410-GB6-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30410-KCJ-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30410-KEH-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30410-KEH-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30410-KEV-002E', 'CDI UNIT, 12 VOLT  (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30410-KEV-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30410-KG2-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30410-KG2-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30410-KPH-003', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-30410-KPH-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER), DIGITAL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-31201-187-003', 'CARBON BRUSH SET (1 SET = 2 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-31201-KPH-003', 'CARBON BRUSH SET (1 SET = 2 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-31201-KW1-003', 'CARBON BRUSH SET (1 SET = 2 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-31600-GAH-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-31600-GAZ-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-31600-GW0-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-31600-KPH-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-33118-KTL-101', 'BRACKET, HEAD LIGHT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35010-GN5-013', 'KEY SET  (MAIN SWITCH + SEAT LOCK KEY)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35010-GN5-023', 'KEY SET  (MAIN SWITCH + SEAT LOCK KEY)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35010-KEH-003', 'KEY SET  (MAIN SWITCH + FUEL CAP )', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35010-KEV-003', 'KEY SET  (MAIN SWITCH + SEAT LOCK KEY)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35010-KG2-003', 'KEY SET  (MAIN SWITCH + FUEL CAP )', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35010-KPH-003', 'KEY SET  (MAIN SWITCH + SEAT LOCK KEY)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35100-GN5-013', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35100-GN5-023', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35100-KEH-003', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35100-KEV-003', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35100-KG2-003', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35100-KPH-003', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35340-KEV-002', 'SWITCH, FR STOP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35340-KPH-002', 'SWITCH, FR STOP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35350-KEV-002', 'SWITCH, RR STOP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35350-KPH-002', 'SWITCH, RR STOP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-35860-GBG-003', 'SWITCH ASSY, STARTER MAGNETIC 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-38110-GN5-002', 'HORN COMP, 12V', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-38110-GN5-003E', 'HORN COMP, 12V (HI DECIBEL) - ZINC', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-38110-GN5-102', 'HORN COMP, 12V BLACK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-38110-GN5-103E', 'HORN COMP, 12V (HI DECIBEL) - BLACK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-38501-KPH-002', 'RELAY COMP, STARTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-40510-KEH-007', 'CASE, CHAIN (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-40510-KEV-007', 'CASE, CHAIN (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-40510-KPH-007', 'CASE, CHAIN (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-40510-KTL-007', 'CASE, CHAIN (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41200-KCJ-003', 'SPROCKET, DRIVEN  43T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41200-KEH-003', 'SPROCKET, DRIVEN  46T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-397-013', 'SPROCKET, DRIVEN  38T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-GF6-003', 'SPROCKET, DRIVEN 41T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-GN5-003', 'SPROCKET, DRIVEN  36T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-GN5-102', 'SPROCKET, DRIVEN (BRIGHT)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-KEG-003', 'SPROCKET, DRIVEN  41T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-KEV-003', 'SPROCKET, DRIVEN  40T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-KEV-103', 'SPROCKET, DRIVEN (BRIGHT)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-KG2-003', 'SPROCKET, DRIVEN  45T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-KPH-003', 'SPROCKET, DRIVEN  35T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-KPH-103', 'SPROCKET, DRIVEN  38T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-KTL-003', 'SPROCKET, DRIVEN  36T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41201-KTL-013', 'SPROCKET, DRIVEN 36T (SOLID)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41241-222-001', 'BUSH SET, RR DAMPER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41241-307-001', 'BUSH SET, RR DAMPER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41241-GB4-001', 'DAMPER SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-41241-KFL-001', 'DAMPER SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-4230A-041-004', 'SLEEVE & NUT, RR. WHEEL AXLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-4230A-GN5-004', 'SLEEVE & NUT, RR. WHEEL AXLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42601-GN5-103', 'HUB, RR WHEEL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42601-GN5-203', 'HUB, RR WHEEL (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42610-KG2-003', 'HUB, RR WHEEL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-028-002', 'RIM, RR WHEEL 140X18', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-028-102', 'RIM, RR WHEEL 140X18 (ALLOY-RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-028-202', 'RIM, RR WHEEL 140X18 (ALLOY-YELLOW)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-028-302', 'RIM, RR WHEEL 140X18 (ALLOY-BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-028-402', 'RIM, RR WHEEL 140X18 (ALLOY-BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-030-002', 'RIM, RR WHEEL 140X17', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-030-003', 'RIM, RR WHEEL 140X17', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-030-102', 'RIM, RR WHEEL 140X17 (ALLOY-RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-030-202', 'RIM, RR WHEEL 140X17 (ALLOY-YELLOW)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-030-302', 'RIM, RR WHEEL 140X17 (ALLOY-BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-030-402', 'RIM, RR WHEEL 140X17 (ALLOY-BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-086-002', 'RIM, FR WHEEL 120X17', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-086-102', 'RIM, FR WHEEL 120X17 (ALLOY-RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-086-202', 'RIM, FR WHEEL 120X17 (ALLOY-YELLOW)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-086-302', 'RIM, FR WHEEL 120X17 (ALLOY-BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-086-402', 'RIM, FR WHEEL 120X17 (ALLOY-BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-383-002', 'RIM, RR WHEEL 160X17', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-383-102', 'RIM, RR WHEEL 160X17 (ALLOY-RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-383-202', 'RIM, RR WHEEL 160X17 (ALLOY-YELLOW)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-383-302', 'RIM, RR WHEEL 160X17 (ALLOY-BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-383-402', 'RIM, RR WHEEL 160X17 (ALLOY-BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-399-002', 'RIM, RR WHEEL 160X18', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-399-102', 'RIM, RR WHEEL 160X18 (ALLOY-RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-399-202', 'RIM, RR WHEEL 160X18 (ALLOY-YELLOW)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-399-302', 'RIM, RR WHEEL 160X18 (ALLOY-BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-42701-399-402', 'RIM, RR WHEEL 160X18 (ALLOY-BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-397-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-GF6-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-GN5-002', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-GN5-102', 'PAKET DRIVE CHAIN (BRIGHT)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-KCJ-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-KEG-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-KEH-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-KEV-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-KEV-100', 'PAKET DRIVE CHAIN (BRIGHT)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-KG2-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-KPH-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-KPH-010', 'PAKET DRIVE CHAIN (MODIFIKASI)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-KPH-020', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-KTL-010', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-428P1-KTL-020', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-43120-362-001', 'SHOE SET, BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-43125-KVB-003', 'SHOE SET, BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-44601-KG2-003', 'HUB, FR WHEEL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-44830-GN5-013', 'CABLE, SPEEDOMETER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-44830-GN5-023', 'CABLE, SPEEDOMETER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-44830-KC6-003', 'CABLE, SPEEDOMETER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-44830-KEV-003', 'CABLE, SPEEDOMETER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-44830-KEV-013', 'CABLE, SPEEDOMETER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-45105-KG2-001', 'PAD SET, FR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-45120-001-003', 'SHOE SET, BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-45450-GN5-013', 'CABLE, FR BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-45450-GN5-023', 'CABLE, FR BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-45450-KEV-003', 'CABLE, FR BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-45450-KPH-003', 'CABLE, FR BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-45530-166-003', 'CYLINDER SET, MASTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-45530-471-003', 'CYLINDER SET, MASTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-45530-KET-003', 'CYLINDER SET, MASTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50500-GF6-006', 'STAND, MAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50500-GN5-006', 'STAND, MAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50500-KC5-006', 'STAND, MAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50500-KCJ-006', 'STAND, MAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50500-KEV-006', 'STAND, MAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50500-KPH-006', 'STAND, MAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50512-087-002', 'SHAFT, STAND PIVOT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50512-KPH-002', 'SHAFT, STAND PIVOT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50526-383-002', 'SHAFT, STAND PIVOT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50530-GN5-006', 'STAND, SIDE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50530-KCJ-006', 'STAND, SIDE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50530-KEV-006', 'STAND, SIDE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50530-KG2-006', 'STAND, SIDE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50530-KPH-006', 'STAND, SIDE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50610-GF6-006', 'BAR COMP, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50610-KC5-006', 'BAR COMP, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50610-KEV-006', 'BAR COMP, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50610-KPH-006', 'BAR COMP, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50661-GN8-002', 'RUBBER, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50661-KC5-002', 'RUBBER, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-50661-KEV-002', 'RUBBER, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-507A0-GN5-006', 'PILLION KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-507A1-KCJ-006', 'PILLION KIT, R', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-507A1-KEV-002', 'PILLION KIT, R', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-507A1-KG2-002', 'PILLION KIT, R', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-507A2-KCJ-006', 'PILLION KIT, L', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-507A2-KEV-002', 'PILLION KIT, L', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-507A2-KG2-002', 'PILLION KIT, L', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-514A1-GN5-003', 'PIPE SET, FR FORK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-514A1-KC5-003', 'PIPE SET, FR FORK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29');
INSERT INTO `spm_ecom_sap_items` (`item_code`, `item_name`, `brand`, `item_group`, `het`, `is_active`, `last_synced_at`) VALUES
('IH-514A1-KEH-003', 'PIPE SET, FR FORK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-514A1-KEV-003', 'PIPE SET, FR FORK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-52A00-GF6-003', 'CUSHION SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-52A00-GN5-013', 'CUSHION SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-52A00-GN5-023', 'CUSHION SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-52A00-KC5-003', 'CUSHION SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-52A00-KEV-003', 'CUSHION SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-GN5-101', 'COVER, FR HANDLE (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KEV-101', 'COVER, FR HANDLE (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KEV-201', 'COVER, FR HANDLE (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KEV-301', 'COVER, FR HANDLE (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KEV-401', 'COVER, FR HANDLE (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KPH-101', 'COVER, HANDLE FR (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KPH-201', 'COVER, HANDLE FR (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KPH-301', 'COVER, HANDLE FR (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KPH-401', 'COVER, HANDLE FR (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KRS-101', 'COVER, FR HANDLE (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KRS-201', 'COVER, FR HANDLE (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KRS-301', 'COVER, FR HANDLE (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KRS-401', 'COVER, FR HANDLE (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53205-KTL-101', 'COVER, FR HANDLE (BLACK) - DRUM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53206-KEV-000B', 'COVER, RR HANDLE (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53206-KPH-101', 'COVER, HANDLE RR (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53206-KPH-201', 'COVER, HANDLE RR (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53206-KPH-301', 'COVER, HANDLE RR (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53206-KPH-401', 'COVER, HANDLE RR (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-53206-KRS-000B', 'COVER, RR HANDLE (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-5320A-KTL-101', 'COVER, RR HANDLE (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-532A1-028-003', 'RACE SET, STEERING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-532A1-028-013', 'RACE SET, STEERING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-532A1-GN5-003', 'RACE SET, STEERING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-532A1-GN5-013', 'RACE SET, STEERING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-532A1-KPH-003', 'RACE SET, STEERING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61100-KEV-101', 'FENDER, FR (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61100-KPH-101', 'FENDER, A FRONT (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61100-KPH-201', 'FENDER, A FRONT (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61100-KPH-301', 'FENDER, A FRONT (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61100-KPH-401', 'FENDER, A FRONT (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61100-KRS-101', 'FENDER, FR (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61100-KTL-101', 'FENDER, A FR (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61200-KEV-101', 'COVER R, FRONT  FORK (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61200-KEV-201', 'COVER R, FRONT  FORK (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61200-KEV-301', 'COVER R, FRONT  FORK (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61200-KEV-401', 'COVER R, FRONT  FORK (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61200-KTL-101', 'FENDER, B FR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61400-KEV-101', 'COVER L, FRONT  FORK (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61400-KEV-201', 'COVER L, FRONT  FORK (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61400-KEV-301', 'COVER L, FRONT  FORK (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-61400-KEV-401', 'COVER L, FRONT  FORK (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64320-KTL-101', 'COVER, MAINPIPE UPPER (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-6432T-KEV-101', 'CARRIER COMP, CENTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-6432T-KEV-201', 'CARRIER COMP, CENTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-6432T-KPH-101', 'CARRIER COMP, CENTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64330-KEV-101', 'COVER R, BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64330-KEV-201', 'COVER R, BODY (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64330-KEV-301', 'COVER R, BODY (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64330-KEV-401', 'COVER R, BODY (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64330-KPH-101', 'COVER R, BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64340-KEV-101', 'COVER L, BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64340-KEV-201', 'COVER L, BODY (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64340-KEV-301', 'COVER L, BODY (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64340-KEV-401', 'COVER L, BODY (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64340-KPH-101', 'COVER L, BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64400-KEV-101', 'COVER, R MAIN PIPE SIDE (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64400-KEV-201', 'COVER, R MAIN PIPE SIDE (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64400-KEV-301', 'COVER, R MAIN PIPE SIDE (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64400-KEV-401', 'COVER, R MAIN PIPE SIDE (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64400-KTL-101', 'COVER, R MAINPIPE SIDE (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64410-KTL-101', 'COVER, R BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64420-KTL-101', 'COVER, L BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64430-KEV-101', 'SHIELD, R LEG (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64430-KEV-201', 'SHIELD, R LEG (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64430-KEV-301', 'SHIELD, R LEG (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64430-KEV-401', 'SHIELD, R LEG (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64430-KTL-101', 'SHIELD, R LEG (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64440-KEV-101', 'SHIELD, L LEG (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64440-KEV-201', 'SHIELD, L LEG (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64440-KEV-301', 'SHIELD, L LEG (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64440-KEV-401', 'SHIELD, L LEG (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64440-KTL-101', 'SHIELD, L LEG (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64450-KEV-101', 'COVER, L MAIN PIPE SIDE (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64450-KEV-201', 'COVER, L MAIN PIPE SIDE (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64450-KEV-301', 'COVER, L MAIN PIPE SIDE (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64450-KEV-401', 'COVER, L MAIN PIPE SIDE (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64450-KTL-101', 'COVER, L MAINPIPE SIDE (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64500-KEV-101', 'COVER, FRONT TOP (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64500-KEV-201', 'COVER, FRONT TOP (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64500-KEV-301', 'COVER, FRONT TOP (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64500-KEV-401', 'COVER, FRONT TOP (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64500-KPH-101', 'COVER, FRONT TOP (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-64500-KTL-101', 'COVER FRONT TOP (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-83500-KEV-101', 'COVER R, SIDE (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-83500-KEV-201', 'COVER R, SIDE (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-83500-KEV-301', 'COVER R, SIDE (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-83500-KEV-401', 'COVER R, SIDE (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-83510-KEV-101', 'COVER, TAIL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-83510-KEV-201', 'COVER, TAIL (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-83510-KEV-301', 'COVER, TAIL (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-83510-KEV-401', 'COVER, TAIL (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-83510-KPH-101', 'COVER, TAIL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-83510-KTL-101', 'COVER TAIL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-87121-GBG-101', 'COVER R, BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-87122-GBG-101', 'COVER L, BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-87123-GBG-101', 'COVER, TAIL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL1-GB6-000', 'COIL, PRIMARY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL1-GN5-000', 'COIL, PRIMARY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL2-GB6-000', 'COIL, LIGHTING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL2-GN5-000', 'COIL, LIGHTING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL3-GN5-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL3-GN5-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL3-KEH-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL3-KEH-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL3-KEV-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL3-KEV-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL3-KG2-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL3-KPH-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL3-KPH-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL3-KTL-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL3-KVB-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL4-086-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL4-107-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL4-397-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL4-439-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL4-GB6-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL4-GN5-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL4-KC5-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL4-KEH-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-COIL4-KEV-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-439-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-439-205', 'GASKET KIT (TOP) + 2VA', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-GB0-005', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-GB6-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-GF6-106', 'GASKET KIT (TOP), NON ASBESTOS  STAINLESS STEEL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-GF6-206', 'GASKET KIT (TOP), NON ASBESTOS  STEEL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-GN8-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-KC6-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-KC6-205', 'GASKET KIT (TOP) + 2VA', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-KEG-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-KEH-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-KEH-205', 'GASKET KIT (TOP) + 2VA', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-KFL-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-KG2-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-KG2-205', 'GASKET KIT (TOP) + 2VA', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS1-KPH-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-092-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-439-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-440-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-GB0-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-GB6-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-GB6-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-GF6-106', 'GASKET KIT (FULL), NON ASBESTOS  STAINLESS STEEL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-GF6-206', 'GASKET KIT (FULL), NON ASBESTOS  STEEL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-GN8-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-GN8-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-KC6-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-KC6-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-KEG-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-KEG-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-KEH-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-KEH-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-KFL-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-KG2-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS2-KPH-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS3-GF6-106', 'GASKET, CYLINDER HEAD STAINLESS STEEL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS3-GF6-206', 'GASKET, CYLINDER HEAD STEEL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS4-GF6-006', 'GASKET, CYLINDER BLOCK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS5-GF6-006', 'GASKET, RIGHT CRANKCASE COVER, NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IH-GS6-GF6-006', 'GASKET, EXHAUST MUFFLER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-12016-KAZ-002', 'ARM, VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13000-KAZ-002', 'PIN PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13001-KAZ-002', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13002-KAZ-002', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13003-KAZ-002', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13003-KAZ-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13004-KAZ-002', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13005-KAZ-002', 'RING SET (0.10)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13101-GTO-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13101-KAZ-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13102-GTO-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13102-KAZ-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13103-GTO-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13103-KAZ-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13104-GTO-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13104-KAZ-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13105-GTO-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13105-KAZ-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-13156-KAZ-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-21119-KAZ-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-COIL3-BLI-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-COIL3-BLI-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-COIL3-KAZ-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-COIL3-KAZ-010', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-COIL3-KAZ-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-COIL3-KAZ-A10', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-GS1-KZ0-005', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IK-GS2-KZ0-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IML 350', 'Cairan anti Bocor 350 ml', 'IML', 'IML', NULL, 1, '2026-12-10 09:57:29'),
('IML 500', 'Cairan Anti Bocor 500 ml', 'IML', 'IML', NULL, 1, '2026-12-10 09:57:29'),
('IRC BL-ZN62 TL01', 'ZENEOS TL 120/70-17 M/C 58 58S ZN 62', 'ZENEOS', 'ZENEOS BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BD120/80-14', 'IRC TUBE 120/80-14', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BD250/2.75-17', 'IRC TUBE 2.50/2.75 (70/90 80/90)-17', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BD3.00/3.25-17', 'IRC TUBE 3.00/3.25 (90/90 80/100 100/70)-17', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BD60/80-17', 'IRC TUBE 50/90 (60/80)-17', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BD80/90-14', 'IRC TUBE 80/90-14', 'IRC', 'IRC BAN DALAM', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BL ENVIRO01', 'IRC TT 70/90-14 ENVIRO NR91', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BL FASTI01', 'IRC TL 80/80-14 FASTI PRO', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BL FASTI02', 'IRC TL 90/80-17 FASTI PRO', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BL FASTI03', 'IRC TL 90/80-17 FASTI 2', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BL FASTI04', 'IRC TL 90/80-14 FASTI PRO TL', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BL ZIGGY TL', 'IRC TL 80/90-14 ZIGGY NR 90', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BL ZIGGY TL02', 'IRC TL 90/90-14 ZIGGY NR 90', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('IRC-BL ZIGGY01', 'IRC TT 80/90-14 ZIGGY NR 90', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('IRC-GM5Z-3B BS', 'ACCU 12V', 'IRC', 'IRC BATT', NULL, 1, '2026-12-10 09:57:29'),
('IRC-GM5Z-3B KIT', 'BATTERY 12V/5AH', 'IRC', 'IRC BATT', NULL, 1, '2026-12-10 09:57:29'),
('IRC-GM5Z-3S-BS', 'ACCU 12V', 'IRC', 'IRC BATT', NULL, 1, '2026-12-10 09:57:29'),
('IRC-GTZ-5S-BS', 'ACCU 12V', 'IRC', 'IRC BATT', NULL, 1, '2026-12-10 09:57:29'),
('IRC0001', '70/90-14 ENVIRO NR91 TL', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:29'),
('IS-09261-RC0-003', 'PIN, DOWEL (3 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-11115-SHO-003', 'GUIDE, VALVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-11175-SMA-001', 'CAP, INSPECTION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-11175-THU-001', 'CAP, INSPECTION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-11210-SAT-004', 'CYLINDER COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12111-CRT-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12111-RC0-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12111-SHO-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12111-SMA-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12112-CRT-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12112-RC0-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12112-SHO-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12112-SMA-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12113-CRT-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12113-RC0-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12113-SHO-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12113-SMA-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12114-CRT-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12114-RC0-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12114-SHO-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12114-SMA-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12115-CRT-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12115-RC0-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12115-SHO-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12115-SMA-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12141-CRT-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12141-RC0-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12141-SHO-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12141-SMA-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12142-CRT-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12142-RC0-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12142-SHO-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12142-SMA-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12143-CRT-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12143-RC0-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12143-SHO-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12143-SMA-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12144-CRT-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12144-RC0-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12144-SHO-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12144-SMA-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12145-CRT-003', 'RING SET (0.10)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12145-RC0-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12145-SHO-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12145-SMA-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12151-CRT-000', 'PIN PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12151-SMA-000', 'PIN PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12161-A10-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12161-RC0-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12161-RGR-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12161-SAT-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12161-SHO-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12161-SMA-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-121P1-SHO-002', 'PAKET PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-121P1-SMA-002', 'PAKET PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-121P2-SHO-002', 'PAKET PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-121P2-SMA-002', 'PAKET PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-121P3-SHO-002', 'PAKET PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-121P3-SMA-002', 'PAKET PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-121P4-SHO-002', 'PAKET PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-121P4-SMA-002', 'PAKET PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-121P5-SHO-002', 'PAKET PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-121P5-SMA-002', 'PAKET PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12710-SHO-004', 'CAM SHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12710-SMA-004', 'CAM SHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12840-SHO-002', 'ARM, VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12840-SMA-002', 'ARM, VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12911-SHO-004', 'VALVE INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-12911-SMA-004', 'VALVE INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-129A1-SHO-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-129A1-SMA-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-13200-SHO-003', 'CARBURETOR ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-13200-SMA-003', 'CARBURETOR ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-132A1-SHO-003', 'CARBURETOR REPAIR KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-132A1-SMA-003', 'CARBURETOR REPAIR KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-14305-SHO-011', 'MUFFLER, EXHAUST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-14305-SMA-001', 'MUFFLER, EXHAUST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21102-RC0-003', 'HOUSING, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21102-SHO-004', 'HOUSING, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21102-SMA-004', 'HOUSING, CLUTCH 1ST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21200-SHO-004', 'PRIMARY DRIVEN GEAR COMP.', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21200-SMA-004', 'PRIMARY DRIVEN GEAR COMP.', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21441-RC0-002', 'DISK, CLUTCH  (1 SET = 5 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21441-RC1-002', 'DISK, CLUTCH  (1 SET = 6 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21441-SAT-002', 'DISK, CLUTCH  (1 SET = 5 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21441-SAT-012', 'DISK, CLUTCH  (1 SET = 5 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21441-SHO-002', 'DISK, CLUTCH  (1 SET = 5 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21441-SMA-003', 'DISK, CLUTCH  (1 SET = 4 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21501-RC0-003', 'WEIGHT, PRIMARY CLUTCH  (SET)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21501-RC0-103', 'CLUTCH ASSY, SHOE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21501-SHO-003', 'WEIGHT, PRIMARY CLUTCH  (SET)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21501-SHO-103', 'CLUTCH ASSY, SHOE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21501-SHO-113', 'CLUTCH ASSY, SHOE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21501-SMA-003', 'WEIGHT, PRIMARY CLUTCH  (SET)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21501-SMA-103', 'CLUTCH ASSY, SHOE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21631-RC0-003', 'INNER RACE, ONE WAY CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-21631-SHO-003', 'INNER RACE, ONE WAY CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-24130-SHO-004', 'SHAFT, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-24130-SMA-004', 'SHAFT, DRIVE (NT:30)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-25510-SHO-004', 'SHAFT, GEAR SHIFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-25510-SMA-004', 'SHAFT, GEAR SHIFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-25610-A10-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-25610-A10-003E', 'PEDAL, GEAR CHANGE (BRIGHT, 6.0 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-25610-RC0-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-25610-RC0-003E', 'PEDAL, GEAR CHANGE (BRIGHT, 6.0 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-25610-SHO-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-25610-SHO-003E', 'PEDAL, GEAR CHANGE (BRIGHT, 6.0 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-25610-TOR-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-25610-TOR-003E', 'PEDAL, GEAR CHANGE (BRIGHT, 6.0 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-26211-SMA-003', 'SHAFT, KICK STARTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-26300-SMA-003', 'ARM, KICK STARTER, BLACK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-27511-SMA-004', 'SPROCKET, DRIVE 14T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-27511-THU-004', 'SPROCKET, DRIVE 14T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-27511-TOR-004', 'SPROCKET, DRIVE 14T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-31131-SAT-003', 'CARBON BRUSH SET (1SET = 2 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-31131-SHO-003', 'CARBON BRUSH SET (1SET = 2 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-31131-SHO-013', 'CARBON BRUSH SET (1SET = 2 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32800-SHO-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32800-SMA-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32800-TOR-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32900-RC0-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32900-RC0-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32900-SAT-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32900-SAT-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER), DIGITAL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32900-SHO-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32900-SHO-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32900-SHO-013E', 'CDI UNIT, 12 VOLT  (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32900-SMA-003', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-32900-SMA-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER), DIGITAL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-34910-RC0-003', 'CABLE, SPEEDOMETER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-34910-SHO-003', 'CABLE, SPEEDOMETER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-34910-SMA-003', 'CABLE, SPEEDOMETER (TYPE : TROMOL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-34910-SMA-013', 'CABLE, SPEEDOMETER (TYPE : DISK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-37100-SAT-003', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-37100-SHO-003', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-37100-SMA-003', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-37100-TOR-003', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-371A0-SHO-003', 'KEY SET  (MAIN SWITCH + SEAT LOCK KEY)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-371A0-TOR-003', 'KEY SET  (MAIN SWITCH + SEAT LOCK KEY)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-42211-SHO-022', 'SHAFT, STAND PIVOT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-42211-SMA-002', 'SHAFT, STAND PIVOT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-428P1-SHO-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-428P1-SHO-100', 'PAKET DRIVE CHAIN (BRIGHT)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-428P1-SMA-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-428P1-THU-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-428P1-TOR-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-43510-SHO-006', 'BAR COMP, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-43510-SMA-006', 'BAR COMP, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-43510-TOR-006', 'BAR COMP, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-43551-SMA-006', 'RUBBER, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-43660-RC0-002', 'PILLION KIT, R', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-43660-SAT-002', 'PILLION KIT, R', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-43660-SMA-006', 'PILLION KIT, R', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-43670-RC0-002', 'PILLION KIT, L', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-43670-SAT-002', 'PILLION KIT, L', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-43670-SMA-006', 'PILLION KIT, L', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-51110-SHO-003', 'PIPE SET, FR FORK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-51110-SMA-003', 'PIPE SET, FR FORK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-51600-TOR-003', 'RACE SET, STEERING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-54410-CUB-001', 'SHOE SET, BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-58110-RC0-003', 'CABLE, FR BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-58110-SMA-003', 'CABLE, FR BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-58200-SAT-003', 'CABLE COMP, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-58300-RC0-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-58300-SAT-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-58300-SHO-013', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-58300-SHO-023', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-58300-SMA-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-59300-THU-003', 'PAD SET, FR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-59600-SHO-003', 'CYLINDER SET, MASTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-61310-SMA-007', 'CASE, CHAIN (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-62100-SHO-003', 'CUSHION SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-62100-SHO-013', 'CUSHION SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-62100-SMA-003', 'CUSHION SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-64110-SMA-103', 'HUB, RR WHEEL (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-64110-SMA-203', 'HUB, RR WHEEL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-64110-TOR-103', 'HUB, RR WHEEL (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-64110-TOR-203', 'HUB, RR WHEEL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-6432T-SHO-001', 'CARRIER COMP, CENTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-6432T-SMA-001', 'CARRIER COMP, CENTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-64511-SHO-003', 'SPROCKET, DRIVEN 35T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-64511-SHO-103', 'SPROCKET, DRIVEN (BRIGHT)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-64511-THU-003', 'SPROCKET, DRIVEN 45T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-64511-TOR-003', 'SPROCKET, DRIVEN 40T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-64651-RC0-001', 'DAMPER, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL1-RC0-000', 'COIL, PRIMARY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL2-RC0-000', 'COIL, LIGHTING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL3-SAT-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL3-SAT-A00', 'STATOR COMP+ PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL3-SHO-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL3-SHO-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL3-SHO-A10', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL3-SMA-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL3-SMA-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL3-THU-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL4-RC8-003', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-COIL4-SHO-003', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-A10-005', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-RC0-005', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-RC0-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-RC1-005', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-RC1-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-RC8-005', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-RC8-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-SAT-005', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-SAT-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-SHO-015', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-SHO-016', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-SHO-025', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-SHO-026', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-SMA-005', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS1-SMA-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-A10-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-RC0-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-RC0-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-RC1-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-RC1-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-RC8-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-RC8-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-SAT-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-SHO-015', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-SHO-016', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-SHO-026', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS2-SMA-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS3-RC0-006', 'GASKET, CYLINDER HEAD', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS3-SAT-006', 'GASKET, CYLINDER HEAD', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS4-RC0-006', 'GASKET, CYLINDER BLOCK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS4-SAT-006', 'GASKET, CYLINDER BLOCK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS5-RC0-006', 'GASKET, RIGHT CRANKCASE COVER, NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS5-SAT-006', 'GASKET, RIGHT CRANKCASE COVER, NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IS-GS6-SAT-006', 'GASKET, EXHAUST MUFFLER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11133-MIO-003', 'GUIDE, IN VALVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11134-CRY-003', 'GUIDE, VALVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11134-JUP-023', 'GUIDE, VALVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11134-MIO-003', 'GUIDE, EX VALVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11611-CRY-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11611-FO1-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11611-JUP-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11611-JUP-013', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11611-MIO-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11611-RXK-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11611-RXS-003', 'RING SET (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11612-CRY-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11612-FO1-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11612-JUP-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11612-JUP-013', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11612-MIO-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11612-RXK-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11612-RXS-003', 'RING SET (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11613-CRY-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11613-FO1-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11613-JUP-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11613-JUP-013', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11613-MIO-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11613-RXK-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11613-RXS-003', 'RING SET (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11614-CRY-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11614-FO1-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11614-JUP-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11614-JUP-013', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11614-MIO-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11614-RXK-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11614-RXS-003', 'RING SET (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11615-CRY-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11615-FO1-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11615-JUP-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11615-JUP-013', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11615-MIO-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11615-RXK-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11615-RXS-003', 'RING SET (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11633-CRY-002', 'PIN, PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11633-FO1-002', 'PIN, PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11633-JUP-002', 'PIN, PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11633-JUP-012', 'PIN, PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11633-MIO-002', 'PIN, PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11633-RXK-002', 'PIN, PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11633-RXS-002', 'PIN, PISTON', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11650-ALF-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11650-CRY-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11650-JUP-012', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11650-JUP-022', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11650-L2S-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11650-MIO-012', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11650-RXK-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11650-RXS-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11650-RXZ-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-11650-V80-002', 'CONN ROD KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-12111-CRY-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-12111-JUP-024', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-12111-JUP-034', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-12111-MIO-004', 'VALVE, INLET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-12151-CRY-002', 'ARM, VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-12151-MIO-002', 'ARM, VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-12171-CRY-004', 'CAM SHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-12171-JUP-004', 'CAM SHAFT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-121A1-CRY-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29');
INSERT INTO `spm_ecom_sap_items` (`item_code`, `item_name`, `brand`, `item_group`, `het`, `is_active`, `last_synced_at`) VALUES
('IY-121A1-JUP-024', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-121A1-JUP-034', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-121A1-MIO-004', 'VALVE SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-14107-FO1-003', 'CARBURETOR REPAIR KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-14107-RXK-003', 'CARBURETOR REPAIR KIT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-14140-FO1-003', 'CARBURETOR ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-14140-RXK-003', 'CARBURETOR ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-15660-JUP-003', 'KICK AXLE ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-16321-ALF-002', 'DISK, CLUTCH  (1 SET = 5 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-16321-RXK-002', 'DISK, CLUTCH  (1 SET = 6 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-16321-RXS-002', 'DISK, CLUTCH  (1 SET = 5 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-16512-FO1-003', 'BOSS, CLUTCH HOUSING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-16620-FO1-003', 'WEIGHT, PRIMARY CLUTCH  (SET)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-16620-FO1-103', 'CLUTCH ASSY, SHOE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-16620-JUP-123', 'CLUTCH ASSY, SHOE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-16620-JUP-133', 'CLUTCH ASSY, SHOE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-16620-MIO-103', 'CLUTCH ASSY, SHOE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-18101-CRY-004', 'SHIFT SHAFT ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-234A1-FO1-003', 'RACE SET, STEERING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-2538A-ALF-004', 'SLEEVE & NUT, RR. WHEEL AXLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-2538A-RXK-004', 'SLEEVE & NUT, RR. WHEEL AXLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-428P1-ALF-000', 'PAKET DRIVE CHAIN (MODIFIKASI)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-428P1-ALF-001', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-428P1-JUP-010', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-428P1-JUP-020', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-428P1-JUP-030', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-428P1-RXK-000', 'PAKET DRIVE CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-428P1-RXK-100', 'PAKET DRIVE CHAIN (BRIGHT)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-6432T-JUP-001', 'CARRIER COMP, CENTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-6432T-VEG-001', 'CARRIER COMP, CENTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-81801-CRY-003', 'CARBON BRUSH SET (1SET = 2 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-81801-FO1-003', 'CARBON BRUSH SET (1SET = 2 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-81801-MIO-003', 'CARBON BRUSH SET (1SET = 2 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-ALF-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-FZR-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-FZR-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-JUP-023E', 'CDI UNIT, 12 VOLT  (EXTRA POWER), DIGITAL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-JUP-033E', 'CDI UNIT, 12 VOLT  (EXTRA POWER), DIGITAL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-MIO-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER), DIGITAL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-RXK-012', 'CDI UNIT,  6 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-RXK-013E', 'CDI UNIT,  6 VOLT   (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-RXK-022', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-RXK-023E', 'CDI UNIT, 12 VOLT  (EXTRA POWER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-VEG-002', 'CDI UNIT, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-85540-VEG-003E', 'CDI UNIT, 12 VOLT  (EXTRA POWER), DIGITAL', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-93606-FO1-003', 'PIN, DOWEL (6 PCS)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-93822-ALF-004', 'SPROCKET, DRIVE 14T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-93822-JUP-004', 'SPROCKET, DRIVE 15T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-93822-JUP-034', 'SPROCKET, DRIVE 15T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-93822-RXK-004', 'SPROCKET, DRIVE 15T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL1-RXS-000', 'COIL, PRIMARY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL2-RXK-000', 'COIL, LIGHTING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL2-RXS-000', 'COIL, LIGHTING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL3-CRY-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL3-CRY-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL3-FO1-000', 'STATOR COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL3-FO1-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL3-JUP-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL3-JUP-A10', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL3-MIO-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL3-SCO-A00', 'STATOR COMP + PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL4-CRY-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL4-JUP-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL4-L2S-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL4-V80-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL4-YB1-002', 'COIL, IGNITION', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL5-CRY-000', 'COIL, PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-COIL5-FO1-000', 'COIL, PULSER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1186-JUP-001', 'COVER, CYLINDER HEAD SIDE 2', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1311-FO1-004', 'CYLINDER COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1311-JUP-014', 'CYLINDER COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1311-RXK-004', 'CYLINDER COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1631-CRY-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1631-FO1-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1631-JUP-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1631-JUP-012', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1631-MIO-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1631-RXK-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1631-RXS-002', 'PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1632-CRY-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1632-FO1-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1632-JUP-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1632-JUP-012', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1632-MIO-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1632-RXK-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1632-RXS-002', 'PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1633-CRY-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1633-FO1-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1633-JUP-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1633-JUP-012', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1633-MIO-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1633-RXK-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1633-RXS-002', 'PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1634-CRY-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1634-FO1-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1634-JUP-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1634-JUP-012', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1634-MIO-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1634-RXK-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1634-RXS-002', 'PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1635-CRY-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:29'),
('IY-E1635-FO1-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E1635-JUP-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E1635-JUP-012', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E1635-MIO-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E1635-RXK-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E1635-RXS-002', 'PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P1-CRY-000', 'PAKET PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P1-FO1-000', 'PAKET PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P1-JUP-000', 'PAKET PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P1-MIO-000', 'PAKET PISTON (STD)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P2-CRY-000', 'PAKET PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P2-FO1-000', 'PAKET PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P2-JUP-000', 'PAKET PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P2-MIO-000', 'PAKET PISTON (0.25)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P3-CRY-000', 'PAKET PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P3-FO1-000', 'PAKET PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P3-JUP-000', 'PAKET PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P3-MIO-000', 'PAKET PISTON (0.50)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P4-CRY-000', 'PAKET PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P4-FO1-000', 'PAKET PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P4-JUP-000', 'PAKET PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P4-MIO-000', 'PAKET PISTON (0.75)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P5-CRY-000', 'PAKET PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P5-FO1-000', 'PAKET PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P5-JUP-000', 'PAKET PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P5-MIO-000', 'PAKET PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E16P5-RXK-000', 'PAKET PISTON (1.00)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E2151-JUP-022', 'ARM COMP, IN VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E2161-JUP-022', 'ARM COMP, EX VALVE ROCKER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E2176-JUP-003', 'SPROCKET, CAM CHAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E4711-JUP-011', 'MUFFLER, EXHAUST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E4711-VEG-001', 'MUFFLER, EXHAUST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E4711-VEG-011', 'MUFFLER, EXHAUST', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E5620-CRY-003', 'ARM, KICK STARTER, SILVER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E5620-FO1-003', 'ARM, KICK STARTER, SILVER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E5620-RXK-003', 'ARM, KICK STARTER, SILVER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E6150-FO1-004', 'PRIMARY DRIVEN GEAR COMP.', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E6150-JUP-004', 'PRIMARY DRIVEN GEAR COMP.', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E6150-JUP-014', 'PRIMARY DRIVEN GEAR COMP.', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E6150-JUP-024', 'PRIMARY DRIVEN GEAR COMP.', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E6611-F1Z-004', 'CLUTCH HOUSING COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E6611-JUP-004', 'CLUTCH HOUSING COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E6611-JUP-014', 'CLUTCH HOUSING COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E6611-JUP-024', 'CLUTCH HOUSING COMP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E7402-CRY-004', 'DRIVE AXLE ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E7641-MIO-003', 'BELT, DRIVE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E8101-JUP-004', 'SHIFT SHAFT ASSY', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E8111-ALF-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E8111-ALF-003E', 'PEDAL, GEAR CHANGE (BRIGHT, 6.0 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E8111-CRY-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E8111-CRY-003E', 'PEDAL, GEAR CHANGE (BRIGHT, 6.0 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E8111-FO1-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E8111-FO1-003E', 'PEDAL, GEAR CHANGE (BRIGHT, 6.0 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E8111-RXK-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E8111-RXK-003E', 'PEDAL, GEAR CHANGE (BRIGHT, 6.0 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E8111-RXS-003', 'PEDAL, GEAR CHANGE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-E8111-RXS-003E', 'PEDAL, GEAR CHANGE (BRIGHT, 6.0 MM)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-F1Z-101', 'COVER, TAIL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-F1Z-201', 'COVER, TAIL (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-F1Z-401', 'COVER, TAIL (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-F1Z-501', 'COVER, TAIL (WHITE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-F1Z-601', 'COVER, TAIL (ORANGE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-JUP-101', 'COVER, TAIL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-JUP-201', 'COVER, TAIL (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-JUP-301', 'COVER, TAIL (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-JUP-401', 'COVER, TAIL (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-JUP-601', 'COVER, TAIL (ORANGE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-VEG-101', 'COVER, TAIL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-VEG-201', 'COVER, TAIL (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-VEG-401', 'COVER, TAIL (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-VEG-501', 'COVER, TAIL (WHITE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F171E-VEG-601', 'COVER, TAIL (ORANGE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1731-F1Z-101', 'COVER L, BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1731-F1Z-201', 'COVER L, BODY (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1731-F1Z-401', 'COVER L, BODY (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1731-F1Z-501', 'COVER L, BODY (WHITE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1731-F1Z-601', 'COVER L, BODY (ORANGE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1731-JUP-101', 'COVER L, BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1731-JUP-201', 'COVER L, BODY (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1731-JUP-301', 'COVER L, BODY (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1731-JUP-401', 'COVER L, BODY (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1731-JUP-601', 'COVER L, BODY (ORANGE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1741-F1Z-101', 'COVER R, BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1741-F1Z-201', 'COVER R, BODY (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1741-F1Z-401', 'COVER R, BODY (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1741-F1Z-501', 'COVER R, BODY (WHITE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1741-F1Z-601', 'COVER R, BODY (ORANGE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1741-JUP-101', 'COVER R, BODY (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1741-JUP-201', 'COVER R, BODY (RED)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1741-JUP-301', 'COVER R, BODY (BLUE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1741-JUP-401', 'COVER R, BODY (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F1741-JUP-601', 'COVER R, BODY (ORANGE)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F2210-FO1-003', 'CUSHION SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F2210-RXK-003', 'CUSHION SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F2311-FO1-007', 'CASE, CHAIN (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F2311-JUP-017', 'CASE, CHAIN (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F2311-JUP-027', 'CASE, CHAIN (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F3110-FO1-003', 'PIPE SET, FR FORK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F3110-RXK-003', 'PIPE SET, FR FORK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F530K-MIO-003', 'SHOE SET, BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5311-JUP-103', 'HUB, RR WHEEL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5311-JUP-203', 'HUB, RR WHEEL (SILVER)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5311-RXK-203', 'HUB, RR WHEEL (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5330-CUB-001', 'SHOE SET, BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5330-RXK-001', 'SHOE SET, BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5364-RXK-001', 'DAMPER SET, RR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5439-FO1-003', 'SPROCKET, DRIVEN 39T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5439-JUP-013', 'SPROCKET, DRIVEN 38T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5439-JUP-023', 'SPROCKET, DRIVEN 36T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5439-RXK-003', 'SPROCKET, DRIVEN 37T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5439-RXK-103', 'SPROCKET, DRIVEN (BRIGHT)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F5439-VEG-003', 'SPROCKET,DRIVEN 35T', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6143-JUP-101', 'COVER, HANDLE BAR UPPER 1 (BLACK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6145-JUP-000B', 'COVER, HANDLE BAR UPPER 2', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6311-ALF-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6311-FO1-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6311-JUP-003', 'CABLE COMP, THROTTLE 1', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6311-JUP-013', 'CABLE COMP, THROTTLE 1', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6311-JUP-023', 'CABLE COMP, THROTTLE 1', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6311-RXK-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6311-RXS-003', 'CABLE COMP, THROTTLE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6311-VEG-003', 'CABLE COMP, THROTTLE 1', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6335-F1Z-003', 'CABLE COMP, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6335-RXK-003', 'CABLE COMP, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6335-RXS-003', 'CABLE COMP, CLUTCH', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F6341-FO1-003', 'CABLE, FR BRAKE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7111-FO1-006', 'STAND, MAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7111-JUP-006', 'STAND, MAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7111-RXK-006', 'STAND, MAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7111-VEG-006', 'STAND, MAIN', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7112-JUP-012', 'SHAFT, STAND PIVOT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7112-JUP-022', 'SHAFT, STAND PIVOT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7311-FO1-006', 'STAND, SIDE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7311-RXK-006', 'STAND, SIDE', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7411-FO1-006', 'BAR COMP, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7411-JUP-016', 'BAR COMP, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7411-RXK-016', 'BAR COMP, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7411-VEG-006', 'BAR COMP, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7413-JUP-006', 'RUBBER, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7413-RXK-002', 'RUBBER, STEP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7430-JUP-006', 'PILLION KIT, R', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7430-RXK-002', 'PILLION KIT, R', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7440-JUP-006', 'PILLION KIT, L', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-F7440-RXK-002', 'PILLION KIT, L', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS1-CRY-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS1-FO1-006', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS1-JUP-016', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS1-JUP-026', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS1-JUP-036', 'GASKET KIT (TOP), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS1-RX0-005', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS1-RXK-106', 'GASKET KIT (TOP), NON ASBESTOS COPPER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS1-RXK-206', 'GASKET KIT (TOP), NON ASBESTOS ALUMINUM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS1-RXS-005', 'GASKET KIT (TOP)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS1-RXS-106', 'GASKET KIT (TOP), NON ASBESTOS COPPER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS1-RXS-206', 'GASKET KIT (TOP), NON ASBESTOS ALUMINUM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-CRY-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-CRY-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-FO1-006', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-JUP-016', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-JUP-026', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-JUP-036', 'GASKET KIT (FULL), NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-RX0-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-RXK-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-RXK-106', 'GASKET KIT (FULL), NON ASBESTOS COPPER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-RXK-206', 'GASKET KIT (FULL), NON ASBESTOS ALUMINUM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-RXS-005', 'GASKET KIT (FULL)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-RXS-106', 'GASKET KIT (FULL), NON ASBESTOS COPPER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS2-RXS-206', 'GASKET KIT (FULL), NON ASBESTOS ALUMINUM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS3-CRY-106', 'GASKET, CYLINDER HEAD COPPER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS3-CRY-206', 'GASKET, CYLINDER HEAD ALUMINUM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS3-FO1-006', 'GASKET, CYLINDER HEAD', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS3-RXK-106', 'GASKET, CYLINDER HEAD COPPER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS3-RXK-206', 'GASKET, CYLINDER HEAD ALUMINUM', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS4-CRY-006', 'GASKET, CYLINDER BLOCK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS4-FO1-006', 'GASKET, CYLINDER BLOCK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS4-RXK-006', 'GASKET, CYLINDER BLOCK', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS5-CRY-006', 'GASKET, RIGHT CRANKCASE COVER, NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS5-FO1-006', 'GASKET, RIGHT CRANKCASE COVER, NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS5-RXK-006', 'GASKET, RIGHT CRANKCASE COVER, NON ASBESTOS', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS6-CRY-006', 'GASKET, EXHAUST MUFFLER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS6-FO1-006', 'GASKET, EXHAUST MUFFLER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-GS6-RXK-006', 'GASKET, EXHAUST MUFFLER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H1960-ALF-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H1960-FO1-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H1960-JUP-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H1960-MIO-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H1960-RXK-002', 'RECTIFIER, REGULATOR, 12 VOLT', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H2501-FO1-003', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H2501-RXK-003', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H2501-RXS-003', 'SWITCH ASSY, COMB', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H2530-VEG-002', 'SWITCH, RR STOP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H25A1-FO1-103', 'KEY SET  (MAIN SWITCH + SEAT LOCK KEY)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H3550-FO1-003', 'CABLE, SPEEDOMETER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H3550-JUP-003', 'CABLE, SPEEDOMETER (TYPE : DISK)', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H3550-JUP-013', 'CABLE, SPEEDOMETER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H3550-JUP-023', 'CABLE, SPEEDOMETER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H3550-RXS-003', 'CABLE, SPEEDOMETER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-H3980-VEG-002', 'SWITCH, FR STOP', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-W0041-F1Z-003', 'CYLINDER SET, MASTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-W0041-RXK-003', 'CYLINDER SET, MASTER', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-W0045-F1Z-001', 'PAD SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-W0045-FZR-003', 'PAD SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-W0045-JUP-003', 'PAD SET, FR', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-W0045-MIO-003', 'PAD SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-W0045-RXK-001', 'PAD SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-W0045-RXK-003', 'PAD SET', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-WF23A-FO1-003', 'RACE SET, STEERING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('IY-WF23A-FO1-013', 'RACE SET, STEERING', 'ICHIDAI', 'ICHIDAI', NULL, 1, '2026-12-10 09:57:30'),
('JASA001', 'JASA PASANG BAN', 'FDR', 'JASA', NULL, 1, '2026-12-10 09:57:30'),
('JASA002', 'TES JASA 2', 'JASA', 'JASA', NULL, 1, '2026-12-10 09:57:30'),
('JFG-AF-C15R-0-21', 'AIR FILTER K15', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('JFG-AF-SUHI-0-21', 'AIR FILTER KYZ', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('JFG-AF-VERZ-0-21', 'AIR FILTER K18', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('L1A02015', 'GULF PRIDE SCOOTER PLUS 10W-40 API SN JASO MB (1 LTR)', 'GULF 2W', 'GULF 2W', NULL, 1, '2026-12-10 09:57:30'),
('L1A02016', 'GULF SYNTRACT 4T PLUS 10W-40 API SN JASO MA2 (1 LTR)', 'GULF 2W', 'GULF 2W', NULL, 1, '2026-12-10 09:57:30'),
('L1A02017', 'GULF PRIDE SCOOTER PLUS 10W-30 API SN JASO MB (1 LTR)', 'GULF 2W', 'GULF 2W', NULL, 1, '2026-12-10 09:57:30'),
('LED FOG103', 'LED FOG103 BL 12V', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:30'),
('LEDDRL102', 'LEDDRL102 CL15 12V 4x1 SET UNP OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:30'),
('LEDDRL301 BK', '12V 5X1 UNP', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:30'),
('LEDFOG101', 'LEDFOG101 BK 12V/24V 4X1 UNP OSRAM', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:30'),
('LEDFOG201', 'LEDFOG201 BK 12V 2X1 UNP', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:30'),
('LEDIL303', 'INSPECTION LAMP', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:30'),
('LG23ML-JP', 'LEM GASKET 23 ML(JET POWER)', 'JET POWER', 'JET POWER', NULL, 1, '2026-12-10 09:57:30'),
('M01738', 'MCTR 2,25-17 DUROMAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M01739', 'MCTR 2,25-17 CITYPRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M01747', 'MCTR 2.25-17 DUROFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M02738', 'MCTR 2,50-17 DUROMAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M02739', 'MCTR 2,50-17 CITYPRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M02744', 'MCTR 2,50-17 CITYRUNNER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M02747', 'MCTR 2.50-17 DUROFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M02754', 'MCTR 2.50-17 COSSAPRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M02757', 'MCTR 2.50-17 DURO-126', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M02838', 'MCTR 2,50-18 DUROMAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M02839', 'MCTR 2,50-18 CITYPRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M02842', 'MCTR 2,50-18 DRAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M02847', 'MCTR 2.50-18 DUROFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M02854', 'MCTR 2.50-18 COSSAPRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M03738', 'MCTR 2,75-17 DUROMAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M03739', 'MCTR 2,75-17 CITYPRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M03744', 'MCTR 2,75-17 CITYRUNNER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M03747', 'MCTR 2.75-17 DUROFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M03754', 'MCTR 2.75-17 COSSAPRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M03758', 'MCTR 2.75-17 DURO-126', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M03838', 'MCTR 2,75-18 DUROMAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M03839', 'MCTR 2,75-18 CITYPRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M03845', 'MCTR 2,75-18 CITYPOWER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M03847', 'MCTR 2.75-18 DUROFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M04738', 'MCTR 3,00-17 DUROMAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M04739', 'MCTR 3,00-17 CITYPRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M04747', 'MCTR 3.00-17 DUROFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M04754', 'MCTR 3.00-17 COSSAPRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M04838', 'MCTR 3,00-18 DUROMAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M04839', 'MCTR 3,00-18 CITYPRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M04845', 'MCTR 3,00-18 CITYPOWER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M04847', 'MCTR 3.00-18 DUROFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M33459', 'MCTR 80/80-14 GENZI', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M33759', 'MCTR 80/80-17 GENZI', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M33767', 'MCTR 70/80-17 DRAVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M34459', 'MCTR 90/80-14 GENZI', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M34466', 'MCTR 70/90-14 SPARTAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M34759', 'MCTR 90/80-17 GENZI', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M34767', 'MCTR 80/80-17 DRAVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M35459', 'MCTR 100/80-14 GENZI', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M35466', 'MCTR 80/90-14 SPARTAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M35759', 'MCTR 100/80-17 GENZI', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M35767', 'MCTR 60/80-17 DRAVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M36466', 'MCTR 90/90-14 SPARTAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M36759', 'MCTR 60/80-17 GENZI', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M36767', 'MCTR 90/80-17 DRAVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M37759', 'MCTR 60/80-17 GENZI PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M43766', 'MCTR 60/90-17 SPARTAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M43782', 'MCTR 60/80-17 DRAX SLICK', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M44460', 'MCTR 70/90-14 FLEMMO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M44461', 'MCTR 70/90-14 DOZER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M44470', 'MCTR 70/90-14 FLEMMO PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M44474', 'MCTR 70/90-14 CITYFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M44744', 'MCTR 70/90-17 CITYRUNNER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M44760', 'MCTR 70/90-17 FLEMMO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M44761', 'MCTR 70/90-17 RAVEN', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M44766', 'MCTR 70/90-17 SPARTAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M44770', 'MCTR 70/90-17 FLEMMO PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M44773', 'MCTR 70/90-17 DOZER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M44774', 'MCTR 70/90-17 CITYFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45460', 'MCTR 80/90-14 FLEMMO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45461', 'MCTR 80/90-14 DOZER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45470', 'MCTR 80/90-14 FLEMMO PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45474', 'MCTR 80/90-14 CITYFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45744', 'MCTR 80/90-17 CITYRUNNER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45760', 'MCTR 80/90-17 FLEMMO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45761', 'MCTR 80/90-17 RAVEN', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45766', 'MCTR 80/90-17 SPARTAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45770', 'MCTR 80/90-17 FLEMMO PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45773', 'MCTR 80/90-17 DOZER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45774', 'MCTR 80/90-17 CITYFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45844', 'MCTR 80/90-18 CITYRUNNER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M45860', 'MCTR 80/90-18 FLEMMO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46008', 'MCTR 90/90-10 SMART', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46460', 'MCTR 90/90-14 FLEMMO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46461', 'MCTR 90/90-14 DOZER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46470', 'MCTR 90/90-14 FLEMMO PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46474', 'MCTR 90/90-14 CITYFORCE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46760', 'MCTR 90/80-17 FLEMMO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46761', 'MCTR 90/80-17 RAVEN', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46766', 'MCTR 90/80-17 SPARTAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46770', 'MCTR 90/80-17 FLEMMO PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46773', 'MCTR 90/80-17 DOZER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46844', 'MCTR 90/90-18 CITYRUNNER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M46860', 'MCTR 90/90-18 FLEMMO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M47845', 'MCTR 100/90-18 CITYPOWER', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M51742', 'MCTR 60/100-17 DRAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M53742', 'MCTR 50/90-17 DRAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M53760', 'MCTR 60/100-17 FLEMMO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M53770', 'MCTR 60/90-17 FLEMMO PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M56767', 'MCTR 100/80-17 DRAVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M60608', 'MCTR 3.50-10 SMART', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('M63759', 'MCTR 70/80-17 GENZI', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('MAGNUM CR 7', 'PARFUM HELM 50 CC', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:30'),
('MD 031805', 'OIL FILTER L300 BENSIN/LANCER', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('MD 603446', 'AIR FILTER COLT L300 DIESEL', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('ME 006066', 'FUEL FILTER COLT PS UPPER/ FE', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('ME 013307', 'OIL FILTER COLT DIESEL PS 135', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('ME 014833', 'OIL FILTER COLT DIESEL PS 100', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('MED-S40', 'MEDITRAN S-40', 'PERTAMINA', 'PERTAMINA', NULL, 1, '2026-12-10 09:57:30'),
('MED-S40-LRI', 'MEDITRAN S-40', 'PERTAMINA', 'PERTAMINA', NULL, 1, '2026-12-10 09:57:30'),
('MED-SX-CH4', 'MEDITRAN SX CH-4', 'PERTAMINA', 'PERTAMINA', NULL, 1, '2026-12-10 09:57:30'),
('MED-SX15-40', 'MEDITRAN SX 15-40 W', 'PERTAMINA', 'PERTAMINA', NULL, 1, '2026-12-10 09:57:30'),
('MFG-0M-HBAR-0-21', 'MIRROR ARROW HONDA', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('MFG-0M-HBBA-0-21', 'MIRROR BASIC HONDA', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('MFG-0M-YBAR-0-21', 'MIRROR ARROW YAMAHA', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('MFG-0M-YBBA-0-21', 'MIRROR BASIC YAMAHA', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('MGP300 CC', 'CHAIN LUBE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:30'),
('MGP70 CC', 'CHAIN LUBE', 'MOTO GP', 'MOTO GP', NULL, 1, '2026-12-10 09:57:30'),
('MT 421158', 'AIR FILTER COLT DIESEL FE PS 1', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('MZ.030', 'BL MIZZLE MZ028 70/80-14', 'MIZZLE', 'MIZZLE BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('MZP.030', 'BL MIZZLE M88 70/80-14', 'MIZZLE', 'MIZZLE BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('MZP.053', 'BL MIZZLE M77 80/80-16', 'MIZZLE', 'MIZZLE BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('MZP.054', 'BL MIZZLE M77 90/80-16', 'MIZZLE', 'MIZZLE BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('MZPT.025', 'BL MIZZLE POWER TREAD 2.25-17', 'MIZZLE', 'MIZZLE BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('MZPT.050', 'BL MIZZLE POWER TREAD 2.50-17', 'MIZZLE', 'MIZZLE BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('MZPT.075', 'BL MIZZLE POWER TREAD 2.75-17', 'MIZZLE', 'MIZZLE BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('MZR.032', 'BL MIZZLE MR01 90/80-14', 'MIZZLE', 'MIZZLE BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('MZR.036', 'BL MIZZLE MR01 90/80-17', 'MIZZLE', 'MIZZLE BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N20762', 'MCTR 110/70 - 17 BLAZE TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N21762', 'MCTR 80/80-17 BLAZE TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N22762', 'MCTR 130/70 - 17 BLAZE TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N23468', 'MCTR 70/80-17 NOIGEN', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N23749', 'MCTR 100/70-17 SPORT XR', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N23762', 'MCTR 100/70-17 BLAZE TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N23769', 'MCTR 70/80-17 GENZI PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N23771', 'MCTR 100/70-17 SPORT FR 75', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N24459', 'MCTR 80/80-14 GENZI TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N24468', 'MCTR 80/80-17 NOIGEN', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N24469', 'MCTR 80/80-14 GENZI PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N24756', 'MCTR 80/80-17 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N24759', 'MCTR 80/80-17 GENZI TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N24762', 'MCTR 90/80-17 BLAZE TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N24769', 'MCTR 80/80-17 GENZI PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N25247', 'MCTR 120/70-12 ZIO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N25456', 'MCTR 120/70-14 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N25459', 'MCTR 90/80-14 GENZI TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N25468', 'MCTR 90/80-17 NOIGEN', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N25469', 'MCTR 90/80-14 GENZI PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N25749', 'MCTR 120/70-17 SPORT XR', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N25756', 'MCTR 90/80-17 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N25759', 'MCTR 90/80-17 GENZI TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N25762', 'MCTR 120/70 - 17 BLAZE TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N25769', 'MCTR 90/80-17 GENZI PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N25771', 'MCTR 90/80-17 SPORT FR-75', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N26459', 'MCTR 100/80-14 GENZI TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N26469', 'MCTR 100/80-14 GENZI PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N26756', 'MCTR 100/80-17 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N26759', 'MCTR 100/80-17 GENZI TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N26769', 'MCTR 100/80-17 GENZI PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N28456', 'MCTR 140/70-14 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N30408', 'MCTR 90/90-14 FACIO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N30471', 'MCTR 90/90-14 FACIO EST', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N31408', 'MCTR 80/90-14 FACIO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N31471', 'MCTR 80/90-14 FACIO EST', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N33456', 'MCTR 80/80-14 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34449', 'MCTR 90/80-14 SPORT XR', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34456', 'MCTR 90/80-14 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34461', 'MCTR 90/80-14 SPORT MP-76', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34743', 'MCTR 90/80-17 SPORT XT', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34749', 'MCTR 90/80-17 SPORT XR', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34750', 'MCTR 90/80-17 SPORT XT RACE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34751', 'MCTR 90/80-14 SPORT MP-27', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34752', 'MCTR 90/80-17 SPORT MP-27', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34753', 'MCTR 90/80-17 SPORT MP-57', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34761', 'MCTR 90/80-17 SPORT MP-76', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34765', 'MCTR 90/80-17 SPORT FR 75', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34772', 'MCTR 90/80-17 SPORT MP-96', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N34843', 'MCTR 90/80-18 SPORT XT', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N35456', 'MCTR 100/80-14 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N36456', 'MCTR 110/80-14 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N36843', 'MCTR 110/80-18 SPORT XT', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N44766', 'MCTR 70/90-17 SPARTAX TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N44770', 'MCTR 70/90-17 FLEMMO PRO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N45456', 'MCTR 80/80-14 SPORT XR EVO EST', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N45466', 'MCTR 80/90-14 SPARTAX TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N45475', 'MCTR 80/90-14 FLEMINO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N45476', 'MCTR 80/80-14 SPORT ZEVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N45766', 'MCTR 80/90-17 SPARTAX TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N45770', 'MCTR 80/90-17 FLEMMO PRO TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N46456', 'MCTR 90/80-14 SPORT XR EVO EST', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N46466', 'MCTR 90/90-14 SPARTAX TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N46475', 'MCTR 90/90-14 FLEMINO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N46476', 'MCTR 90/80-14 SPORT ZEVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N46756', 'MCTR 110/70-17 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N46856', 'MCTR 130/70-17 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N47277', 'MCTR 100/90-12 CITY GO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N47476', 'MCTR 100/80-14 SPORT ZEVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N47756', 'MCTR 120/70-17 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N48277', 'MCTR 110/90-12 CITY GO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N48778', 'MCTR 110/70-17 MAXTREME', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N48779', 'MCTR 110/70-17 MAXTREME SE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N49276', 'MCTR 120/70-12 SPORT ZEVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N49376', 'MCTR 120/70-13 SPORT ZEVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N49778', 'MCTR 130/70-17 MAXTREME', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N49780', 'MCTR 120/65-17 BLAZE RX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N49781', 'MCTR 120/65-17 BLAZE RS', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30');
INSERT INTO `spm_ecom_sap_items` (`item_code`, `item_name`, `brand`, `item_group`, `het`, `is_active`, `last_synced_at`) VALUES
('N50276', 'MCTR 130/70-12 SPORT ZEVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N50779', 'MCTR 130/70-17 MAXTREME SE', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N51376', 'MCTR 140/60-13 SPORT ZEVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N51780', 'MCTR 140/60-17 BLAZE RX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N51781', 'MCTR 140/60-17 BLAZE RS', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N55859', 'MCTR 100/70-18 GENZI TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N56756', 'MCTR 100/80-18 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N56769', 'MCTR 120/80-17 GENZI  PRO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N56771', 'MCTR 120/70-17 SPORT FR 75', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N56856', 'MCTR 120/80-18 SPORT XR EVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('N56859', 'MCTR 120/70-18 GENZI TL', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('ND AGIP (eni)', 'ND Penjualan AGIP (eni)', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND BIKELIFT', 'ND Penjualan BIKELIFT', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND Chain Lube', 'ND Penjualan Chain Lube', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND DAI-ICHI KOBE', 'ND Penjualan DAI-ICHI KOBE', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND FDR BD', 'ND Penjualan FDR BD', 'FDR', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND FDR BL', 'ND Penjualan FDR BL', 'FDR', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND FDR Spare Part', 'ND Penjualan FDR Spare Part', 'FDR', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND FED-G BD', 'ND Penjualan FED-G BD', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND FED-G BL', 'ND Penjualan FED-G BL', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND FED-G Spare Part', 'ND Penjualan FED-G Spare Part', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND FEO', 'ND Penjualan FEO', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND FSCM', 'ND Penjualan FSCM', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND GENSTAR', 'ND Penjualan GENSTAR', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND GP500(Cat)', 'ND Penjualan GP500(Cat)', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND HATEN', 'ND Penjualan HATEN', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND ICHIDAI', 'ND Penjualan ICHIDAI', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND IML', 'ND Penjualan IML', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND IRC BATTERY', 'ND Penjualan IRC BATTERY', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND IZUMI', 'ND Penjualan IZUMI', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND JET POWER', 'ND Penjualan JET POWER(LEM GASKET)', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND Magnum', 'ND Penjualan Magnum', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND MITSUBOSHI', 'ND Penjualan MITSUBOSHI', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND OSAKA', 'ND Penjualan OSAKA', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND OSRAM', 'ND Penjualan OSRAM', 'OSRAM', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND REPSOL', 'ND Penjualan REPSOL', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND SCG', 'ND Penjualan SCG', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND SHELL ADVANCE', 'ND Penjualan SHELL ADVANCE', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND SLANG', 'ND Penjualan SLANG', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND SPRINT', 'ND Penjualan SPRINT', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND TAYORI ACCU', 'ND Penjualan TAYORI ACCU', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND TAYORI BAN DALAM', 'ND Penjualan TAYORI BAN DALAM', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('ND TOP1', 'ND Penjualan TOP1', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK AGIP (eni)', 'NK Penjualan AGIP (eni)', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK BIKELIFT', 'NK Penjualan BIKELIFT', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK Chain Lube', 'NK Penjualan Chain Lube', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK DAI-ICHI KOBE', 'NK Penjualan DAI-ICHI KOBE', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK FDR BD', 'NK Penjualan FDR BD', 'FDR', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK FDR BL', 'NK Penjualan FDR BL', 'FDR', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK FDR Spare Part', 'NK Penjualan FDR Spare Part', 'FDR', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK FED-G BD', 'NK Penjualan FED-G BD', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK FED-G BL', 'NK Penjualan FED-G BL', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK FED-G Spare Part', 'NK Penjualan FED-G Spare Part', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK FEO', 'NK Penjualan FEO', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK FSCM', 'NK Penjualan FSCM', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK GENSTAR', 'NK Penjualan GENSTAR', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK GP500(Cat)', 'NK Penjualan GP500(Cat)', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK HATEN', 'NK Penjualan HATEN', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK ICHIDAI', 'NK Penjualan ICHIDAI', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK IML', 'NK Penjualan IML', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK IRC BATTERY', 'NK Penjualan IRC BATTERY', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK IZUMI', 'NK Penjualan IZUMI', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK JET POWER', 'NK Penjualan Jet Power(Lem Gasket)', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK Magnum', 'NK Penjualan Magnum', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK MGP', 'NK Penjualan MGP', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK MITSUBOSHI', 'NK Penjualan MITSUBOSHI', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK OSAKA', 'NK Penjualan OSAKA', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK OSRAM', 'NK Penjualan OSRAM', 'OSRAM', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK REPSOL', 'NK Penjualan REPSOL', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK SCG', 'NK Penjualan SCG', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK SHELL ADVANCE', 'NK Penjualan SHELL ADVANCE', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK SLANG', 'NK Penjualan SLANG', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK SPRINT', 'NK Penjualan SPRINT', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK TAYORI ACCU', 'NK Penjualan TAYORI ACCU', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK TAYORI BAN DALAM', 'NK Penjualan TAYORI BAN DALAM', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK TAYORI Spare Part', 'NK Penjualan TAYORI Spare Part', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('NK TOP1', 'NK Penjualan TOP1', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('OB', 'Opening Balance', 'SHELL', 'NK', NULL, 1, '2026-12-10 09:57:30'),
('P-FDR', 'Pendapatan Discount FDR', 'FDR', 'FDR BAN DALAM', NULL, 1, '2026-12-10 09:57:30'),
('P-FEDERAL PARTS', 'Pendapatan Discount FEDERAL PARTS', 'FEDERAL PARTS', 'FEDERAL PARTS', NULL, 1, '2026-12-10 09:57:30'),
('P-OSRAM', 'Pendapatan Discount OSRAM', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:30'),
('P-TAYORI', 'Pendapatan Discount TAYORI', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.1.1', 'PAKET 2W.1.1', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.1.2', 'PAKET 2W.1.2', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.1.3', 'PAKET 2W.1.3', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.1.4', 'PAKET 2W.1.4', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.2.1', 'PAKET 2W.2.1', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.2.1 (TOPIN)', 'PAKET 2W.2.1 (TOPIN)', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.2.2', 'PAKET 2W.2.2', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.2.2 (TOPIN)', 'PAKET 2W.2.2 (TOPIN)', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.2.3', 'PAKET 2W.2.3', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.2.3 (TOPIN)', 'PAKET 2W.2.3 (TOPIN)', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.4.1', 'PAKET 2W.4.1', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.4.2', 'PAKET 2W.4.2', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET 2W.4.3', 'PAKET 2W.4.3', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET OSR 1', 'PAKET OSRAM 1', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:30'),
('PAKET OSR 2', 'PAKET OSRAM 2', 'OSRAM', 'OSRAM 2W', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.1.1', 'PAKET PK.1.1', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.1.2', 'PAKET PK.1.2', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.1.3', 'PAKET PK.1.3', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.1.4', 'PAKET PK.1.4', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.1.5', 'PAKET PK.1.5', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.1.6', 'PAKET PK.1.6', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.1.7', 'PAKET PK.1.7', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.1.8', 'PAKET PK.1.8', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.2.1', 'PAKET PK.2.1', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.2.2', 'PAKET PK.2.2', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.2.3', 'PAKET PK.2.3', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.2.4', 'PAKET PK.2.4', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.2.5', 'PAKET PK.2.5', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.2.6', 'PAKET PK.2.6', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.2.7', 'PAKET PK.2.7', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET PK.2.8', 'PAKET PK.2.8', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.1', 'PAKET SP.1.1', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.10', 'PAKET SP.1.10', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.11', 'PAKET SP.1.11', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.12', 'PAKET SP.1.12', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.13', 'PAKET SP.1.13', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.14', 'PAKET SP.1.14', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.15', 'PAKET SP.1.15', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.16', 'PAKET SP.1.16', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.2', 'PAKET SP.1.2', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.3', 'PAKET SP.1.3', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.4', 'PAKET SP.1.4', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.5', 'PAKET SP.1.5', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.6', 'PAKET SP.1.6', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.7', 'PAKET SP.1.7', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.8', 'PAKET SP.1.8', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PAKET SP.1.9', 'PAKET SP.1.9', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('PS001', 'PAKET SPARTAX', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('PT001', 'PAKET TEST BAN', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('PTR 001', 'Penarik Pentil Karet', 'BST', 'BST', NULL, 1, '2026-12-10 09:57:30'),
('PZ001', 'PAKET ZEVO', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('PZ002', 'PAKET B RETAIL', 'FDR', 'FDR BAN LUAR', NULL, 0, '2026-12-10 03:17:21'),
('R-EPA140-LRI', 'RORED EPA 140 6/4', 'PERTAMINA', 'PERTAMINA', NULL, 1, '2026-12-10 09:57:30'),
('R-EPA90-LRI', 'RORED EPA 90 6/4', 'PERTAMINA', 'PERTAMINA', NULL, 1, '2026-12-10 09:57:30'),
('R-HDA-140-LRI', 'RORED HDA 140 4/5', 'PERTAMINA', 'PERTAMINA', NULL, 1, '2026-12-10 09:57:30'),
('RCVS 18.2', 'Van Belt Mio', 'MITSUBOSHI', 'MITSUBOSHI', NULL, 1, '2026-12-10 09:57:30'),
('RCVS 18.5', 'Van Belt Beat/Scoopy', 'MITSUBOSHI', 'MITSUBOSHI', NULL, 1, '2026-12-10 09:57:30'),
('RCVS 19.1', 'Van Belt Vario', 'MITSUBOSHI', 'MITSUBOSHI', NULL, 1, '2026-12-10 09:57:30'),
('RIMTAPE', 'RIM TAPE', 'FEDERAL BA', 'FEDERAL BAN DALAM', NULL, 1, '2026-12-10 09:57:30'),
('RK0001', 'RAKUDA TES', 'RAKUDA', 'RAKUDA', NULL, 0, '2026-12-10 03:17:21'),
('RK38B19L', '38B19L (NS40ZL) RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RK38B19R', '38B19R (NS40Z) RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RK46B24L', '46B24L (NS60L) RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RK46B24LS', '46B24LS (NS60LS) RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RK46B24R', '46B24R (NS60) RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RK60D23L', '60D23L RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RK75D26L', '75D26L (NS70L) RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RK75D26R', '75D26R (NS70) RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RK95D31L', '95D31L (NX120-7L) RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RKDIN55L', 'DIN55L RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RKDIN72L', 'DIN 72L RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RKQ85', 'Q85 RAKUDA', 'RAKUDA', 'ACCU RAKUDA 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR001', 'CG-101 SILVER (KUNING) 48x0.25Kg Can Komp', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR002', 'CG-101 SILVER (KUNING) 32x0.45Kg Can Komp', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR003', 'CG-101 SILVER (KUNING) 1x15Kg Pail Kaleng', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR004', 'CG-202 BIRU PUTIH (COKLAT) 48x0.25Kg Can Komp', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR005', 'CG-202 BIRU PUTIH (COKLAT) 24x0.45Kg Can Komp', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR006', 'CG-202 BIRU PUTIH (COKLAT) 1x3Kg Pail Plastik', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR007', 'CG-202 BIRU PUTIH (COKLAT) 1x7.5Kg Pail Plastik', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR008', 'CG-202 BIRU PUTIH (COKLAT) 1x16Kg Pail Plastik', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR009', 'CG-202 BIRU PUTIH (COKLAT) 1x16Kg Pail Kaleng', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR010', 'SUPER LITHIUM MP-3 WHEEL BEARING (AMBER) 24x0.45Kg Can Komp', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR011', 'SUPER LITHIUM MP-3 WHEEL BEARING (AMBER) 1x16Kg Pail Plastik', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR012', 'R-30 Hi Quality 2T Gasoline Additive 48x100cc Botol', 'ROTARY', 'ROTARY 2W', NULL, 1, '2026-12-10 09:57:30'),
('RTR013', 'SUPER HI-TEMP LITHIUM COMPLEX SYNTH (BIRU) 24x0.45Kg Can Komp', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR014', 'SUPER HI-TEMP LITHIUM COMPLEX SYNTH (BIRU) 1x16Kg Pail', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR015', 'EP-3 WHEEL BEARING GREASE ORANYE 24x0.45Kg Can Komp', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('RTR016', 'EP-3 WHEEL BEARING GREASE ORANYE 1x16Kg Pail', 'ROTARY', 'ROTARY 4W', NULL, 1, '2026-12-10 09:57:30'),
('SCG-GM5Z-3B LM', 'SUPER CHARGE GOLD GM5Z-3B LM', 'SCG', 'SUPER CHARGE GOLD', NULL, 1, '2026-12-10 09:57:30'),
('SCR0404SDH-104LE', 'SILENT CHAIN SCORPIO', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('SCR0404SDH-86LE', '\"SILENT CHAIN VGN,JUP Z\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('SCR0404SDH-88LE', 'SILENT CHAIN SMASH', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('SCR0404SDH-90LE', '\"SILENT CHAIN KVB,KVY,CS1,MIO,NOUVO\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('SCR0404SDH-92LE', '\"SILENT CHAIN KPH,SUPRA125\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('SCR0404SDH-96LE', '\"SILENT CHAIN JMX,BLITZ\"', '', 'FSCM', NULL, 1, '2026-12-10 09:57:30'),
('SK-12105-SHO-110', 'CONN ROD KIT', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('SK-12141-SHO-120', 'RING SET (STD)', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('SK-12143-SHO-120', '\"RING SET (0,50)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('SPONSORSHIP EVEN', 'SPONSORSHIP EVENT RACE JABAR OPEN ROAD RACE 2020 SERI 1', '', 'SPONSORSHIP EVENT', NULL, 1, '2026-12-10 09:57:30'),
('TA 10-129', 'SPOKE SET 10-129', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 10-159', 'SPOKE SET 10-159', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 10-159S', 'SPOKE SET 10-159S', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 10-162', 'SPOKE SET 10-162', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 10-171', 'SPOKE SET 10-171', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 10-172', 'SPOKE SET 10-172', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 10-180', 'SPOKE SET 10-180', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 10-183', 'SPOKE SET 10-183', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 10-184', 'SPOKE SET 10-184', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 10-196', 'SPOKE SET 10-196', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 10-86', 'SPOKE SET 10-86', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 11-183', 'SPOKE SET 11-183', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 12-159', 'SPOKE SET 12-159', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 12N10-3B', 'BATT BINTER,MERCY', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA 12N5-3B', 'BATT GRAND,SUPRA,SHO,VEGA', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA 12N5-3B KIT', 'BATT GRAND,SUPRA,SHO,VEGA KIT', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA 43130-KVB-0701', 'BRAKE SHOE HONDA VARIO, NEW TIGER, NEW MEGA PRO, VERZA, BEAT, SCOOPY', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 45120-001-0701', 'BRAKE SHOE HONDA GRAND, SUPRA, WIN', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA 54410-CUB-0701', 'BRAKE SHOE SUZUKI SHOGUN, SMASH, NEW SMASH, SATRIA, TORNADO', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA F5330-MIO-0701', 'BRAKE SHOE YMH MIO, NEW VEGA ZR, NOUVO, JUPITER MX, VIX', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA F5330-RXK-0701', 'BRAKE SHOE YMH RX KING, RXZ, RZR', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA GM2,5-3C-2', 'BATT GL PRO,GL MAX,MEGA PRO', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA GM4-3B', 'BATT ASTREA,STAR,RGR', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA GM5Z-3-BS', 'BATT 12V-5AH/10HR BS', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA GM5Z-3B', 'BATT GRAND,SUPRA,SHO,VEGA', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA GM5Z-3B KIT', 'BATT GRAND,SUPRA,SHO,VEGA KIT', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA GM7B-4B', 'BATT TIGER,NOUVO,SCORPIO', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA GM7B-4B KIT', 'BATT TIGER,NOUVO,SCORPIO KIT', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA GM7Z-4A', 'BATT THUNDER', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA GTZ-5S-BS', 'BATT KHARISMA,SHO BS', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA N 100', 'BATTERY 100 AH', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA N 50 Z', 'BATTERY 60 AH', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA N 70', 'BATTERY 70 AH', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA N 70 Z', 'BATTERY 80 AH', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA NS 40', 'BATTERY 32 AH', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA NS 40 Z', 'BATTERY 35 AH', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA NS 40ZL', 'BATTERY 35 AH', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA NS 60', 'BATTERY 45 AH', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA NS 60 L', 'BATTERY 45 AH', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA NS 60 S', 'BATTERY 45 AH', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA NS 70', 'BATTERY 65 AH', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TA-H412P1-GN5-2200', 'GEAR SET HONDA GRAND 428-100, 14T-36T', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA-H412P1-KEH-2200', 'GEAR SET HOND MEGA PRO 428-112, 14T-46T', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA-H412P1-KEV-2200', 'GEAR SET HONDA SUPRA 100 428-104, 15T-40T', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA-H412P1-KRS-2200', 'GEAR SET HONDA KARISMA 420-104, 14T-35T', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA-H412P1-KTL-2200', 'GEAR SET HONDA SUPRA FIT NEW 428-106, 14T-36T', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA-H412P1-KWB-2200', 'GEAR SET HONDA BLADE 420-102, 14T-37T', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA-T001', 'BAN DALAM TYR 250/275-14', 'TAYORI', 'TAYORI BD', NULL, 1, '2026-12-10 09:57:30'),
('TA-T002', 'BAN DALAM TYR 275/300-14', 'TAYORI', 'TAYORI BD', NULL, 1, '2026-12-10 09:57:30'),
('TA-T003', 'BAN DALAM TYR 200-17', 'TAYORI', 'TAYORI BD', NULL, 1, '2026-12-10 09:57:30'),
('TA-T004', 'BAN DALAM TYR 225/250-17', 'TAYORI', 'TAYORI BD', NULL, 1, '2026-12-10 09:57:30'),
('TA-T005', 'BAN DALAM TYR 250/275-17', 'TAYORI', 'TAYORI BD', NULL, 1, '2026-12-10 09:57:30'),
('TA-Y54P5-VZR-2200', 'GEAR SET YAHAHA VEGA ZR 420-108, 15T-40T', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA-Y54P6-JPZ-2200', 'GEAR SET YAMAHA JUPITER Z 428-104, 15T-36T', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA-Y54P9-JMX-2200', 'GEAR SET YAMAHA JUPITER MX', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA-Y54P9-VGN-2200', 'GEAR SET YAMAHA VEGA R NEW', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1FO10700', 'TOP SET FORCE ONE AL', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1GBO0700', 'TOP SET C70', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1GN50700', 'TOP SET GRAND/SUPRA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1JMX0700', 'TOP SET JUPITER MX', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1JUP070Z', 'TOP SET JUPITER Z', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1KG20700', 'TOP SET GL PRO', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1KG207CD', 'TOP SET GL PRO CDI', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1KRS0700', 'TOP SET KHARISMA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1LGD0700', 'TOP SET LEGENDA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1MIO0700', 'TOP SET MIO,NUVO', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1RXK0700', 'TOP SET RX KING AL', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1SHO0700', 'TOP SET SHOGUN', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1SMS0700', 'TOP SET SMASH', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061A1THU0700', 'TOP SET THUNDER 125', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061B1FO10700', 'FULL SET FORCE ONE AL', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061B1GBO0700', 'FULL SET C70', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061B1GN50700', 'FULL SET GRAND/SUPRA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061B1KG20700', 'FULL SET GL PRO', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061B1KG207CD', 'FULL SET GL PRO CDI', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061B1KRS0700', 'FULL SET KHARISMA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061B1LGD0700', 'FULL SET LEGENDA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061B1RXK0700', 'FULL SET RX KING AL', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061B1SHO0700', 'FULL SET SHOGUN', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061B1SMS0700', 'FULL SET SMASH', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061BJMX0700', 'FULL SET JUPITER MX', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061BJUP070Z', 'FULL SET JUPITER Z', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061BKCJ0700', 'FULL SET TIGER, PRO NEO TECH', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061BMIO0700', 'FULL SET MIO, NUVO', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061BSCO0700', 'FULL SET SCORPIO', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA061BTHU0700', 'FULL SET THUNDER 125', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA06455-KR3-DZM', 'DISC PAD TYR BLACK TGR,SUP X', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA06455-KVB-DZM', 'DISC PAD TYR BLACK HONDA VA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA06455KR30700', 'DISPAD TIGER', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA45120-001-DZM', 'BRAKE SHOE TYR BLACK HND BB', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA451200010700', 'BRAKE SHOE BEBEK', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA451200010701', 'BRAKE SHOE BEBEK', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA45120RXK0700', 'BRAKE SHOE YMH RX KING', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA45120SZK071CUB', 'BRAKE SHOE SUZUKI BEBEK', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA45120YMH07CUB', 'BRAKE SHOE YMH BEBEK', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA4US-W0045-DZM', 'DISC PAD TYR BLACK F1ZR,VEGA', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TA4USW00450700', 'DISC PAD F1ZR,VEGA,JUP', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TAF5330-CUB-DZM', 'BRAKE SHOE TYR BLACK YMH BB', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TAW0045-JMX-DZM', 'DISC PAD TYR BLACK JUPITER M', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TAW0045-MIO-DZM', 'DISC PAD TYR BLACK YMH MIO', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('TB09301', 'IRC TL 110/70-13 SS570', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('TB11302', 'IRC TL 130/70-13 SS560', 'IRC', 'IRC BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('TESJASA01', 'TES JASA PASANG BAN', '', 'TESGROUP-JASA', NULL, 0, '2026-12-10 03:17:21'),
('TEST1234567', 'TEST NEW PRODUCT', 'FEDERAL BA', 'FEDERAL BAN LUAR', NULL, 0, '2026-12-10 03:17:21'),
('TESTECOM01', 'TEST BAN 1', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('TESTECOM010', 'TEST BARANG ECOM 10', 'FDR', 'FDR BAN LUAR', NULL, 0, '2026-12-10 03:17:21'),
('TESTECOM02', 'TEST BAN 2', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('TESTECOM03', 'TEST BAN 3', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('TESTECOM04', 'TEST BAN 4', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('TESTECOM05', 'TEST BAN 5', 'FDR', 'FDR BAN LUAR', NULL, 1, '2026-12-10 09:57:30'),
('TESTECOM06', 'TEST BARANG ECOM 6', 'FDR', 'FDR BAN LUAR', NULL, 0, '2026-12-10 03:17:21'),
('TESTECOM07', 'TEST BARANG ECOM 7', 'FDR', 'FDR BAN LUAR', NULL, 0, '2026-12-10 03:17:21'),
('TESTECOM08', 'TEST BARANG ECOM 8', 'FDR', 'FDR BAN LUAR', NULL, 0, '2026-12-10 03:17:21'),
('TESTECOM09', 'TEST BARANG ECOM 9', 'FDR', 'FDR BAN LUAR', NULL, 0, '2026-12-10 03:17:21'),
('TP04034421', 'SMO MC 800CC PROSHOGUN', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('TP04084101', 'SMO MC LTR PROSTAR', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('TP04131421', '2T LOW SMOKE 800 CC BTL', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('TP04194421', 'SMO MC 800CC PROSTAR', 'TOP 1', 'TOP 1', NULL, 1, '2026-12-10 09:57:30'),
('TR 413', 'Ventile Karet', 'BST', 'BST', NULL, 1, '2026-12-10 09:57:30'),
('TR 414', 'Ventile Karet Tubeless', 'BST', 'BST', NULL, 1, '2026-12-10 09:57:30'),
('TR 502', 'Ventile Besi', 'BST', 'BST', NULL, 1, '2026-12-10 09:57:30'),
('TR 504', 'Ventile Besi dan Pembuka Ventile', 'BST', 'BST', NULL, 1, '2026-12-10 09:57:30'),
('TR 505', 'Ventile Besi', 'BST', 'BST', NULL, 1, '2026-12-10 09:57:30'),
('TR 507', 'Ventile Besi Pendek', 'BST', 'BST', NULL, 1, '2026-12-10 09:57:30'),
('TR 508', 'Ventile Besi Panjang', 'BST', 'BST', NULL, 1, '2026-12-10 09:57:30'),
('TRH 001', 'Tutup Ventile Hijau', 'BST', 'BST', NULL, 1, '2026-12-10 09:57:30'),
('TYR-GM5CV', 'TAYORI GM5Z-3B CV', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TYR-GM5ZMF', 'TAYORI GM5Z-3B MF', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TYR-GTZ5', 'TAYORI GTZ-5S MF', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('TYR-GTZ7MF', 'TAYORI GTZ-7 MF', 'TAYORI', 'TAYORI ACCU', NULL, 1, '2026-12-10 09:57:30'),
('UGO.001 BOTOL', 'SAE 20X50 CC 0.8 L', 'OLI UNIVERSAL GRAND', 'OLI UNIVERSAL GRAND', NULL, 1, '2026-12-10 09:57:30'),
('UGO.002 BOTOL', 'SAE 20X50 L  1.0', 'OLI UNIVERSAL GRAND', 'OLI UNIVERSAL GRAND', NULL, 1, '2026-12-10 09:57:30'),
('UGO.003 MATIC', 'SAE 10WX30 SJ CC 0.8', 'OLI UNIVERSAL GRAND', 'OLI UNIVERSAL GRAND', NULL, 1, '2026-12-10 09:57:30'),
('UGO.004 CAN', 'SAE 20X50 0.8 L CAN', 'OLI UNIVERSAL GRAND', 'OLI UNIVERSAL GRAND', NULL, 1, '2026-12-10 09:57:30'),
('UGO.005 CAN', 'SAE 20X50 1 L CAN', 'OLI UNIVERSAL GRAND', 'OLI UNIVERSAL GRAND', NULL, 1, '2026-12-10 09:57:30'),
('XT12VD1G5', 'HID BALLAST 12V FOR D1', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:30'),
('XT24VD1G5', 'XT24VD1G5 35W/24V VS40PPL TR', 'OSRAM', 'OSRAM 4W', NULL, 1, '2026-12-10 09:57:30'),
('YD-28098-VGN-00', 'DUURO PDC. VEGA R NEW', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('YD-28104-JPZ-00', 'DUURO PDC.JUP Z', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('YD-28112-JMX-00', 'DUURO PDC.JUP MX', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('YD-2898-VGN', 'DUURO VEGA R NEW', 'TAYORI', 'TAYORI SPARE PARTS', NULL, 1, '2026-12-10 09:57:30'),
('YK-E1603-MIO-120', 'RING SET (STD)', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('YK-E1603-VZR-120', 'RING SET (STD)', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('YK-E1605-MIO-120', '\"RING SET (0,50)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('YK-E1605-VZR-120', '\"RING SET (0,50)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('YK-E1607-MIO-120', '\"RING SET (1,00)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('YK-E1607-VZR-120', '\"RING SET (1,00)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('YK-E1611-JUZ-120', 'RING SET (STD)', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('YK-E1613-JUZ-120', '\"RING SET (0,50)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('YK-E1615-JUZ-120', '\"RING SET (1,00)\"', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('YK-E1650-MIO-110', 'CONN ROD KIT', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30'),
('YK-E1651-JMX-110', 'CONN ROD KIT', 'KOBE', 'KOBE', NULL, 1, '2026-12-10 09:57:30');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_stock`
--

CREATE TABLE `spm_ecom_stock` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `item_code` varchar(100) NOT NULL,
  `whs_code` varchar(60) NOT NULL,
  `on_hand` decimal(18,3) NOT NULL DEFAULT 0.000,
  `sync_batch` char(36) NOT NULL,
  `synced_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_stock_reservations`
--

CREATE TABLE `spm_ecom_stock_reservations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `item_code` varchar(100) NOT NULL,
  `quantity` decimal(18,3) NOT NULL,
  `reservation_status` enum('held','released','consumed') NOT NULL DEFAULT 'held',
  `expires_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_sync_logs`
--

CREATE TABLE `spm_ecom_sync_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sync_type` varchar(50) NOT NULL,
  `status` enum('success','partial','failed') NOT NULL,
  `message` text DEFAULT NULL,
  `product_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `warehouse_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `stock_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_ecom_sync_logs`
--

INSERT INTO `spm_ecom_sync_logs` (`id`, `sync_type`, `status`, `message`, `product_count`, `warehouse_count`, `stock_count`, `created_at`) VALUES
(1, 'full', 'failed', 'Gagal mengambil products SAP (HTTP 0): Failed to connect to 103.18.133.223 port 80: Connection refused', 0, 0, 0, '2026-11-24 04:37:16');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_variants`
--

CREATE TABLE `spm_ecom_variants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `variant_name` varchar(190) NOT NULL,
  `type_key` varchar(150) DEFAULT NULL,
  `sap_item_code` varchar(100) DEFAULT NULL,
  `retail_price` decimal(18,2) DEFAULT NULL COMMENT 'Harga jual retail termasuk PPN; NULL memakai HET SAP + tarif PPN setting',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `retail_base_price` decimal(18,2) DEFAULT NULL COMMENT 'Harga umum sebelum diskon termasuk PPN',
  `retail_discount_label` varchar(120) DEFAULT NULL,
  `price_synced_at` datetime DEFAULT NULL,
  `retail_price_ex_vat` decimal(18,2) DEFAULT NULL COMMENT 'Harga jual umum sebelum PPN dari AIStarparts',
  `retail_base_price_ex_vat` decimal(18,2) DEFAULT NULL COMMENT 'Harga normal umum sebelum diskon dan PPN dari AIStarparts'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_ecom_variants`
--

INSERT INTO `spm_ecom_variants` (`id`, `product_id`, `variant_name`, `type_key`, `sap_item_code`, `retail_price`, `is_active`, `sort_order`, `created_at`, `updated_at`, `retail_base_price`, `retail_discount_label`, `price_synced_at`, `retail_price_ex_vat`, `retail_base_price_ex_vat`) VALUES
(1, 31, '100W 24V PK22S FS1 OS', NULL, '62243', 28583.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 28583.00, NULL, '2026-12-10 09:57:30', 25750.00, 25750.00),
(2, 34, '64151CLC 55W 12V PK22S 10X10X1 2F OSRAM', NULL, 'A45261B46DC', 28583.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 28583.00, NULL, '2026-12-10 09:57:30', 25750.00, 25750.00),
(3, 37, '64155CLC 70W 24V P14,5S 10X10X1 2F', NULL, 'AA3112629DC', 26296.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 26296.00, NULL, '2026-12-10 09:57:30', 23690.00, 23690.00),
(4, 38, '64156CLC 70W 24V PK22S 10X10X1 2F OSRAM', NULL, 'A45263332DC', 25153.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 25153.00, NULL, '2026-12-10 09:57:30', 22660.00, 22660.00),
(5, 40, '64211CLC 55W 12V PGJ19-2 10X10X1 2FOSRAM', NULL, 'AM3859200DC', 56022.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 56022.00, NULL, '2026-12-10 09:57:30', 50470.00, 50470.00),
(6, 43, '881 27W 12V PGJ13', NULL, '881', 70040.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 70040.00, NULL, '2026-12-10 09:57:30', 63099.00, 63099.00),
(7, 44, '9006CLC 51W 12V P22D 10X 10X 1 2F', NULL, 'AM3918200JG', 49439.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 49439.00, NULL, '2026-12-10 09:57:30', 44540.00, 44540.00),
(8, 7, '110/70-17', NULL, 'N20762', 532100.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 626000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 479369.00, 563964.00),
(9, 7, '80/80-17', NULL, 'N21762', 322150.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 379000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 290225.00, 341441.00),
(10, 7, '130/70-17', NULL, 'N22762', 663001.00, 1, 2, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 780000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 597298.00, 702703.00),
(11, 7, '100/70-17', NULL, 'N23762', 481101.00, 1, 3, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 566000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 433424.00, 509910.00),
(12, 7, '90/80-17', NULL, 'N24762', 389300.00, 1, 4, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 458000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 350721.00, 412613.00),
(13, 7, '120/70-17', NULL, 'N25762', 595000.00, 1, 5, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 700000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 536036.00, 630631.00),
(14, 29, 'Cairan Anti Bocor Tayori', NULL, 'CABT 350 ML', NULL, 0, 0, '2026-11-24 08:52:15', '2026-11-24 09:16:02', NULL, NULL, NULL, NULL, NULL),
(15, 13, '100/90-12', NULL, 'N47277', 270299.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 317999.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 243513.00, 286486.00),
(16, 13, '110/90-12', NULL, 'N48277', 313649.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 369000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 282567.00, 332432.00),
(17, 26, '60/100-17', NULL, 'M51742', 301750.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 355000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 271847.00, 319820.00),
(18, 26, '50/90-17', NULL, 'M53742', 179350.00, 1, 2, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 211000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 161577.00, 190090.00),
(19, 19, '90/90-14', NULL, 'N30408', 279650.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 329000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 251937.00, 296396.00),
(20, 19, '80/90-14', NULL, 'N31408', 247350.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 291000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 222838.00, 262162.00),
(21, 15, '100/90-14', NULL, '2021203084015', 311101.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 366000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 280271.00, 329730.00),
(22, 15, '80/90-14', NULL, 'N45475', 247350.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 291000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 222838.00, 262162.00),
(23, 15, '90/90-14', NULL, 'N46475', 279650.00, 1, 2, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 329000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 251937.00, 296396.00),
(24, 22, '70/90-14', NULL, 'M44460', 162350.00, 1, 4, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 191000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 146261.00, 172072.00),
(25, 22, '70/90-17', NULL, 'M44760', 193799.00, 1, 5, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 228000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 174594.00, 205405.00),
(26, 22, '80/90-17', NULL, 'M45760', 231200.00, 1, 6, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 272000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 208288.00, 245045.00),
(27, 22, '80/90-18', NULL, 'M45860', 280499.00, 1, 7, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 330000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 252702.00, 297297.00),
(28, 22, '90/80-17', NULL, 'M46760', 279650.00, 1, 8, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 329000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 251937.00, 296396.00),
(29, 22, '90/90-18', NULL, 'M46860', 313649.00, 1, 9, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 369000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 282567.00, 332432.00),
(30, 22, '60/100-17', NULL, 'M53760', 137700.00, 1, 10, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 162000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 124054.00, 145946.00),
(31, 18, '70/90-14', NULL, 'M44470', 162350.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 191000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 146261.00, 172072.00),
(32, 18, '80/90-14', NULL, 'M45470', 187850.00, 1, 4, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 221000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 169234.00, 199099.00),
(33, 18, '90/90-14', NULL, 'M46470', 230349.00, 1, 7, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 271000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 207522.00, 244144.00),
(34, 18, '90/80-17', NULL, 'M46770', 279650.00, 1, 8, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 329000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 251937.00, 296396.00),
(35, 18, '60/90-17', NULL, 'M53770', 148750.00, 1, 9, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 175000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 134009.00, 157658.00),
(36, 21, '60/80-17', NULL, 'M36759', 182750.00, 1, 12, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 215000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 164640.00, 193694.00),
(37, 21, '70/80-17', NULL, 'M63759', 198051.00, 1, 13, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 233000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 178424.00, 209910.00),
(38, 21, '100/70-18', NULL, 'N55859', 432650.00, 1, 14, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 509000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 389775.00, 458559.00),
(39, 21, '120/70-18', NULL, 'N56859', 545275.00, 1, 15, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 641500.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 491239.00, 577928.00),
(40, 17, '60/80-17', NULL, 'M37759', 182750.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 215000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 164640.00, 193694.00),
(41, 17, '70/80-17', NULL, 'N23769', 231200.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 272000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 208288.00, 245045.00),
(42, 17, '80/80-14', NULL, 'N24469', 229500.00, 1, 2, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 270000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 206757.00, 243243.00),
(43, 17, '80/80-17', NULL, 'N24769', 268600.00, 1, 3, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 316000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 241982.00, 284685.00),
(44, 17, '90/80-14', NULL, 'N25469', 277951.00, 1, 4, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 327000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 250406.00, 294595.00),
(45, 17, '90/80-17', NULL, 'N25769', 324699.00, 1, 5, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 382000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 292522.00, 344144.00),
(46, 17, '100/80-14', NULL, 'N26469', 317900.00, 1, 6, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 374000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 286396.00, 336937.00),
(47, 17, '100/80-17', NULL, 'N26769', 380800.00, 1, 7, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 448000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 343063.00, 403604.00),
(48, 17, '120/80-17', NULL, 'N56769', 467501.00, 1, 8, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 550001.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 421172.00, 495496.00),
(49, 11, '80/90-14', NULL, '2021003095013', 284751.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 335000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 256532.00, 301802.00),
(50, 11, '90/90-14', NULL, '2021103095012', 323000.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 380000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 290991.00, 342342.00),
(51, 11, '100/80-14', NULL, '2021603095017', 382499.00, 1, 3, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 450000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 344594.00, 405405.00),
(52, 12, '120/70-17', NULL, '2022104092017', 582249.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 685000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 524549.00, 617117.00),
(53, 12, '140/70-17', NULL, '2022304092015', 709750.00, 1, 3, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 835000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 639414.00, 752252.00),
(54, 20, '70/90-14 TT', NULL, 'M34466', 162350.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 191000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 146261.00, 172072.00),
(55, 20, '60/90-17', NULL, 'M43766', 182750.00, 1, 8, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 215000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 164640.00, 193694.00),
(56, 6, '100/70-17', NULL, 'N23749', 493001.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 580001.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 444145.00, 522523.00),
(57, 6, '120/70-17', NULL, 'N25749', 650250.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 765000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 585811.00, 689189.00),
(58, 6, '90/80-14', NULL, 'N34449', 351900.00, 1, 2, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 414000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 317027.00, 372973.00),
(59, 6, '90/80-17', NULL, 'N34749', 447950.00, 1, 3, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 527000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 403559.00, 474775.00),
(60, 23, '80/90-14', NULL, '2021003056014', 249900.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 294000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 225135.00, 264865.00),
(61, 23, '90/90-14', NULL, '2021103056013', 280499.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 330000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 252702.00, 297297.00),
(62, 23, '100/70-14', NULL, '2021903056015', 311101.00, 1, 3, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 366000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 280271.00, 329730.00),
(63, 23, '110/70-13', NULL, '2022006056018', 317050.00, 1, 4, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 373000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 285631.00, 336036.00),
(64, 23, '130/70-13', NULL, '2022206056016', 398651.00, 1, 5, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 469001.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 359145.00, 422523.00),
(65, 23, '80/80-17', NULL, 'N24756', 277100.00, 1, 8, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 326000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 249640.00, 293694.00),
(66, 23, '120/70-14', NULL, 'N25456', 378250.00, 1, 9, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 445000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 340766.00, 400901.00),
(67, 23, '90/80-17', NULL, 'N25756', 334900.00, 1, 10, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 394000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 301712.00, 354955.00),
(68, 23, '100/80-17', NULL, 'N26756', 403750.00, 1, 11, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 475000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 363739.00, 427928.00),
(69, 23, '140/70-14', NULL, 'N28456', 472600.00, 1, 12, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 556000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 425766.00, 500901.00),
(70, 23, '80/80-14', NULL, 'N33456', 236300.00, 1, 13, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 278000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 212883.00, 250450.00),
(71, 23, '90/80-14', NULL, 'N34456', 278801.00, 1, 15, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 328001.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 251172.00, 295496.00),
(72, 23, '100/80-14', NULL, 'N35456', 322150.00, 1, 17, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 379000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 290225.00, 341441.00),
(73, 23, '110/80-14', NULL, 'N36456', 350199.00, 1, 18, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 412000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 315495.00, 371171.00),
(74, 23, '110/70-17', NULL, 'N46756', 447100.00, 1, 19, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 526000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 402793.00, 473874.00),
(75, 23, '130/70-17', NULL, 'N46856', 575451.00, 1, 20, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 677000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 518424.00, 609910.00),
(76, 23, '120/70-17', NULL, 'N47756', 476000.00, 1, 21, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 560001.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 428829.00, 504505.00),
(77, 23, '100/80-18', NULL, 'N56756', 436900.00, 1, 22, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 514000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 393604.00, 463063.00),
(78, 23, '120/80-18', NULL, 'N56856', 550800.00, 1, 23, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 648000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 496216.00, 583784.00),
(79, 24, '90/80-17', NULL, 'N34743', NULL, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', NULL, NULL, '2026-12-10 09:57:30', NULL, NULL),
(80, 24, '90/80-18', NULL, 'N34843', 415651.00, 1, 1, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 489001.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 374460.00, 440541.00),
(81, 24, '110/80-18', NULL, 'N36843', 558450.00, 1, 2, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 657000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 503108.00, 591892.00),
(82, 14, '110/80-14', NULL, '2021703090011', 416500.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 490000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 375225.00, 441441.00),
(83, 14, '120/70-14', NULL, '2022103090014', 458999.00, 1, 3, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 539999.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 413513.00, 486486.00),
(84, 14, '140/70-13', NULL, '2022306090019', 488750.00, 1, 6, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 575000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 440315.00, 518018.00),
(85, 14, '80/80-14', NULL, 'N45476', 228650.00, 1, 8, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 269000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 205991.00, 242342.00),
(86, 14, '90/80-14', NULL, 'N46476', 272000.00, 1, 9, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 320000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 245045.00, 288288.00),
(87, 14, '100/80-14', NULL, 'N47476', 369750.00, 1, 10, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 435000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 333108.00, 391892.00),
(88, 14, '120/70-12', NULL, 'N49276', 280499.00, 1, 2, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 330000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 252702.00, 297297.00),
(89, 14, '130/70-12', NULL, 'N50276', 321301.00, 1, 5, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 378001.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 289460.00, 340541.00),
(90, 10, '100/90-12', NULL, '2021202097016', 294100.00, 1, 0, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 346000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 264955.00, 311712.00),
(91, 10, '110/90-12', NULL, '2023002097012', 361251.00, 1, 3, '2026-11-24 08:52:15', '2026-12-10 09:57:30', 425000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 325451.00, 382883.00),
(92, 30, '10090W 24V P43T 10X10X1', NULL, '62248', 40016.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 40016.00, NULL, '2026-12-10 09:57:30', 36050.00, 36050.00),
(94, 32, '3232W 12V P15D-25-1 10x10x12F OSRAM', NULL, '7337', 12005.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 12005.00, NULL, '2026-12-10 09:57:30', 10815.00, 10815.00),
(95, 33, '3535W PX43T 100X1 EN OSRAM', NULL, '64185', 34299.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 34299.00, NULL, '2026-12-10 09:57:30', 30900.00, 30900.00),
(99, 39, '64193CLC 6055W 12V P43T 10X10X1 2F', NULL, 'AA3933932DC', 30869.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 30869.00, NULL, '2026-12-10 09:57:30', 27810.00, 27810.00),
(101, 41, '7935YE 56W 13,5VP15D-25-120XBL1 4F', NULL, 'AM4030900DC', 91827.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 91827.00, NULL, '2026-12-10 09:57:30', 82727.00, 82727.00),
(104, 45, '9012CLC 55W 12V PX22D 10X10X1 2F OSRAM', NULL, '9012', 395160.00, 0, 0, '2026-11-24 09:16:02', '2026-12-10 07:07:21', 395160.00, NULL, '2026-12-10 03:17:21', 356000.00, 356000.00),
(105, 46, 'BA 2525W', NULL, '62325', 19436.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 19436.00, NULL, '2026-12-10 09:57:30', 17510.00, 17510.00),
(106, 47, 'BA 3535W', NULL, '62327', 19436.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 19436.00, NULL, '2026-12-10 09:57:30', 17510.00, 17510.00),
(113, 16, '70/90-14', NULL, 'M44474', 162350.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 191000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 146261.00, 172072.00),
(114, 16, '70/90-17', NULL, 'M44774', 193799.00, 1, 1, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 228000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 174594.00, 205405.00),
(115, 16, '80/90-14', NULL, 'M45474', 187850.00, 1, 2, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 221000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 169234.00, 199099.00),
(116, 16, '80/90-17', NULL, 'M45774', 231200.00, 1, 3, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 272000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 208288.00, 245045.00),
(117, 16, '90/90-14', NULL, 'M46474', 230349.00, 1, 4, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 271000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 207522.00, 244144.00),
(118, 25, '2.75-18', NULL, 'M03845', 297000.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 297000.00, NULL, '2026-12-10 09:57:30', 267568.00, 267568.00),
(119, 25, '3.00-18', NULL, 'M04845', 350000.00, 1, 1, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 350000.00, NULL, '2026-12-10 09:57:30', 315315.00, 315315.00),
(120, 25, '100/90-18', NULL, 'M47845', 357850.00, 1, 2, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 421000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 322387.00, 379279.00),
(121, 27, '2.50-17', NULL, 'M02754', 253000.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 253000.00, NULL, '2026-12-10 09:57:30', 227928.00, 227928.00),
(122, 27, '2.50-18', NULL, 'M02854', 150859.00, 1, 1, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 150859.00, NULL, '2026-12-10 09:57:30', 135909.00, 135909.00),
(123, 27, '2.75-17', NULL, 'M03754', 287000.00, 1, 2, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 287000.00, NULL, '2026-12-10 09:57:30', 258559.00, 258559.00),
(124, 27, '3.00-17', NULL, 'M04754', 338001.00, 1, 3, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 338001.00, NULL, '2026-12-10 09:57:30', 304505.00, 304505.00),
(125, 26, '2.50-18', NULL, 'M02842', NULL, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', NULL, NULL, '2026-12-10 09:57:30', NULL, NULL),
(130, 28, '3.00/3.25-17', NULL, 'E19716', 51000.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 51000.00, NULL, '2026-12-10 09:57:30', 45946.00, 45946.00),
(131, 28, '3.00/3.25-18', NULL, 'E19816', 48000.00, 1, 1, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 48000.00, NULL, '2026-12-10 09:57:30', 43243.00, 43243.00),
(132, 28, '2.25/2.50-17', NULL, 'E80716', 43500.00, 1, 2, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 43500.00, NULL, '2026-12-10 09:57:30', 39189.00, 39189.00),
(133, 28, '2.50/2.75-18', NULL, 'E81816', 43000.00, 1, 3, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 43000.00, NULL, '2026-12-10 09:57:30', 38739.00, 38739.00),
(134, 28, '2.75-17', NULL, 'E82716', 48000.00, 1, 4, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 48000.00, NULL, '2026-12-10 09:57:30', 43243.00, 43243.00),
(135, 28, '60/90-17', NULL, 'E83716', 32725.00, 1, 5, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 38500.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 29482.00, 34685.00),
(136, 28, '2.00-50', NULL, 'E84716', 33150.00, 1, 6, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 39000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 29865.00, 35135.00),
(137, 28, '2.50/2.75-14', NULL, 'E86416', 43500.00, 1, 7, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 43500.00, NULL, '2026-12-10 09:57:30', 39189.00, 39189.00),
(138, 28, '2.50/2.75-17', NULL, 'E86716', 47500.00, 1, 8, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 47500.00, NULL, '2026-12-10 09:57:30', 42793.00, 42793.00),
(139, 28, '2.75/3.00-14', NULL, 'E87416', 47000.00, 1, 9, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 47000.00, NULL, '2026-12-10 09:57:30', 42342.00, 42342.00),
(140, 28, '90/80-17', NULL, 'E87716', 36550.00, 1, 10, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 43000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 32928.00, 38739.00),
(144, 22, '80/90-14 TL', NULL, '2021003060011', 247350.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 291000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 222838.00, 262162.00),
(145, 22, '80/90-14 TT', NULL, 'M45460', 187850.00, 1, 1, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 221000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 169234.00, 199099.00),
(146, 22, '90/90-14 TL', NULL, '2021103060010', 279650.00, 1, 2, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 329000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 251937.00, 296396.00),
(147, 22, '90/90-14 TT', NULL, 'M46460', 230349.00, 1, 3, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 271000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 207522.00, 244144.00),
(156, 18, '70/90-17 TT', NULL, 'M44770', 193799.00, 1, 2, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 228000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 174594.00, 205405.00),
(157, 18, '70/90-17 TL', NULL, 'N44770', 221850.00, 1, 3, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 261000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 199865.00, 235135.00),
(159, 18, '80/90-17 TT', NULL, 'M45770', 231200.00, 1, 5, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 272000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 208288.00, 245045.00),
(160, 18, '80/90-17 TL', NULL, 'N45770', 266901.00, 1, 6, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 314000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 240451.00, 282883.00),
(164, 21, '80/80-14 TT', NULL, 'M33459', 126086.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 148336.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 113591.00, 133636.00),
(165, 21, '80/80-14 TL', NULL, 'N24459', 229500.00, 1, 1, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 270000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 206757.00, 243243.00),
(166, 21, '80/80-17 TT', NULL, 'M33759', 159109.00, 1, 2, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 187186.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 143341.00, 168636.00),
(167, 21, '80/80-17 TL', NULL, 'N24759', 268600.00, 1, 3, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 316000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 241982.00, 284685.00),
(168, 21, '90/80-14 TT', NULL, 'M34459', 151818.00, 1, 4, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 178609.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 136773.00, 160909.00),
(169, 21, '90/80-14 TL', NULL, 'N25459', 277951.00, 1, 5, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 327000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 250406.00, 294595.00),
(170, 21, '90/80-17 TT', NULL, 'M34759', 205855.00, 1, 6, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 242182.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 185455.00, 218182.00),
(171, 21, '90/80-17 TL', NULL, 'N25759', 324699.00, 1, 7, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 382000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 292522.00, 344144.00),
(172, 21, '100/80-14 TT', NULL, 'M35459', 187414.00, 1, 8, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 220486.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 168841.00, 198636.00),
(173, 21, '100/80-14 TL', NULL, 'N26459', 317900.00, 1, 9, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 374000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 286396.00, 336937.00),
(174, 21, '100/80-17 TT', NULL, 'M35759', 245310.00, 1, 10, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 288600.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 221000.00, 260000.00),
(175, 21, '100/80-17 TL', NULL, 'N26759', 380800.00, 1, 11, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 448000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 343063.00, 403604.00),
(189, 48, 'H4 2525W P15D-25-1 (CB)', NULL, '62335CB', 21723.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 21723.00, NULL, '2026-12-10 09:57:30', 19570.00, 19570.00),
(190, 51, 'H4 3535W', NULL, '62337', 15435.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 15435.00, NULL, '2026-12-10 09:57:30', 13905.00, 13905.00),
(191, 49, 'H4 3535W ALS', NULL, '62337ALS', 53735.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 53735.00, NULL, '2026-12-10 09:57:30', 48410.00, 48410.00),
(192, 50, 'H4 3535W CB', NULL, '62337CB', 21723.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 21723.00, NULL, '2026-12-10 09:57:30', 19570.00, 19570.00),
(196, 12, '110/70-17', NULL, '2022004092018', 532950.00, 1, 0, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 627000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 480135.00, 564865.00),
(197, 12, '110/70-17', NULL, 'N48778', 459136.00, 0, 1, '2026-11-24 09:16:02', '2026-11-27 06:49:03', 459136.00, NULL, '2026-11-24 09:22:13', NULL, NULL),
(199, 12, '130/70-17', NULL, '2022204092016', 657899.00, 1, 2, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 774000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 592702.00, 697297.00),
(200, 12, '130/70-17', NULL, 'N49778', 580227.00, 0, 4, '2026-11-24 09:16:02', '2026-11-27 06:49:03', 580227.00, NULL, '2026-11-24 09:22:13', NULL, NULL),
(202, 20, '90/80-17 TL', NULL, '2021504066017', 317050.00, 1, 2, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 373000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 285631.00, 336036.00),
(203, 20, '90/80-17 TT', NULL, 'M46766', 279650.00, 1, 3, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 329000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 251937.00, 296396.00),
(205, 20, '80/90-14 TT', NULL, 'M35466', 187850.00, 1, 4, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 221000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 169234.00, 199099.00),
(206, 20, '80/90-14 TL', NULL, 'N45466', 247350.00, 1, 5, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 291000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 222838.00, 262162.00),
(207, 20, '90/90-14 TT', NULL, 'M36466', 230349.00, 1, 6, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 271000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 207522.00, 244144.00),
(208, 20, '90/90-14 TL', NULL, 'N46466', 279650.00, 1, 7, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 329000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 251937.00, 296396.00),
(210, 20, '70/90-17 TT', NULL, 'M44766', 193799.00, 1, 9, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 228000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 174594.00, 205405.00),
(211, 20, '70/90-17 TL', NULL, 'N44766', 221850.00, 1, 10, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 261000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 199865.00, 235135.00),
(212, 20, '80/90-17 TT', NULL, 'M45766', 231200.00, 1, 11, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 272000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 208288.00, 245045.00),
(213, 20, '80/90-17 TL', NULL, 'N45766', 266901.00, 1, 12, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 314000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 240451.00, 282883.00),
(242, 14, '120/70-13 TL', NULL, '2022106090011', 367000.00, 0, 2, '2026-11-24 09:16:02', '2026-11-27 06:49:03', 367000.00, NULL, '2026-11-24 09:22:13', NULL, NULL),
(243, 14, '120/70-13', NULL, 'N49376', 270184.00, 1, 4, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 317864.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 243409.00, 286364.00),
(245, 14, '140/60-13 TL', NULL, '2022706090015', 465000.00, 0, 5, '2026-11-24 09:16:02', '2026-11-27 06:49:03', 465000.00, NULL, '2026-11-24 09:22:13', NULL, NULL),
(246, 14, '140/60-13', NULL, 'N51376', 347380.00, 1, 7, '2026-11-24 09:16:02', '2026-12-10 09:57:30', 408682.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 312955.00, 368182.00),
(426, 42, '8035BC 56W 13.5VP15D-25-120XBLI14FOSRAM', NULL, 'AM488220055', 107000.00, 1, 0, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 107000.00, NULL, '2026-12-10 09:57:30', 96396.00, 96396.00),
(429, 45, '9012CLC 55W 12V PX22D 10X10X1 2F OSRAM', NULL, 'AM3918300JG', 49439.00, 1, 0, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 49439.00, NULL, '2026-12-10 09:57:30', 44540.00, 44540.00),
(482, 18, '90/90-17', NULL, '2021104075013', 317050.00, 1, 0, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 373000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 285631.00, 336036.00),
(523, 11, '90/80-14', NULL, '2021503095018', 338300.00, 1, 2, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 398000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 304775.00, 358559.00),
(525, 11, '120/70-14', NULL, '2022103095019', 436050.00, 1, 4, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 513000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 392838.00, 462162.00),
(530, 52, 'N6835BC 44W13.5VP15D-25-120XBLI14FNEOLX', NULL, 'AM5051900DC', 44000.00, 1, 0, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 44000.00, NULL, '2026-12-10 09:57:30', 39640.00, 39640.00),
(531, 35, 'OHS70', NULL, 'AM497760055', 42800.00, 1, 0, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 42800.00, NULL, '2026-12-10 09:57:30', 38559.00, 38559.00),
(532, 20, '70/90-14 TL', NULL, '2020903066017', 197200.00, 1, 0, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 232000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 177658.00, 209009.00),
(551, 23, '100/90-12', NULL, '2021202056013', 270299.00, 1, 2, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 317999.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 243513.00, 286486.00),
(555, 23, '110/90-12', NULL, '2023002056019', 313649.00, 1, 6, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 369000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 282567.00, 332432.00),
(556, 23, '130/80-12', NULL, '2023302056016', 369750.00, 1, 7, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 435000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 333108.00, 391892.00),
(573, 14, '110/70-12', NULL, '2022002090016', 370600.00, 1, 1, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 436000.00, 'Diskon khusus produk', '2026-12-10 09:57:30', 333874.00, 392793.00),
(584, 10, '110/70-13', NULL, '2022006097011', 363800.00, 1, 1, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 428000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 327748.00, 385586.00),
(585, 10, '130/70-13', NULL, '2022206097019', 461550.00, 1, 2, '2026-11-27 06:49:03', '2026-12-10 09:57:30', 543000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 415811.00, 489189.00),
(796, 26, '60/80-17', NULL, 'M43782', 293250.00, 0, 1, '2026-12-10 03:17:21', '2026-12-10 07:07:21', 345000.00, 'Promo seluruh Ban FDR', '2026-12-10 03:17:21', 264189.00, 310811.00),
(898, 23, '80/80-14 EST', NULL, 'N45456', 210800.00, 1, 14, '2026-12-10 03:17:21', '2026-12-10 09:57:30', 248000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 189910.00, 223423.00),
(1967, 9, '110/70-14', NULL, '2022003102015', 403750.00, 1, 0, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 475000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 363739.00, 427928.00),
(1968, 9, '110/70-13', NULL, '2022006102012', 356149.00, 1, 1, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 418999.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 320855.00, 377477.00),
(1969, 9, '120/70-13', NULL, '2022106102011', 416500.00, 1, 2, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 490000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 375225.00, 441441.00),
(1970, 9, '130/70-13', NULL, '2022206102010', 494699.00, 1, 3, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 582000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 445675.00, 524324.00),
(1971, 9, '140/70-13', NULL, '2022306102019', 530400.00, 1, 4, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 624000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 477838.00, 562162.00),
(1972, 8, '120/70-15', NULL, '2022107103017', 663001.00, 1, 0, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 780000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 597298.00, 702703.00),
(1973, 8, '150/70-14', NULL, '2023403103015', 952000.00, 1, 1, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 1120000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 857658.00, 1009009.00),
(2081, 3, '120/70-14', NULL, '2022103052012', 476000.00, 1, 0, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 560001.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 428829.00, 504505.00),
(2082, 3, '100/80-14', NULL, '2121603052017', 418200.00, 1, 1, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 492000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 376757.00, 443243.00),
(2083, 3, '90/80-14', NULL, 'N34751', 351900.00, 1, 2, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 414000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 317027.00, 372973.00),
(2084, 3, '90/80-17', NULL, 'N34752', 446250.00, 1, 3, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 525000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 402027.00, 472973.00),
(2085, 4, '90/80-17', NULL, 'N34753', 446250.00, 1, 0, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 525000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 402027.00, 472973.00),
(2086, 5, '100/80-14', NULL, '2121603061019', 385900.00, 1, 0, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 454000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 347658.00, 409009.00),
(2087, 5, '90/80-14', NULL, 'N34461', 351900.00, 1, 1, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 414000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 317027.00, 372973.00),
(2088, 5, '90/80-17', NULL, 'N34761', 446250.00, 1, 2, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 525000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 402027.00, 472973.00),
(2089, 2, '90/80-17', NULL, 'N34772', 454750.00, 1, 0, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 535000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 409685.00, 481982.00),
(2110, 23, '90/80-14 EST', NULL, 'N46456', 246500.00, 1, 16, '2026-12-10 09:57:30', '2026-12-10 09:57:30', 290000.00, 'Promo seluruh Ban FDR', '2026-12-10 09:57:30', 222072.00, 261261.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_warehouses`
--

CREATE TABLE `spm_ecom_warehouses` (
  `whs_code` varchar(60) NOT NULL,
  `whs_name` varchar(190) NOT NULL,
  `is_sellable` tinyint(1) NOT NULL DEFAULT 0,
  `priority` int(11) NOT NULL DEFAULT 10,
  `last_synced_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_ecom_webhook_events`
--

CREATE TABLE `spm_ecom_webhook_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `event_key` char(64) NOT NULL,
  `event_type` varchar(100) NOT NULL,
  `reference_id` varchar(80) DEFAULT NULL,
  `payload` mediumtext NOT NULL,
  `processed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_marketplace_bundles`
--

CREATE TABLE `spm_marketplace_bundles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bundle_code` varchar(40) NOT NULL,
  `title` varchar(190) NOT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `button_text` varchar(80) NOT NULL DEFAULT 'Belanja Paket',
  `discount_type` enum('percent','fixed') NOT NULL DEFAULT 'percent',
  `discount_value` decimal(18,2) NOT NULL DEFAULT 0.00,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_marketplace_bundles`
--

INSERT INTO `spm_marketplace_bundles` (`id`, `bundle_code`, `title`, `subtitle`, `description`, `image`, `button_text`, `discount_type`, `discount_value`, `is_active`, `starts_at`, `ends_at`, `sort_order`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'SCOOPY-OSRAM', 'Paket Touring Scoopy', 'Bundling', NULL, NULL, 'Belanja Paket', 'percent', 50.00, 1, '2026-12-03 11:59:00', '2026-12-04 11:58:00', 0, 2, '2026-12-03 04:59:57', '2026-12-03 04:59:57'),
(2, 'DEMO-P24-CITYGO-OSRAM', '[DEMO] Paket Hemat City Go + OSRAM', 'Contoh paket bundling untuk pratinjau etalase dan tombol Shop Now.', 'Data demo Phase 24. Komposisi menggunakan varian katalog yang tersedia; harga final tetap divalidasi saat checkout.', 'uploads/banners/6a27d92d35c55-copy_20261119135118_a2fb5f4a.jpg', 'Shop Now', 'percent', 10.00, 1, NULL, NULL, -1000, NULL, '2026-12-03 06:05:34', '2026-12-03 06:05:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_marketplace_bundle_items`
--

CREATE TABLE `spm_marketplace_bundle_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bundle_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_marketplace_bundle_items`
--

INSERT INTO `spm_marketplace_bundle_items` (`id`, `bundle_id`, `product_id`, `variant_id`, `quantity`, `sort_order`, `created_at`) VALUES
(1, 1, 30, 92, 1, 0, '2026-12-03 04:59:57'),
(2, 1, 13, 15, 1, 1, '2026-12-03 04:59:58'),
(3, 1, 13, 16, 1, 2, '2026-12-03 04:59:58'),
(4, 2, 13, 15, 1, 1, '2026-12-03 06:05:34'),
(5, 2, 13, 16, 1, 2, '2026-12-03 06:05:34'),
(6, 2, 32, 94, 1, 3, '2026-12-03 06:05:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_marketplace_collections`
--

CREATE TABLE `spm_marketplace_collections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(190) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `collection_type` varchar(40) NOT NULL DEFAULT 'manual',
  `pattern_filter` varchar(120) DEFAULT NULL,
  `ring_filter` varchar(40) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_marketplace_collections`
--

INSERT INTO `spm_marketplace_collections` (`id`, `title`, `slug`, `subtitle`, `description`, `image`, `collection_type`, `pattern_filter`, `ring_filter`, `is_featured`, `is_active`, `sort_order`, `starts_at`, `ends_at`, `created_by`, `created_at`, `updated_at`) VALUES
(1, '[DEMO] Genzi Ring 14', 'demo-phase24-genzi-ring-14', 'Contoh etalase dinamis berdasarkan pattern dan ring.', 'Etalase demo otomatis mengambil varian Genzi Ring 14 yang aktif di katalog.', 'uploads/banners/4.png', 'pattern_ring', 'Genzi', '14', 1, 1, -1000, NULL, NULL, NULL, '2026-12-03 06:05:34', '2026-12-03 06:05:34'),
(2, '[DEMO] Velogrip Ring 12', 'demo-phase24-velogrip-ring-12', 'Contoh etalase Velogrip berdasarkan ring.', 'Etalase demo untuk memperlihatkan filter pattern + ring.', 'uploads/banners/4.png', 'pattern_ring', 'Velogrip', '12', 1, 1, -990, NULL, NULL, NULL, '2026-12-03 06:05:34', '2026-12-03 06:05:34'),
(3, '[DEMO] Pilihan Ban Harian', 'demo-phase24-pilihan-harian', 'Contoh etalase yang diisi manual oleh Seller Center.', 'Berisi beberapa produk FDR aktif untuk menunjukkan layout koleksi pilihan.', 'uploads/banners/2.png', 'manual', NULL, NULL, 1, 1, -980, NULL, NULL, NULL, '2026-12-03 06:05:34', '2026-12-03 06:05:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_marketplace_collection_items`
--

CREATE TABLE `spm_marketplace_collection_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `collection_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_marketplace_collection_items`
--

INSERT INTO `spm_marketplace_collection_items` (`id`, `collection_id`, `product_id`, `variant_id`, `sort_order`, `created_at`) VALUES
(1, 3, 13, NULL, 1, '2026-12-03 06:05:34'),
(2, 3, 16, NULL, 2, '2026-12-03 06:05:34'),
(3, 3, 21, NULL, 3, '2026-12-03 06:05:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_marketplace_flash_sales`
--

CREATE TABLE `spm_marketplace_flash_sales` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(190) NOT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `banner_image` varchar(255) DEFAULT NULL,
  `starts_at` datetime NOT NULL,
  `ends_at` datetime NOT NULL,
  `discount_type` enum('percent','fixed') NOT NULL DEFAULT 'percent',
  `discount_value` decimal(18,2) NOT NULL DEFAULT 0.00,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_marketplace_flash_sales`
--

INSERT INTO `spm_marketplace_flash_sales` (`id`, `title`, `subtitle`, `banner_image`, `starts_at`, `ends_at`, `discount_type`, `discount_value`, `is_active`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Flas sale ring 14', 'ring 14 diskon 50%', NULL, '2026-12-03 12:00:00', '2026-12-04 12:00:00', 'percent', 50.00, 1, 2, '2026-12-03 05:02:38', '2026-12-03 05:02:38'),
(2, '[DEMO] Flash Sale Genzi Ring 14', 'Contoh promo aktif 15% untuk melihat tampilan Flash Sale di homepage.', 'uploads/banners/4.png', '2026-12-03 11:05:34', '2026-12-17 13:05:34', 'percent', 15.00, 1, NULL, '2026-12-03 06:05:34', '2026-12-03 06:05:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_marketplace_flash_sale_items`
--

CREATE TABLE `spm_marketplace_flash_sale_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `flash_sale_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED NOT NULL,
  `quantity_limit` int(10) UNSIGNED DEFAULT NULL,
  `sold_quantity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_marketplace_flash_sale_items`
--

INSERT INTO `spm_marketplace_flash_sale_items` (`id`, `flash_sale_id`, `product_id`, `variant_id`, `quantity_limit`, `sold_quantity`, `sort_order`) VALUES
(1, 1, 22, 147, NULL, 0, 0),
(2, 1, 22, 24, NULL, 0, 1),
(3, 1, 21, 168, NULL, 0, 2),
(4, 1, 17, 44, NULL, 0, 3),
(5, 2, 21, 165, 25, 0, 1),
(6, 2, 21, 169, 25, 0, 2),
(7, 2, 21, 173, 25, 0, 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_marketplace_orders`
--

CREATE TABLE `spm_marketplace_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `central_order_number` varchar(60) NOT NULL,
  `affiliate_id` bigint(20) UNSIGNED DEFAULT NULL,
  `affiliate_code` varchar(20) DEFAULT NULL,
  `affiliate_click_id` bigint(20) UNSIGNED DEFAULT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `customer_name` varchar(180) DEFAULT NULL,
  `customer_email` varchar(190) DEFAULT NULL,
  `customer_phone` varchar(40) DEFAULT NULL,
  `order_status` varchar(40) NOT NULL DEFAULT 'awaiting_payment',
  `payment_status` varchar(40) NOT NULL DEFAULT 'pending',
  `shipping_status` varchar(100) DEFAULT NULL,
  `items_json` mediumtext DEFAULT NULL,
  `total_amount` decimal(18,2) NOT NULL DEFAULT 0.00,
  `commission_base` decimal(18,2) NOT NULL DEFAULT 0.00,
  `delivered_at` datetime DEFAULT NULL,
  `completion_due_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `completion_source` varchar(30) DEFAULT NULL,
  `return_closed_at` datetime DEFAULT NULL,
  `last_synced_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_marketplace_orders`
--

INSERT INTO `spm_marketplace_orders` (`id`, `central_order_number`, `affiliate_id`, `affiliate_code`, `affiliate_click_id`, `customer_id`, `customer_name`, `customer_email`, `customer_phone`, `order_status`, `payment_status`, `shipping_status`, `items_json`, `total_amount`, `commission_base`, `delivered_at`, `completion_due_at`, `completed_at`, `completion_source`, `return_closed_at`, `last_synced_at`, `created_at`, `updated_at`) VALUES
(1, 'SPM-20261210-316082', NULL, NULL, NULL, NULL, 'Tama', '', '6283844973128', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR VELOGRIP TL 100/90-12\",\"description\":\"100/90-12\",\"category\":\"sparepart\",\"value\":294100,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":357,\"is_test_price\":false,\"base_value\":311712,\"discount_amount\":46757,\"sap_unit_price_ex_vat\":264955,\"customer_price_incl_vat\":294100,\"customer_base_price_incl_vat\":346000,\"customer_discount_amount_incl_vat\":51900,\"vat_rate\":11,\"vat_amount_incl_vat\":29145,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 294100.00, 294100.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 02:25:50', '2026-12-10 02:25:04', '2026-12-10 02:25:50'),
(3, 'SPM-20261210-8B26B7', NULL, NULL, NULL, NULL, 'Rahma', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR CITY GO 100/90-12\",\"description\":\"100/90-12\",\"category\":\"sparepart\",\"value\":270299,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":562,\"is_test_price\":false,\"base_value\":286486,\"discount_amount\":42973,\"sap_unit_price_ex_vat\":243513,\"customer_price_incl_vat\":270299,\"customer_base_price_incl_vat\":317999,\"customer_discount_amount_incl_vat\":47700,\"vat_rate\":11,\"vat_amount_incl_vat\":26786,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 270299.00, 270299.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 03:34:38', '2026-12-10 03:33:30', '2026-12-10 03:34:38'),
(5, 'SPM-20261210-AC06AF', NULL, NULL, NULL, NULL, 'aldi', '', '6283849973128', 'awaiting_payment', 'pending', 'awaiting_cash_efo', '[{\"name\":\"Ban FDR FLEMINO 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":229500,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":558,\"is_test_price\":false,\"base_value\":243243,\"discount_amount\":36486,\"sap_unit_price_ex_vat\":206757,\"customer_price_incl_vat\":229500,\"customer_base_price_incl_vat\":270000,\"customer_discount_amount_incl_vat\":40500,\"vat_rate\":11,\"vat_amount_incl_vat\":22743,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 229500.00, 229500.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 03:49:58', '2026-12-10 03:49:58', '2026-12-10 03:49:58'),
(6, 'SPM-20261210-93CDDF', NULL, NULL, NULL, NULL, 'caca', '', '6283849973128', 'awaiting_payment', 'pending', 'awaiting_cash_efo', '[{\"name\":\"Ban FDR CITY GO 100/90-12\",\"description\":\"100/90-12\",\"category\":\"sparepart\",\"value\":254400,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":562,\"is_test_price\":false,\"base_value\":286486,\"discount_amount\":57297,\"sap_unit_price_ex_vat\":229189,\"customer_price_incl_vat\":254400,\"customer_base_price_incl_vat\":317999,\"customer_discount_amount_incl_vat\":63599,\"vat_rate\":11,\"vat_amount_incl_vat\":25211,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"gojek\",\"driver_discount_verification_id\":2,\"customer_segment\":\"umum\"}]', 254400.00, 254400.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 03:58:10', '2026-12-10 03:58:10', '2026-12-10 03:58:10'),
(7, 'SPM-20261210-1EE8D0', NULL, NULL, NULL, NULL, 'Dewo Wahyu', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO 100/80-14\",\"description\":\"100/80-14\",\"category\":\"sparepart\",\"value\":274550,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":545,\"is_test_price\":false,\"base_value\":290991,\"discount_amount\":43649,\"sap_unit_price_ex_vat\":247342,\"customer_price_incl_vat\":274550,\"customer_base_price_incl_vat\":323000,\"customer_discount_amount_incl_vat\":48450,\"vat_rate\":11,\"vat_amount_incl_vat\":27208,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 274550.00, 274550.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 06:26:25', '2026-12-10 06:19:52', '2026-12-10 06:26:25'),
(9, 'SPM-20261210-E26607', NULL, NULL, NULL, NULL, 'Wahyu', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR FLEMMO PRO TL 80/90-17\",\"description\":\"80/90-17\",\"category\":\"sparepart\",\"value\":266901,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":555,\"is_test_price\":false,\"base_value\":282883,\"discount_amount\":42432,\"sap_unit_price_ex_vat\":240451,\"customer_price_incl_vat\":266901,\"customer_base_price_incl_vat\":314000,\"customer_discount_amount_incl_vat\":47099,\"vat_rate\":11,\"vat_amount_incl_vat\":26450,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 266901.00, 266901.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 07:57:39', '2026-12-10 07:57:01', '2026-12-10 07:57:39'),
(11, 'SPM-20261210-4E458D', NULL, NULL, NULL, NULL, 'suripto', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR FLEMMO PRO TL 80/90-17\",\"description\":\"80/90-17\",\"category\":\"sparepart\",\"value\":266901,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":555,\"is_test_price\":false,\"base_value\":282883,\"discount_amount\":42432,\"sap_unit_price_ex_vat\":240451,\"customer_price_incl_vat\":266901,\"customer_base_price_incl_vat\":314000,\"customer_discount_amount_incl_vat\":47099,\"vat_rate\":11,\"vat_amount_incl_vat\":26450,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 266901.00, 266901.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 08:08:14', '2026-12-10 08:07:19', '2026-12-10 08:08:14'),
(13, 'SPM-20261210-547DF1', NULL, NULL, NULL, NULL, 'sutrisna', '', '6285122458892', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPARTAX 70/90-17\",\"description\":\"70/90-17\",\"category\":\"sparepart\",\"value\":193799,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":458,\"is_test_price\":false,\"base_value\":205405,\"discount_amount\":30811,\"sap_unit_price_ex_vat\":174594,\"customer_price_incl_vat\":193799,\"customer_base_price_incl_vat\":228000,\"customer_discount_amount_incl_vat\":34201,\"vat_rate\":11,\"vat_amount_incl_vat\":19205,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 193799.00, 193799.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 08:32:06', '2026-12-10 08:31:08', '2026-12-10 08:32:06'),
(15, 'SPM-20261210-75849F', NULL, NULL, NULL, NULL, 'anita', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR FLEMINO 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":279650,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":558,\"is_test_price\":false,\"base_value\":296396,\"discount_amount\":44459,\"sap_unit_price_ex_vat\":251937,\"customer_price_incl_vat\":279650,\"customer_base_price_incl_vat\":329000,\"customer_discount_amount_incl_vat\":49350,\"vat_rate\":11,\"vat_amount_incl_vat\":27713,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 279650.00, 279650.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 09:00:17', '2026-12-10 08:59:45', '2026-12-10 09:00:17'),
(17, 'SPM-20261210-1E6639', NULL, NULL, NULL, NULL, 'Teguh', '', '6285100254207', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR GENZI PRO 80/80-17\",\"description\":\"80/80-17\",\"category\":\"sparepart\",\"value\":268600,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":509,\"is_test_price\":false,\"base_value\":284685,\"discount_amount\":42703,\"sap_unit_price_ex_vat\":241982,\"customer_price_incl_vat\":268600,\"customer_base_price_incl_vat\":316000,\"customer_discount_amount_incl_vat\":47400,\"vat_rate\":11,\"vat_amount_incl_vat\":26618,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 268600.00, 268600.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 09:05:32', '2026-12-10 09:05:09', '2026-12-10 09:05:32'),
(19, 'SPM-20261210-31BCA2', NULL, NULL, NULL, NULL, 'mizar', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR BLAZE MP ROAD 120/70-13\",\"description\":\"120/70-13\",\"category\":\"sparepart\",\"value\":416500,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":374,\"is_test_price\":false,\"base_value\":441441,\"discount_amount\":66216,\"sap_unit_price_ex_vat\":375225,\"customer_price_incl_vat\":416500,\"customer_base_price_incl_vat\":490000,\"customer_discount_amount_incl_vat\":73500,\"vat_rate\":11,\"vat_amount_incl_vat\":41275,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"},{\"name\":\"Ban FDR BLAZE MP ROAD 140/70-13\",\"description\":\"140/70-13\",\"category\":\"sparepart\",\"value\":530400,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":383,\"is_test_price\":false,\"base_value\":562162,\"discount_amount\":84324,\"sap_unit_price_ex_vat\":477838,\"customer_price_incl_vat\":530400,\"customer_base_price_incl_vat\":624000,\"customer_discount_amount_incl_vat\":93600,\"vat_rate\":11,\"vat_amount_incl_vat\":52562,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 946900.00, 946900.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 11:13:40', '2026-12-10 11:12:48', '2026-12-10 11:13:40'),
(21, 'SPM-20261210-4F97A5', NULL, NULL, NULL, NULL, 'uji', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR MAXTREME TL 110/70-17\",\"description\":\"110/70-17\",\"category\":\"sparepart\",\"value\":532950,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":366,\"is_test_price\":false,\"base_value\":564865,\"discount_amount\":84730,\"sap_unit_price_ex_vat\":480135,\"customer_price_incl_vat\":532950,\"customer_base_price_incl_vat\":627000,\"customer_discount_amount_incl_vat\":94050,\"vat_rate\":11,\"vat_amount_incl_vat\":52815,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 532950.00, 532950.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 11:19:29', '2026-12-10 11:19:09', '2026-12-10 11:19:29'),
(23, 'SPM-20261210-178718', NULL, NULL, NULL, NULL, 'rendi', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO 90/80-14\",\"description\":\"90/80-14\",\"category\":\"sparepart\",\"value\":278801,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":533,\"is_test_price\":false,\"base_value\":295496,\"discount_amount\":44324,\"sap_unit_price_ex_vat\":251172,\"customer_price_incl_vat\":278801,\"customer_base_price_incl_vat\":328001,\"customer_discount_amount_incl_vat\":49200,\"vat_rate\":11,\"vat_amount_incl_vat\":27629,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 278801.00, 278801.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 11:26:27', '2026-12-10 11:26:12', '2026-12-10 11:26:27'),
(25, 'SPM-20261210-3D6294', NULL, NULL, NULL, NULL, 'iwan', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT MP-27 90/80-14\",\"description\":\"90/80-14\",\"category\":\"sparepart\",\"value\":393300,\"quantity\":2,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":538,\"is_test_price\":false,\"base_value\":372973,\"discount_amount\":18649,\"sap_unit_price_ex_vat\":354324,\"customer_price_incl_vat\":393300,\"customer_base_price_incl_vat\":414000,\"customer_discount_amount_incl_vat\":20700,\"vat_rate\":11,\"vat_amount_incl_vat\":38976,\"discount_type\":\"percent\",\"discount_value\":5,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Champion 5%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 786600.00, 786600.00, NULL, NULL, NULL, NULL, NULL, '2026-12-10 11:34:54', '2026-12-10 11:34:23', '2026-12-10 11:34:54'),
(27, 'SPM-20261211-DC4621', NULL, NULL, NULL, NULL, 'Mega', '', '6281220556627', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO TL 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":280499,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":352,\"is_test_price\":false,\"base_value\":297297,\"discount_amount\":44595,\"sap_unit_price_ex_vat\":252702,\"customer_price_incl_vat\":280499,\"customer_base_price_incl_vat\":330000,\"customer_discount_amount_incl_vat\":49501,\"vat_rate\":11,\"vat_amount_incl_vat\":27797,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 280499.00, 280499.00, NULL, NULL, NULL, NULL, NULL, '2026-12-11 01:57:27', '2026-12-11 01:57:07', '2026-12-11 01:57:27'),
(29, 'SPM-20261211-098688', NULL, NULL, NULL, NULL, 'Lukas', '', '6281322338823', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT ZEVO 110/70-12\",\"description\":\"110/70-12\",\"category\":\"sparepart\",\"value\":370600,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":364,\"is_test_price\":false,\"base_value\":392793,\"discount_amount\":58919,\"sap_unit_price_ex_vat\":333874,\"customer_price_incl_vat\":370600,\"customer_base_price_incl_vat\":436000,\"customer_discount_amount_incl_vat\":65400,\"vat_rate\":11,\"vat_amount_incl_vat\":36726,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 370600.00, 370600.00, NULL, NULL, NULL, NULL, NULL, '2026-12-11 02:16:44', '2026-12-11 02:16:29', '2026-12-11 02:16:44'),
(31, 'SPM-20261211-9C1D5E', NULL, NULL, NULL, NULL, 'Dani Reza', '', '6282144775600', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR CITY GO 110/90-12\",\"description\":\"110/90-12\",\"category\":\"sparepart\",\"value\":295200,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":565,\"is_test_price\":false,\"base_value\":332432,\"discount_amount\":66486,\"sap_unit_price_ex_vat\":265946,\"customer_price_incl_vat\":295200,\"customer_base_price_incl_vat\":369000,\"customer_discount_amount_incl_vat\":73800,\"vat_rate\":11,\"vat_amount_incl_vat\":29254,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"grab\",\"driver_discount_verification_id\":3,\"customer_segment\":\"umum\"}]', 295200.00, 295200.00, NULL, NULL, NULL, NULL, NULL, '2026-12-11 09:07:33', '2026-12-11 09:06:33', '2026-12-11 09:07:33'),
(33, 'SPM-20261211-1EDFD3', NULL, NULL, NULL, NULL, 'Adiba', '', '6285179924954', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR FLEMMO 70/90-17\",\"description\":\"70/90-17\",\"category\":\"sparepart\",\"value\":193799,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":456,\"is_test_price\":false,\"base_value\":205405,\"discount_amount\":30811,\"sap_unit_price_ex_vat\":174594,\"customer_price_incl_vat\":193799,\"customer_base_price_incl_vat\":228000,\"customer_discount_amount_incl_vat\":34201,\"vat_rate\":11,\"vat_amount_incl_vat\":19205,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"},{\"name\":\"Ban FDR FLEMMO 80/90-17\",\"description\":\"80/90-17\",\"category\":\"sparepart\",\"value\":231200,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":467,\"is_test_price\":false,\"base_value\":245045,\"discount_amount\":36757,\"sap_unit_price_ex_vat\":208288,\"customer_price_incl_vat\":231200,\"customer_base_price_incl_vat\":272000,\"customer_discount_amount_incl_vat\":40800,\"vat_rate\":11,\"vat_amount_incl_vat\":22912,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 424999.00, 424999.00, NULL, NULL, NULL, NULL, NULL, '2026-12-11 09:14:13', '2026-12-11 09:13:55', '2026-12-11 09:14:13'),
(35, 'SPM-20261212-48D678', NULL, NULL, NULL, NULL, 'Ikhsan', '', '6281224390484', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO 80/80-14\",\"description\":\"80/80-14\",\"category\":\"sparepart\",\"value\":222400,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":531,\"is_test_price\":false,\"base_value\":250450,\"discount_amount\":50090,\"sap_unit_price_ex_vat\":200360,\"customer_price_incl_vat\":222400,\"customer_base_price_incl_vat\":278000,\"customer_discount_amount_incl_vat\":55600,\"vat_rate\":11,\"vat_amount_incl_vat\":22040,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"grab\",\"driver_discount_verification_id\":7,\"customer_segment\":\"umum\"},{\"name\":\"Ban FDR SPORT XR EVO 90/80-14\",\"description\":\"90/80-14\",\"category\":\"sparepart\",\"value\":262401,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":533,\"is_test_price\":false,\"base_value\":295496,\"discount_amount\":59099,\"sap_unit_price_ex_vat\":236397,\"customer_price_incl_vat\":262401,\"customer_base_price_incl_vat\":328001,\"customer_discount_amount_incl_vat\":65600,\"vat_rate\":11,\"vat_amount_incl_vat\":26004,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"grab\",\"driver_discount_verification_id\":7,\"customer_segment\":\"umum\"}]', 484801.00, 484801.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 01:53:15', '2026-12-12 01:52:37', '2026-12-12 01:53:15'),
(37, 'SPM-20261212-48A8A9', NULL, NULL, NULL, NULL, 'yendi', '', '6289675481656', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR FLEMINO 80/90-14\",\"description\":\"80/90-14\",\"category\":\"sparepart\",\"value\":247350,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":552,\"is_test_price\":false,\"base_value\":262162,\"discount_amount\":39324,\"sap_unit_price_ex_vat\":222838,\"customer_price_incl_vat\":247350,\"customer_base_price_incl_vat\":291000,\"customer_discount_amount_incl_vat\":43650,\"vat_rate\":11,\"vat_amount_incl_vat\":24512,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 247350.00, 247350.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 11:07:18', '2026-12-12 04:43:20', '2026-12-12 11:07:18'),
(39, 'SPM-20261212-60CC60', NULL, NULL, NULL, NULL, 'Muhammad Zakaria', '', '6282315080736', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPARTAX TL 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":263200,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":557,\"is_test_price\":false,\"base_value\":296396,\"discount_amount\":59279,\"sap_unit_price_ex_vat\":237117,\"customer_price_incl_vat\":263200,\"customer_base_price_incl_vat\":329000,\"customer_discount_amount_incl_vat\":65800,\"vat_rate\":11,\"vat_amount_incl_vat\":26083,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"indrive\",\"driver_discount_verification_id\":8,\"customer_segment\":\"umum\"}]', 263200.00, 263200.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 11:15:28', '2026-12-12 11:15:16', '2026-12-12 11:15:28'),
(41, 'SPM-20261212-E44C49', NULL, NULL, NULL, NULL, 'fajar', '', '6282117999721', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR BLAZE MP ROAD 140/70-13\",\"description\":\"140/70-13\",\"category\":\"sparepart\",\"value\":530400,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":383,\"is_test_price\":false,\"base_value\":562162,\"discount_amount\":84324,\"sap_unit_price_ex_vat\":477838,\"customer_price_incl_vat\":530400,\"customer_base_price_incl_vat\":624000,\"customer_discount_amount_incl_vat\":93600,\"vat_rate\":11,\"vat_amount_incl_vat\":52562,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 530400.00, 530400.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 11:19:51', '2026-12-12 11:19:40', '2026-12-12 11:19:51'),
(43, 'SPM-20261212-A99D25', NULL, NULL, NULL, NULL, 'yayan', '', '628122136883', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR FLEMMO 80/90-17\",\"description\":\"80/90-17\",\"category\":\"sparepart\",\"value\":231200,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":467,\"is_test_price\":false,\"base_value\":245045,\"discount_amount\":36757,\"sap_unit_price_ex_vat\":208288,\"customer_price_incl_vat\":231200,\"customer_base_price_incl_vat\":272000,\"customer_discount_amount_incl_vat\":40800,\"vat_rate\":11,\"vat_amount_incl_vat\":22912,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 231200.00, 231200.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 11:24:07', '2026-12-12 11:23:58', '2026-12-12 11:24:07'),
(45, 'SPM-20261212-AE66DB', NULL, NULL, NULL, NULL, 'Sapta', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR FLEMINO 80/90-14\",\"description\":\"80/90-14\",\"category\":\"sparepart\",\"value\":247350,\"quantity\":2,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":552,\"is_test_price\":false,\"base_value\":262162,\"discount_amount\":39324,\"sap_unit_price_ex_vat\":222838,\"customer_price_incl_vat\":247350,\"customer_base_price_incl_vat\":291000,\"customer_discount_amount_incl_vat\":43650,\"vat_rate\":11,\"vat_amount_incl_vat\":24512,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 494700.00, 494700.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 11:29:33', '2026-12-12 11:29:22', '2026-12-12 11:29:33'),
(47, 'SPM-20261212-3E4E83', NULL, NULL, NULL, NULL, 'wiwi', '', '6289527817240', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO TL 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":264000,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":352,\"is_test_price\":false,\"base_value\":297297,\"discount_amount\":59459,\"sap_unit_price_ex_vat\":237838,\"customer_price_incl_vat\":264000,\"customer_base_price_incl_vat\":330000,\"customer_discount_amount_incl_vat\":66000,\"vat_rate\":11,\"vat_amount_incl_vat\":26162,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"gojek\",\"driver_discount_verification_id\":9,\"customer_segment\":\"umum\"}]', 264000.00, 264000.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 11:36:20', '2026-12-12 11:36:08', '2026-12-12 11:36:20'),
(49, 'SPM-20261212-915A71', NULL, NULL, NULL, NULL, 'Renaldi', '', '6285624208925', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO TL 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":280499,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":352,\"is_test_price\":false,\"base_value\":297297,\"discount_amount\":44595,\"sap_unit_price_ex_vat\":252702,\"customer_price_incl_vat\":280499,\"customer_base_price_incl_vat\":330000,\"customer_discount_amount_incl_vat\":49501,\"vat_rate\":11,\"vat_amount_incl_vat\":27797,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 280499.00, 280499.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 11:40:47', '2026-12-12 11:40:38', '2026-12-12 11:40:47'),
(51, 'SPM-20261212-C93698', NULL, NULL, NULL, NULL, 'Diki Prasetyo', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR GENZI PRO 90/80-17\",\"description\":\"90/80-17\",\"category\":\"sparepart\",\"value\":324699,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":519,\"is_test_price\":false,\"base_value\":344144,\"discount_amount\":51622,\"sap_unit_price_ex_vat\":292522,\"customer_price_incl_vat\":324699,\"customer_base_price_incl_vat\":382000,\"customer_discount_amount_incl_vat\":57301,\"vat_rate\":11,\"vat_amount_incl_vat\":32177,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 324699.00, 324699.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 11:45:48', '2026-12-12 11:45:37', '2026-12-12 11:45:48'),
(53, 'SPM-20261212-49F5E2', NULL, NULL, NULL, NULL, 'aris', '', '6285320608449', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO TL 110/90-12\",\"description\":\"110/90-12\",\"category\":\"sparepart\",\"value\":295200,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":385,\"is_test_price\":false,\"base_value\":332432,\"discount_amount\":66486,\"sap_unit_price_ex_vat\":265946,\"customer_price_incl_vat\":295200,\"customer_base_price_incl_vat\":369000,\"customer_discount_amount_incl_vat\":73800,\"vat_rate\":11,\"vat_amount_incl_vat\":29254,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"maxim\",\"driver_discount_verification_id\":10,\"customer_segment\":\"umum\"}]', 295200.00, 295200.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 11:50:57', '2026-12-12 11:50:46', '2026-12-12 11:50:57'),
(55, 'SPM-20261212-8870F7', NULL, NULL, NULL, NULL, 'agus', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO TL 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":280499,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":352,\"is_test_price\":false,\"base_value\":297297,\"discount_amount\":44595,\"sap_unit_price_ex_vat\":252702,\"customer_price_incl_vat\":280499,\"customer_base_price_incl_vat\":330000,\"customer_discount_amount_incl_vat\":49501,\"vat_rate\":11,\"vat_amount_incl_vat\":27797,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 280499.00, 280499.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 11:57:40', '2026-12-12 11:57:27', '2026-12-12 11:57:40'),
(57, 'SPM-20261212-82BA39', NULL, NULL, NULL, NULL, 'alfa', '', '6285221461783', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR GENZI PRO 90/80-14\",\"description\":\"90/80-14\",\"category\":\"sparepart\",\"value\":277951,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":514,\"is_test_price\":false,\"base_value\":294595,\"discount_amount\":44189,\"sap_unit_price_ex_vat\":250406,\"customer_price_incl_vat\":277951,\"customer_base_price_incl_vat\":327000,\"customer_discount_amount_incl_vat\":49049,\"vat_rate\":11,\"vat_amount_incl_vat\":27545,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 277951.00, 277951.00, NULL, NULL, NULL, NULL, NULL, '2026-12-12 12:44:18', '2026-12-12 12:43:44', '2026-12-12 12:44:18'),
(59, 'SPM-20261213-33CDB3', NULL, NULL, NULL, NULL, 'Muhammad Rivan', '', '6281322105171', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO TL 110/90-12\",\"description\":\"110/90-12\",\"category\":\"sparepart\",\"value\":313649,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":385,\"is_test_price\":false,\"base_value\":332432,\"discount_amount\":49865,\"sap_unit_price_ex_vat\":282567,\"customer_price_incl_vat\":313649,\"customer_base_price_incl_vat\":369000,\"customer_discount_amount_incl_vat\":55351,\"vat_rate\":11,\"vat_amount_incl_vat\":31082,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 313649.00, 313649.00, NULL, NULL, NULL, NULL, NULL, '2026-12-13 05:35:13', '2026-12-13 05:34:42', '2026-12-13 05:35:13'),
(61, 'SPM-20261213-85443B', NULL, NULL, NULL, NULL, 'Tatang', '', '6282144843311', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR FLEMMO PRO TL 80/90-17\",\"description\":\"80/90-17\",\"category\":\"sparepart\",\"value\":251200,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":555,\"is_test_price\":false,\"base_value\":282883,\"discount_amount\":56577,\"sap_unit_price_ex_vat\":226306,\"customer_price_incl_vat\":251200,\"customer_base_price_incl_vat\":314000,\"customer_discount_amount_incl_vat\":62800,\"vat_rate\":11,\"vat_amount_incl_vat\":24894,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"indrive\",\"driver_discount_verification_id\":11,\"customer_segment\":\"umum\"}]', 251200.00, 251200.00, NULL, NULL, NULL, NULL, NULL, '2026-12-13 05:40:22', '2026-12-13 05:40:12', '2026-12-13 05:40:22'),
(63, 'SPM-20261213-990010', NULL, NULL, NULL, NULL, 'Cecep', '', '6283808704546', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO 90/80-14\",\"description\":\"90/80-14\",\"category\":\"sparepart\",\"value\":278801,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":533,\"is_test_price\":false,\"base_value\":295496,\"discount_amount\":44324,\"sap_unit_price_ex_vat\":251172,\"customer_price_incl_vat\":278801,\"customer_base_price_incl_vat\":328001,\"customer_discount_amount_incl_vat\":49200,\"vat_rate\":11,\"vat_amount_incl_vat\":27629,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 278801.00, 278801.00, NULL, NULL, NULL, NULL, NULL, '2026-12-13 07:20:27', '2026-12-13 07:19:53', '2026-12-13 07:20:27'),
(65, 'SPM-20261214-FC2C74', NULL, NULL, NULL, NULL, 'Herdian', '', '6288971035426', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR VELOGRIP TL 100/90-12\",\"description\":\"100/90-12\",\"category\":\"sparepart\",\"value\":294100,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":357,\"is_test_price\":false,\"base_value\":311712,\"discount_amount\":46757,\"sap_unit_price_ex_vat\":264955,\"customer_price_incl_vat\":294100,\"customer_base_price_incl_vat\":346000,\"customer_discount_amount_incl_vat\":51900,\"vat_rate\":11,\"vat_amount_incl_vat\":29145,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 294100.00, 294100.00, NULL, NULL, NULL, NULL, NULL, '2026-12-14 02:33:18', '2026-12-14 02:32:23', '2026-12-14 02:33:18'),
(67, 'SPM-20261214-401BEB', NULL, NULL, NULL, NULL, 'Hadi', '', '62895343543049', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR VELOGRIP TL 130/70-13\",\"description\":\"130/70-13\",\"category\":\"sparepart\",\"value\":461550,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":379,\"is_test_price\":false,\"base_value\":489189,\"discount_amount\":73378,\"sap_unit_price_ex_vat\":415811,\"customer_price_incl_vat\":461550,\"customer_base_price_incl_vat\":543000,\"customer_discount_amount_incl_vat\":81450,\"vat_rate\":11,\"vat_amount_incl_vat\":45739,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 461550.00, 461550.00, NULL, NULL, NULL, NULL, NULL, '2026-12-14 06:30:34', '2026-12-14 06:30:21', '2026-12-14 06:30:34'),
(69, 'SPM-20261214-050A98', NULL, NULL, NULL, NULL, 'menman', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR GENZI TL 80/80-17\",\"description\":\"80/80-17\",\"category\":\"sparepart\",\"value\":268600,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":507,\"is_test_price\":false,\"base_value\":284685,\"discount_amount\":42703,\"sap_unit_price_ex_vat\":241982,\"customer_price_incl_vat\":268600,\"customer_base_price_incl_vat\":316000,\"customer_discount_amount_incl_vat\":47400,\"vat_rate\":11,\"vat_amount_incl_vat\":26618,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 268600.00, 268600.00, NULL, NULL, NULL, NULL, NULL, '2026-12-14 06:35:37', '2026-12-14 06:35:24', '2026-12-14 06:35:37'),
(71, 'SPM-20261214-671CE1', NULL, NULL, NULL, NULL, 'Candra', '', '6289650886682', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO TL 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":280499,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":352,\"is_test_price\":false,\"base_value\":297297,\"discount_amount\":44595,\"sap_unit_price_ex_vat\":252702,\"customer_price_incl_vat\":280499,\"customer_base_price_incl_vat\":330000,\"customer_discount_amount_incl_vat\":49501,\"vat_rate\":11,\"vat_amount_incl_vat\":27797,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 280499.00, 280499.00, NULL, NULL, NULL, NULL, NULL, '2026-12-14 07:03:43', '2026-12-14 07:03:19', '2026-12-14 07:03:43'),
(73, 'SPM-20261214-9252DD', NULL, NULL, NULL, NULL, 'Suwendi', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPARTAX TL 70/90-14\",\"description\":\"70/90-14\",\"category\":\"sparepart\",\"value\":197200,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":348,\"is_test_price\":false,\"base_value\":209009,\"discount_amount\":31351,\"sap_unit_price_ex_vat\":177658,\"customer_price_incl_vat\":197200,\"customer_base_price_incl_vat\":232000,\"customer_discount_amount_incl_vat\":34800,\"vat_rate\":11,\"vat_amount_incl_vat\":19542,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 197200.00, 197200.00, NULL, NULL, NULL, NULL, NULL, '2026-12-14 08:30:14', '2026-12-14 08:29:57', '2026-12-14 08:30:14'),
(75, 'SPM-20261214-D6647C', NULL, NULL, NULL, NULL, 'Gunawan', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT MP-76 100/80-14\",\"description\":\"100/80-14\",\"category\":\"sparepart\",\"value\":431300,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":390,\"is_test_price\":false,\"base_value\":409009,\"discount_amount\":20450,\"sap_unit_price_ex_vat\":388559,\"customer_price_incl_vat\":431300,\"customer_base_price_incl_vat\":454000,\"customer_discount_amount_incl_vat\":22700,\"vat_rate\":11,\"vat_amount_incl_vat\":42741,\"discount_type\":\"percent\",\"discount_value\":5,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Champion 5%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 431300.00, 431300.00, NULL, NULL, NULL, NULL, NULL, '2026-12-14 08:47:56', '2026-12-14 08:47:46', '2026-12-14 08:47:56'),
(77, 'SPM-20261214-EEF28A', NULL, NULL, NULL, NULL, 'Derry', '', '62895380686789', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO TL 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":280499,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":352,\"is_test_price\":false,\"base_value\":297297,\"discount_amount\":44595,\"sap_unit_price_ex_vat\":252702,\"customer_price_incl_vat\":280499,\"customer_base_price_incl_vat\":330000,\"customer_discount_amount_incl_vat\":49501,\"vat_rate\":11,\"vat_amount_incl_vat\":27797,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 280499.00, 280499.00, NULL, NULL, NULL, NULL, NULL, '2026-12-14 09:42:39', '2026-12-14 09:42:25', '2026-12-14 09:42:39'),
(79, 'SPM-20261214-E4EAB5', NULL, NULL, NULL, NULL, 'Yadly', '', '6289605501055', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO 110/70-17\",\"description\":\"110/70-17\",\"category\":\"sparepart\",\"value\":447100,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":560,\"is_test_price\":false,\"base_value\":473874,\"discount_amount\":71081,\"sap_unit_price_ex_vat\":402793,\"customer_price_incl_vat\":447100,\"customer_base_price_incl_vat\":526000,\"customer_discount_amount_incl_vat\":78900,\"vat_rate\":11,\"vat_amount_incl_vat\":44307,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 447100.00, 447100.00, NULL, NULL, NULL, NULL, NULL, '2026-12-14 09:47:20', '2026-12-14 09:47:10', '2026-12-14 09:47:20'),
(81, 'SPM-20261215-D986A3', NULL, NULL, NULL, NULL, 'egi', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR BLAZE MP ROAD 130/70-13\",\"description\":\"130/70-13\",\"category\":\"sparepart\",\"value\":494699,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":380,\"is_test_price\":false,\"base_value\":524324,\"discount_amount\":78649,\"sap_unit_price_ex_vat\":445675,\"customer_price_incl_vat\":494699,\"customer_base_price_incl_vat\":582000,\"customer_discount_amount_incl_vat\":87301,\"vat_rate\":11,\"vat_amount_incl_vat\":49024,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 494699.00, 494699.00, NULL, NULL, NULL, NULL, NULL, '2026-12-15 08:46:09', '2026-12-15 08:45:55', '2026-12-15 08:46:09'),
(83, 'SPM-20261215-9BA472', NULL, NULL, NULL, NULL, 'kharis', '', '6285719664294', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO 120/70-14\",\"description\":\"120/70-14\",\"category\":\"sparepart\",\"value\":378250,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":511,\"is_test_price\":false,\"base_value\":400901,\"discount_amount\":60135,\"sap_unit_price_ex_vat\":340766,\"customer_price_incl_vat\":378250,\"customer_base_price_incl_vat\":445000,\"customer_discount_amount_incl_vat\":66750,\"vat_rate\":11,\"vat_amount_incl_vat\":37484,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 378250.00, 378250.00, NULL, NULL, NULL, NULL, NULL, '2026-12-15 09:18:30', '2026-12-15 09:18:15', '2026-12-15 09:18:30'),
(85, 'SPM-20261215-641F0C', NULL, NULL, NULL, NULL, 'achyar', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO TL 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":280499,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":352,\"is_test_price\":false,\"base_value\":297297,\"discount_amount\":44595,\"sap_unit_price_ex_vat\":252702,\"customer_price_incl_vat\":280499,\"customer_base_price_incl_vat\":330000,\"customer_discount_amount_incl_vat\":49501,\"vat_rate\":11,\"vat_amount_incl_vat\":27797,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 280499.00, 280499.00, NULL, NULL, NULL, NULL, NULL, '2026-12-15 09:22:24', '2026-12-15 09:22:11', '2026-12-15 09:22:24'),
(87, 'SPM-20261215-69A700', NULL, NULL, NULL, NULL, 'indra', '', '6282295046415', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO 80/80-14\",\"description\":\"80/80-14\",\"category\":\"sparepart\",\"value\":222400,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":531,\"is_test_price\":false,\"base_value\":250450,\"discount_amount\":50090,\"sap_unit_price_ex_vat\":200360,\"customer_price_incl_vat\":222400,\"customer_base_price_incl_vat\":278000,\"customer_discount_amount_incl_vat\":55600,\"vat_rate\":11,\"vat_amount_incl_vat\":22040,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"gojek\",\"driver_discount_verification_id\":12,\"customer_segment\":\"umum\"},{\"name\":\"Ban FDR SPORT XR EVO 90/80-14\",\"description\":\"90/80-14\",\"category\":\"sparepart\",\"value\":262401,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":533,\"is_test_price\":false,\"base_value\":295496,\"discount_amount\":59099,\"sap_unit_price_ex_vat\":236397,\"customer_price_incl_vat\":262401,\"customer_base_price_incl_vat\":328001,\"customer_discount_amount_incl_vat\":65600,\"vat_rate\":11,\"vat_amount_incl_vat\":26004,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"gojek\",\"driver_discount_verification_id\":12,\"customer_segment\":\"umum\"}]', 484801.00, 484801.00, NULL, NULL, NULL, NULL, NULL, '2026-12-15 09:28:25', '2026-12-15 09:28:10', '2026-12-15 09:28:25');
INSERT INTO `spm_marketplace_orders` (`id`, `central_order_number`, `affiliate_id`, `affiliate_code`, `affiliate_click_id`, `customer_id`, `customer_name`, `customer_email`, `customer_phone`, `order_status`, `payment_status`, `shipping_status`, `items_json`, `total_amount`, `commission_base`, `delivered_at`, `completion_due_at`, `completed_at`, `completion_source`, `return_closed_at`, `last_synced_at`, `created_at`, `updated_at`) VALUES
(89, 'SPM-20261215-88E44C', NULL, NULL, NULL, NULL, 'Fahmi', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO 100/80-14\",\"description\":\"100/80-14\",\"category\":\"sparepart\",\"value\":322150,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":545,\"is_test_price\":false,\"base_value\":341441,\"discount_amount\":51216,\"sap_unit_price_ex_vat\":290225,\"customer_price_incl_vat\":322150,\"customer_base_price_incl_vat\":379000,\"customer_discount_amount_incl_vat\":56850,\"vat_rate\":11,\"vat_amount_incl_vat\":31925,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 322150.00, 322150.00, NULL, NULL, NULL, NULL, NULL, '2026-12-15 09:36:26', '2026-12-15 09:36:14', '2026-12-15 09:36:26'),
(91, 'SPM-20261215-7DE44C', NULL, NULL, NULL, NULL, 'antonius', '', '6281214677697', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR BLAZE MP ROAD 110/70-13\",\"description\":\"110/70-13\",\"category\":\"sparepart\",\"value\":356149,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":24140,\"is_test_price\":false,\"base_value\":377477,\"discount_amount\":56622,\"sap_unit_price_ex_vat\":320855,\"customer_price_incl_vat\":356149,\"customer_base_price_incl_vat\":418999,\"customer_discount_amount_incl_vat\":62850,\"vat_rate\":11,\"vat_amount_incl_vat\":35294,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 356149.00, 356149.00, NULL, NULL, NULL, NULL, NULL, '2026-12-15 09:40:16', '2026-12-15 09:40:05', '2026-12-15 09:40:16'),
(93, 'SPM-20261215-D8CCF0', NULL, NULL, NULL, NULL, 'eca', '', '628987124555', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR FACIO 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":263200,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":527,\"is_test_price\":false,\"base_value\":296396,\"discount_amount\":59279,\"sap_unit_price_ex_vat\":237117,\"customer_price_incl_vat\":263200,\"customer_base_price_incl_vat\":329000,\"customer_discount_amount_incl_vat\":65800,\"vat_rate\":11,\"vat_amount_incl_vat\":26083,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"grab\",\"driver_discount_verification_id\":13,\"customer_segment\":\"umum\"}]', 263200.00, 263200.00, NULL, NULL, NULL, NULL, NULL, '2026-12-15 09:45:44', '2026-12-15 09:45:35', '2026-12-15 09:45:44'),
(95, 'SPM-20261215-C6199A', NULL, NULL, NULL, NULL, 'dedi', '', '6288971035423', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPARTAX TL 90/90-14\",\"description\":\"90/90-14\",\"category\":\"sparepart\",\"value\":279650,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":557,\"is_test_price\":false,\"base_value\":296396,\"discount_amount\":44459,\"sap_unit_price_ex_vat\":251937,\"customer_price_incl_vat\":279650,\"customer_base_price_incl_vat\":329000,\"customer_discount_amount_incl_vat\":49350,\"vat_rate\":11,\"vat_amount_incl_vat\":27713,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 279650.00, 279650.00, NULL, NULL, NULL, NULL, NULL, '2026-12-15 09:48:47', '2026-12-15 09:48:38', '2026-12-15 09:48:47'),
(97, 'SPM-20261215-18B3E3', NULL, NULL, NULL, NULL, 'asep', '', '6285220732999', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPARTAX TL 70/90-17\",\"description\":\"70/90-17\",\"category\":\"sparepart\",\"value\":208800,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":548,\"is_test_price\":false,\"base_value\":235135,\"discount_amount\":47027,\"sap_unit_price_ex_vat\":188108,\"customer_price_incl_vat\":208800,\"customer_base_price_incl_vat\":261000,\"customer_discount_amount_incl_vat\":52200,\"vat_rate\":11,\"vat_amount_incl_vat\":20692,\"discount_type\":\"percent\",\"discount_value\":20,\"discount_source\":\"efo_cash_driver\",\"discount_label\":\"Tunai di EFO · Mitra Driver Online Reguler 20%\",\"driver_discount_applied\":true,\"driver_discount_platform\":\"maxim\",\"driver_discount_verification_id\":14,\"customer_segment\":\"umum\"}]', 208800.00, 208800.00, NULL, NULL, NULL, NULL, NULL, '2026-12-15 09:52:39', '2026-12-15 09:52:29', '2026-12-15 09:52:39'),
(99, 'SPM-20261215-356825', NULL, NULL, NULL, NULL, 'siti', '', '6288223584460', 'paid', 'paid', 'cash_received_at_efo', '[{\"name\":\"Ban FDR SPORT XR EVO 100/80-14\",\"description\":\"100/80-14\",\"category\":\"sparepart\",\"value\":322150,\"quantity\":1,\"weight\":null,\"length\":null,\"width\":null,\"height\":null,\"product_id\":545,\"is_test_price\":false,\"base_value\":341441,\"discount_amount\":51216,\"sap_unit_price_ex_vat\":290225,\"customer_price_incl_vat\":322150,\"customer_base_price_incl_vat\":379000,\"customer_discount_amount_incl_vat\":56850,\"vat_rate\":11,\"vat_amount_incl_vat\":31925,\"discount_type\":\"percent\",\"discount_value\":15,\"discount_source\":\"efo_cash_general\",\"discount_label\":\"Tunai di EFO · Umum Reguler 15%\",\"driver_discount_applied\":false,\"driver_discount_platform\":\"\",\"driver_discount_verification_id\":null,\"customer_segment\":\"umum\"}]', 322150.00, 322150.00, NULL, NULL, NULL, NULL, NULL, '2026-12-15 10:36:54', '2026-12-15 10:35:09', '2026-12-15 10:36:54');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_marketplace_returns`
--

CREATE TABLE `spm_marketplace_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `central_order_number` varchar(60) NOT NULL,
  `customer_email` varchar(190) DEFAULT NULL,
  `customer_phone` varchar(40) DEFAULT NULL,
  `reason` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('submitted','reviewing','approved','rejected','closed') NOT NULL DEFAULT 'submitted',
  `admin_note` varchar(500) DEFAULT NULL,
  `requested_at` datetime NOT NULL DEFAULT current_timestamp(),
  `resolved_at` datetime DEFAULT NULL,
  `resolved_by` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_marketplace_settings`
--

CREATE TABLE `spm_marketplace_settings` (
  `setting_key` varchar(100) NOT NULL,
  `setting_value` varchar(500) NOT NULL DEFAULT '',
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_marketplace_settings`
--

INSERT INTO `spm_marketplace_settings` (`setting_key`, `setting_value`, `updated_by`, `updated_at`) VALUES
('affiliate_minimum_payout', '100000', NULL, '2026-12-03 04:38:46'),
('affiliate_payout_day', '25', NULL, '2026-12-03 04:38:46'),
('affiliate_payout_enabled', '1', NULL, '2026-12-03 04:38:46'),
('flash_sale_enabled', '1', NULL, '2026-12-03 06:05:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_marketplace_webhook_nonces`
--

CREATE TABLE `spm_marketplace_webhook_nonces` (
  `nonce` varchar(64) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_marketplace_webhook_nonces`
--

INSERT INTO `spm_marketplace_webhook_nonces` (`nonce`, `created_at`) VALUES
('0474affdc2ae5ba5e6c466a8538560dc', '2026-12-15 08:45:55'),
('57052cf92f828f497bac2223b0f47bc6', '2026-12-15 08:46:09'),
('632582a6126e8298c34506ef38ad70e2', '2026-12-15 09:18:15'),
('28b48179c7f0201a0bb809db27da81e4', '2026-12-15 09:18:30'),
('c25f8f0d37a57bfef229c8249e614388', '2026-12-15 09:22:11'),
('891d5fd40e552435b4b83be0a1b90595', '2026-12-15 09:22:24'),
('552791e61e65fd5ec15359adf2eefb1a', '2026-12-15 09:28:10'),
('82088660680133dc724a748777c4b0a1', '2026-12-15 09:28:25'),
('dd878fc27e5c462811a148de6562ed08', '2026-12-15 09:36:14'),
('44d7a27249b41169026aed8067d88a71', '2026-12-15 09:36:26'),
('eaca9d996ffd8fe7e6d150b20e0617c4', '2026-12-15 09:40:05'),
('931a78b4a2d8182c3e6c820248fae143', '2026-12-15 09:40:16'),
('bc612a227ccbb7f4894efbe157477243', '2026-12-15 09:45:35'),
('115e706ce666034c7d683142c7e46564', '2026-12-15 09:45:44'),
('e893b4cf1b4f76f99152b6ac9d63fd84', '2026-12-15 09:48:38'),
('cb73a6525459bcb192ee0bcedc802d8d', '2026-12-15 09:48:47'),
('43c139009847c746a1ec0313f7415f82', '2026-12-15 09:52:29'),
('afff7da4a0419f58ef700fa2a3c88419', '2026-12-15 09:52:39'),
('cc74ab1ab82ad83d703830cf35b7aed6', '2026-12-15 10:35:09'),
('6c3eca2e8099999521ce48f0b676ab0d', '2026-12-15 10:36:54');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spm_product_reviews`
--

CREATE TABLE `spm_product_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `central_order_number` varchar(60) DEFAULT NULL,
  `customer_name` varchar(150) NOT NULL,
  `customer_email` varchar(190) DEFAULT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `review_text` text DEFAULT NULL,
  `status` enum('pending','published','rejected') NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spm_product_reviews`
--

INSERT INTO `spm_product_reviews` (`id`, `product_id`, `central_order_number`, `customer_name`, `customer_email`, `rating`, `review_text`, `status`, `created_at`, `updated_at`) VALUES
(1, 13, 'DEMO-P24-REVIEW-CITYGO', 'DEMO - Pengunjung 01', 'demo-review-01@example.invalid', 5, '[DATA DEMO] Contoh ulasan untuk menampilkan rating produk dan kategori di website beta.', 'published', '2026-12-03 06:05:34', '2026-12-03 06:05:34'),
(2, 21, 'DEMO-P24-REVIEW-GENZI', 'DEMO - Pengunjung 02', 'demo-review-02@example.invalid', 5, '[DATA DEMO] Contoh ulasan untuk menampilkan rating produk dan kategori di website beta.', 'published', '2026-12-03 06:05:34', '2026-12-03 06:05:34'),
(3, 10, 'DEMO-P24-REVIEW-VELO', 'DEMO - Pengunjung 03', 'demo-review-03@example.invalid', 4, '[DATA DEMO] Contoh ulasan Velogrip; bukan ulasan pembeli sebenarnya.', 'published', '2026-12-03 06:05:34', '2026-12-03 06:05:34'),
(4, 7, 'DEMO-P24-REVIEW-BLAZE', 'DEMO - Pengunjung 04', 'demo-review-04@example.invalid', 5, '[DATA DEMO] Contoh ulasan produk FDR Ultimate untuk pratinjau rating kategori.', 'published', '2026-12-03 06:05:34', '2026-12-03 06:05:34'),
(5, 2, 'DEMO-P24-REVIEW-SPORT', 'DEMO - Pengunjung 05', 'demo-review-05@example.invalid', 4, '[DATA DEMO] Contoh ulasan produk FDR Champion untuk pratinjau rating kategori.', 'published', '2026-12-03 06:05:34', '2026-12-03 06:05:34'),
(6, 32, 'DEMO-P24-REVIEW-OSRAM', 'DEMO - Pengunjung 06', 'demo-review-06@example.invalid', 5, '[DATA DEMO] Contoh ulasan OSRAM untuk pratinjau rating kategori.', 'published', '2026-12-03 06:05:34', '2026-12-03 06:05:34'),
(7, 29, 'DEMO-P24-REVIEW-TAYORI', 'DEMO - Pengunjung 07', 'demo-review-07@example.invalid', 4, '[DATA DEMO] Contoh ulasan Tayori untuk pratinjau rating kategori.', 'published', '2026-12-03 06:05:35', '2026-12-03 06:05:35'),
(8, 16, 'DEMO-P24-REVIEW-PENDING', 'DEMO - Moderasi Seller', 'demo-review-pending@example.invalid', 5, '[DATA DEMO] Contoh ulasan berstatus menunggu moderasi untuk menguji tombol terbitkan/tolak di Seller Center.', 'pending', '2026-12-03 06:05:35', '2026-12-03 06:05:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `company` varchar(200) DEFAULT NULL,
  `position` varchar(150) DEFAULT NULL,
  `content` text NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `rating` tinyint(3) UNSIGNED DEFAULT 5,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `whatsapp_conversation_messages`
--

CREATE TABLE `whatsapp_conversation_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sender` varchar(64) NOT NULL,
  `role` enum('user','assistant') NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `whatsapp_conversation_messages`
--

INSERT INTO `whatsapp_conversation_messages` (`id`, `sender`, `role`, `content`, `created_at`) VALUES
(1, '6283849973128', 'user', 'Tes manual webhook Starparts', '2026-10-22 06:08:50'),
(2, '6283849973128', 'assistant', 'Halo, saya Tama dari Starparts Motor. Saya bisa membantu mencari ban FDR atau produk lampu OSRAM.\n\nUntuk rekomendasi ban, boleh kirim merek dan tipe motor (misalnya Honda Vario 125 atau Vario 160), serta tahun motor bila diketahui?', '2026-10-22 06:08:51'),
(3, '6283849973128', 'user', 'Tes autentikasi melalui URL', '2026-10-22 07:32:28'),
(4, '6283849973128', 'assistant', 'Tentu, Kak. Produk mana yang ingin dibeli? Sebutkan nama produk (misalnya FDR Genzi PRO atau OSRAM) atau tipe motor lengkap agar Tama bisa mengirim halaman produk yang sesuai.', '2026-10-22 07:32:29'),
(5, '6283849973128', 'user', 'Tes URL webhook Starparts', '2026-10-22 07:46:48'),
(6, '6283849973128', 'assistant', 'Tentu, Kak. Produk mana yang ingin dibeli? Sebutkan nama produk (misalnya FDR Genzi PRO atau OSRAM) atau tipe motor lengkap agar Tama bisa mengirim halaman produk yang sesuai.', '2026-10-22 07:46:49');

-- --------------------------------------------------------

--
-- Struktur dari tabel `whatsapp_webhook_events`
--

CREATE TABLE `whatsapp_webhook_events` (
  `event_key` char(64) NOT NULL,
  `sender` varchar(64) NOT NULL DEFAULT '',
  `message_hash` char(64) NOT NULL,
  `status` enum('processing','sent','ignored','failed') NOT NULL DEFAULT 'processing',
  `status_detail` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `whatsapp_webhook_events`
--

INSERT INTO `whatsapp_webhook_events` (`event_key`, `sender`, `message_hash`, `status`, `status_detail`, `created_at`, `updated_at`) VALUES
('4d904b33055a46d4fb5f840969b3124afd4f2eea80f1f9fb3e35e542cd8e59f3', '6283849973128', '947d4a4f823357038e9c29f325528f5bb681166c81870a4abaed51d45c582165', 'sent', 'Reply terkirim melalui Fonnte API.', '2026-10-22 07:46:48', '2026-10-22 07:46:49'),
('7a9a0c32c1aefc021bc39cb723e35d79326098ae463eac8ab1c8e0e97eda4860', '6283849973128', '02fa2cb59c39194e9066ff461c1ece952e7155aa69db3da52e474d95f6d00945', 'sent', 'Reply terkirim melalui Fonnte API.', '2026-10-22 07:32:28', '2026-10-22 07:32:29'),
('f125ee55a28a980bbcdd981a1b7156208c3b80a15189df3dd6587f2aa0882ef1', '6283849973128', '569842634dc543a900112e22ad82336832a2a711fd14bb8e0203e7677a222b2b', 'sent', 'Reply terkirim melalui Fonnte API.', '2026-10-22 06:08:50', '2026-10-22 06:08:51');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `admin_audit_logs`
--
ALTER TABLE `admin_audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_admin` (`admin_id`),
  ADD KEY `idx_audit_action` (`action`),
  ADD KEY `idx_audit_created` (`created_at`);

--
-- Indeks untuk tabel `admin_login_attempts`
--
ALTER TABLE `admin_login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_login_ip_username` (`ip_address`,`username`),
  ADD KEY `idx_login_blocked` (`blocked_until`),
  ADD KEY `idx_login_last_attempt` (`last_attempt_at`);

--
-- Indeks untuk tabel `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_banners_active` (`is_active`),
  ADD KEY `fk_spm_banner_bundle` (`bundle_id`);

--
-- Indeks untuk tabel `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `career_jobs`
--
ALTER TABLE `career_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_career_jobs_slug` (`slug`),
  ADD KEY `idx_career_jobs_status` (`status`),
  ADD KEY `idx_career_jobs_sort` (`sort_order`);

--
-- Indeks untuk tabel `catalog_banners`
--
ALTER TABLE `catalog_banners`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `company_stats`
--
ALTER TABLE `company_stats`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_contact_status` (`status`);

--
-- Indeks untuk tabel `fdr_product_details`
--
ALTER TABLE `fdr_product_details`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `idx_fdr_product_details_tire_type` (`tire_type`);

--
-- Indeks untuk tabel `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_media_admin` (`uploaded_by`),
  ADD KEY `idx_media_type` (`file_type`);

--
-- Indeks untuk tabel `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_menus_parent` (`parent_id`);

--
-- Indeks untuk tabel `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indeks untuk tabel `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_posts_status` (`status`),
  ADD KEY `idx_posts_published` (`published_at`);

--
-- Indeks untuk tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `fk_products_category` (`category_id`),
  ADD KEY `idx_products_active` (`is_active`),
  ADD KEY `idx_products_featured` (`is_featured`);

--
-- Indeks untuk tabel `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indeks untuk tabel `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indeks untuk tabel `spm_affiliates`
--
ALTER TABLE `spm_affiliates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_affiliates_code` (`affiliate_code`),
  ADD UNIQUE KEY `uq_spm_affiliates_email` (`email`),
  ADD UNIQUE KEY `uq_spm_affiliates_phone` (`phone`),
  ADD KEY `idx_spm_affiliates_status_created` (`status`,`created_at`);

--
-- Indeks untuk tabel `spm_affiliate_clicks`
--
ALTER TABLE `spm_affiliate_clicks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_spm_aff_click_affiliate_date` (`affiliate_id`,`created_at`),
  ADD KEY `idx_spm_aff_click_visitor_date` (`affiliate_id`,`visitor_hash`,`created_at`);

--
-- Indeks untuk tabel `spm_affiliate_orders`
--
ALTER TABLE `spm_affiliate_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_aff_order_ref` (`order_ref`),
  ADD UNIQUE KEY `uq_spm_affiliate_order_ref` (`order_ref`),
  ADD KEY `idx_spm_aff_order_affiliate_status` (`affiliate_id`,`status`,`created_at`),
  ADD KEY `idx_spm_aff_order_payout` (`payout_request_id`);

--
-- Indeks untuk tabel `spm_affiliate_payouts`
--
ALTER TABLE `spm_affiliate_payouts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_spm_aff_payout_affiliate_status` (`affiliate_id`,`status`,`requested_at`);

--
-- Indeks untuk tabel `spm_affiliate_social_accounts`
--
ALTER TABLE `spm_affiliate_social_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_aff_social_url` (`affiliate_id`,`url_hash`),
  ADD KEY `idx_spm_aff_social_platform` (`affiliate_id`,`platform`);

--
-- Indeks untuk tabel `spm_affiliate_verifications`
--
ALTER TABLE `spm_affiliate_verifications`
  ADD PRIMARY KEY (`affiliate_id`),
  ADD KEY `idx_spm_affiliate_verification_status` (`document_status`,`whatsapp_status`);

--
-- Indeks untuk tabel `spm_ecom_customers`
--
ALTER TABLE `spm_ecom_customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_ecom_customer_email` (`email`),
  ADD KEY `idx_spm_ecom_customer_status` (`customer_type`,`account_status`),
  ADD KEY `idx_spm_ecom_customer_price_group` (`price_group`);

--
-- Indeks untuk tabel `spm_ecom_discount_rules`
--
ALTER TABLE `spm_ecom_discount_rules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_spm_ecom_discount_lookup` (`target_type`,`target_value`,`is_active`,`priority`),
  ADD KEY `idx_spm_ecom_discount_dates` (`starts_at`,`ends_at`);

--
-- Indeks untuk tabel `spm_ecom_orders`
--
ALTER TABLE `spm_ecom_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_ecom_order_no` (`order_no`),
  ADD UNIQUE KEY `uq_spm_ecom_order_token` (`public_token`),
  ADD KEY `idx_spm_ecom_order_status` (`order_status`,`payment_status`,`created_at`),
  ADD KEY `idx_spm_ecom_order_customer` (`customer_id`,`created_at`);

--
-- Indeks untuk tabel `spm_ecom_order_items`
--
ALTER TABLE `spm_ecom_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_spm_ecom_order_item_order` (`order_id`),
  ADD KEY `idx_spm_ecom_order_item_sku` (`sap_item_code`),
  ADD KEY `fk_spm_ecom_order_item_product` (`product_id`),
  ADD KEY `fk_spm_ecom_order_item_variant` (`variant_id`);

--
-- Indeks untuk tabel `spm_ecom_payments`
--
ALTER TABLE `spm_ecom_payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_ecom_payment_reference` (`reference_id`),
  ADD UNIQUE KEY `uq_spm_ecom_payment_session` (`payment_session_id`),
  ADD KEY `idx_spm_ecom_payment_order` (`order_id`,`payment_status`);

--
-- Indeks untuk tabel `spm_ecom_sap_items`
--
ALTER TABLE `spm_ecom_sap_items`
  ADD PRIMARY KEY (`item_code`),
  ADD KEY `idx_spm_ecom_sap_item_name` (`item_name`),
  ADD KEY `idx_spm_ecom_sap_item_brand` (`brand`),
  ADD KEY `idx_spm_ecom_sap_item_group` (`item_group`);

--
-- Indeks untuk tabel `spm_ecom_stock`
--
ALTER TABLE `spm_ecom_stock`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_ecom_stock_item_whs` (`item_code`,`whs_code`),
  ADD KEY `idx_spm_ecom_stock_batch` (`sync_batch`),
  ADD KEY `idx_spm_ecom_stock_whs` (`whs_code`);

--
-- Indeks untuk tabel `spm_ecom_stock_reservations`
--
ALTER TABLE `spm_ecom_stock_reservations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_spm_ecom_reservation_item` (`item_code`,`reservation_status`,`expires_at`),
  ADD KEY `idx_spm_ecom_reservation_order` (`order_id`,`reservation_status`);

--
-- Indeks untuk tabel `spm_ecom_sync_logs`
--
ALTER TABLE `spm_ecom_sync_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_spm_ecom_sync_log_created` (`sync_type`,`created_at`);

--
-- Indeks untuk tabel `spm_ecom_variants`
--
ALTER TABLE `spm_ecom_variants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_ecom_variant_sap` (`sap_item_code`),
  ADD KEY `idx_spm_ecom_variant_product` (`product_id`,`is_active`,`sort_order`);

--
-- Indeks untuk tabel `spm_ecom_warehouses`
--
ALTER TABLE `spm_ecom_warehouses`
  ADD PRIMARY KEY (`whs_code`),
  ADD KEY `idx_spm_ecom_whs_sellable` (`is_sellable`,`priority`);

--
-- Indeks untuk tabel `spm_ecom_webhook_events`
--
ALTER TABLE `spm_ecom_webhook_events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_ecom_webhook_event_key` (`event_key`),
  ADD KEY `idx_spm_ecom_webhook_reference` (`reference_id`,`event_type`);

--
-- Indeks untuk tabel `spm_marketplace_bundles`
--
ALTER TABLE `spm_marketplace_bundles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_marketplace_bundle_code` (`bundle_code`),
  ADD KEY `idx_spm_marketplace_bundle_active` (`is_active`,`starts_at`,`ends_at`,`sort_order`);

--
-- Indeks untuk tabel `spm_marketplace_bundle_items`
--
ALTER TABLE `spm_marketplace_bundle_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_bundle_variant` (`bundle_id`,`variant_id`),
  ADD KEY `fk_spm_bundle_item_product` (`product_id`),
  ADD KEY `fk_spm_bundle_item_variant` (`variant_id`);

--
-- Indeks untuk tabel `spm_marketplace_collections`
--
ALTER TABLE `spm_marketplace_collections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_marketplace_collection_slug` (`slug`),
  ADD KEY `idx_spm_marketplace_collection_active` (`is_active`,`is_featured`,`sort_order`),
  ADD KEY `idx_spm_marketplace_collection_ring` (`ring_filter`);

--
-- Indeks untuk tabel `spm_marketplace_collection_items`
--
ALTER TABLE `spm_marketplace_collection_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_collection_product_variant` (`collection_id`,`product_id`,`variant_id`),
  ADD KEY `idx_spm_collection_items_product` (`product_id`),
  ADD KEY `fk_spm_collection_item_variant` (`variant_id`);

--
-- Indeks untuk tabel `spm_marketplace_flash_sales`
--
ALTER TABLE `spm_marketplace_flash_sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_spm_flash_sale_active` (`is_active`,`starts_at`,`ends_at`);

--
-- Indeks untuk tabel `spm_marketplace_flash_sale_items`
--
ALTER TABLE `spm_marketplace_flash_sale_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_flash_variant` (`flash_sale_id`,`variant_id`),
  ADD KEY `fk_spm_flash_item_product` (`product_id`),
  ADD KEY `fk_spm_flash_item_variant` (`variant_id`);

--
-- Indeks untuk tabel `spm_marketplace_orders`
--
ALTER TABLE `spm_marketplace_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_marketplace_central_order` (`central_order_number`),
  ADD KEY `idx_spm_marketplace_order_customer` (`customer_email`,`customer_phone`,`created_at`),
  ADD KEY `idx_spm_marketplace_order_affiliate` (`affiliate_id`,`order_status`),
  ADD KEY `idx_spm_marketplace_order_completion` (`order_status`,`completion_due_at`);

--
-- Indeks untuk tabel `spm_marketplace_returns`
--
ALTER TABLE `spm_marketplace_returns`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_marketplace_return_order` (`central_order_number`),
  ADD KEY `idx_spm_marketplace_returns_status` (`status`,`requested_at`);

--
-- Indeks untuk tabel `spm_marketplace_settings`
--
ALTER TABLE `spm_marketplace_settings`
  ADD PRIMARY KEY (`setting_key`),
  ADD KEY `idx_spm_marketplace_settings_updated_by` (`updated_by`);

--
-- Indeks untuk tabel `spm_marketplace_webhook_nonces`
--
ALTER TABLE `spm_marketplace_webhook_nonces`
  ADD PRIMARY KEY (`nonce`),
  ADD KEY `idx_spm_marketplace_nonce_created` (`created_at`);

--
-- Indeks untuk tabel `spm_product_reviews`
--
ALTER TABLE `spm_product_reviews`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_spm_review_order_product` (`central_order_number`,`product_id`),
  ADD KEY `idx_spm_product_reviews_summary` (`product_id`,`status`,`rating`),
  ADD KEY `idx_spm_product_reviews_order` (`central_order_number`);

--
-- Indeks untuk tabel `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `whatsapp_conversation_messages`
--
ALTER TABLE `whatsapp_conversation_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_whatsapp_conversation_sender_created` (`sender`,`created_at`),
  ADD KEY `idx_whatsapp_conversation_created` (`created_at`);

--
-- Indeks untuk tabel `whatsapp_webhook_events`
--
ALTER TABLE `whatsapp_webhook_events`
  ADD PRIMARY KEY (`event_key`),
  ADD KEY `idx_whatsapp_events_created_at` (`created_at`),
  ADD KEY `idx_whatsapp_events_sender` (`sender`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admin_audit_logs`
--
ALTER TABLE `admin_audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT untuk tabel `admin_login_attempts`
--
ALTER TABLE `admin_login_attempts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `career_jobs`
--
ALTER TABLE `career_jobs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `catalog_banners`
--
ALTER TABLE `catalog_banners`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `company_stats`
--
ALTER TABLE `company_stats`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `locations`
--
ALTER TABLE `locations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `media`
--
ALTER TABLE `media`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT untuk tabel `menus`
--
ALTER TABLE `menus`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `pages`
--
ALTER TABLE `pages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `products`
--
ALTER TABLE `products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT untuk tabel `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT untuk tabel `spm_affiliates`
--
ALTER TABLE `spm_affiliates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `spm_affiliate_clicks`
--
ALTER TABLE `spm_affiliate_clicks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_affiliate_orders`
--
ALTER TABLE `spm_affiliate_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_affiliate_payouts`
--
ALTER TABLE `spm_affiliate_payouts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_affiliate_social_accounts`
--
ALTER TABLE `spm_affiliate_social_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `spm_ecom_customers`
--
ALTER TABLE `spm_ecom_customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_ecom_discount_rules`
--
ALTER TABLE `spm_ecom_discount_rules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_ecom_orders`
--
ALTER TABLE `spm_ecom_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_ecom_order_items`
--
ALTER TABLE `spm_ecom_order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_ecom_payments`
--
ALTER TABLE `spm_ecom_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_ecom_stock`
--
ALTER TABLE `spm_ecom_stock`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_ecom_stock_reservations`
--
ALTER TABLE `spm_ecom_stock_reservations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_ecom_sync_logs`
--
ALTER TABLE `spm_ecom_sync_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `spm_ecom_variants`
--
ALTER TABLE `spm_ecom_variants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2136;

--
-- AUTO_INCREMENT untuk tabel `spm_ecom_webhook_events`
--
ALTER TABLE `spm_ecom_webhook_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_marketplace_bundles`
--
ALTER TABLE `spm_marketplace_bundles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `spm_marketplace_bundle_items`
--
ALTER TABLE `spm_marketplace_bundle_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `spm_marketplace_collections`
--
ALTER TABLE `spm_marketplace_collections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `spm_marketplace_collection_items`
--
ALTER TABLE `spm_marketplace_collection_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `spm_marketplace_flash_sales`
--
ALTER TABLE `spm_marketplace_flash_sales`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `spm_marketplace_flash_sale_items`
--
ALTER TABLE `spm_marketplace_flash_sale_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `spm_marketplace_orders`
--
ALTER TABLE `spm_marketplace_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT untuk tabel `spm_marketplace_returns`
--
ALTER TABLE `spm_marketplace_returns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spm_product_reviews`
--
ALTER TABLE `spm_product_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `whatsapp_conversation_messages`
--
ALTER TABLE `whatsapp_conversation_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `admin_audit_logs`
--
ALTER TABLE `admin_audit_logs`
  ADD CONSTRAINT `fk_audit_admin` FOREIGN KEY (`admin_id`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `banners`
--
ALTER TABLE `banners`
  ADD CONSTRAINT `fk_spm_banner_bundle` FOREIGN KEY (`bundle_id`) REFERENCES `spm_marketplace_bundles` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `media`
--
ALTER TABLE `media`
  ADD CONSTRAINT `fk_media_admin` FOREIGN KEY (`uploaded_by`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `menus`
--
ALTER TABLE `menus`
  ADD CONSTRAINT `fk_menus_parent` FOREIGN KEY (`parent_id`) REFERENCES `menus` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `product_categories` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `spm_affiliate_clicks`
--
ALTER TABLE `spm_affiliate_clicks`
  ADD CONSTRAINT `fk_spm_aff_click_affiliate` FOREIGN KEY (`affiliate_id`) REFERENCES `spm_affiliates` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `spm_affiliate_orders`
--
ALTER TABLE `spm_affiliate_orders`
  ADD CONSTRAINT `fk_spm_aff_order_affiliate` FOREIGN KEY (`affiliate_id`) REFERENCES `spm_affiliates` (`id`);

--
-- Ketidakleluasaan untuk tabel `spm_affiliate_payouts`
--
ALTER TABLE `spm_affiliate_payouts`
  ADD CONSTRAINT `fk_spm_aff_payout_affiliate` FOREIGN KEY (`affiliate_id`) REFERENCES `spm_affiliates` (`id`);

--
-- Ketidakleluasaan untuk tabel `spm_affiliate_social_accounts`
--
ALTER TABLE `spm_affiliate_social_accounts`
  ADD CONSTRAINT `fk_spm_aff_social_accounts_affiliate` FOREIGN KEY (`affiliate_id`) REFERENCES `spm_affiliates` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `spm_affiliate_verifications`
--
ALTER TABLE `spm_affiliate_verifications`
  ADD CONSTRAINT `fk_spm_affiliate_verification_affiliate` FOREIGN KEY (`affiliate_id`) REFERENCES `spm_affiliates` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `spm_ecom_orders`
--
ALTER TABLE `spm_ecom_orders`
  ADD CONSTRAINT `fk_spm_ecom_order_customer` FOREIGN KEY (`customer_id`) REFERENCES `spm_ecom_customers` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `spm_ecom_order_items`
--
ALTER TABLE `spm_ecom_order_items`
  ADD CONSTRAINT `fk_spm_ecom_order_item_order` FOREIGN KEY (`order_id`) REFERENCES `spm_ecom_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_spm_ecom_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_spm_ecom_order_item_variant` FOREIGN KEY (`variant_id`) REFERENCES `spm_ecom_variants` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `spm_ecom_payments`
--
ALTER TABLE `spm_ecom_payments`
  ADD CONSTRAINT `fk_spm_ecom_payment_order` FOREIGN KEY (`order_id`) REFERENCES `spm_ecom_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `spm_ecom_stock`
--
ALTER TABLE `spm_ecom_stock`
  ADD CONSTRAINT `fk_spm_ecom_stock_item` FOREIGN KEY (`item_code`) REFERENCES `spm_ecom_sap_items` (`item_code`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_spm_ecom_stock_whs` FOREIGN KEY (`whs_code`) REFERENCES `spm_ecom_warehouses` (`whs_code`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `spm_ecom_stock_reservations`
--
ALTER TABLE `spm_ecom_stock_reservations`
  ADD CONSTRAINT `fk_spm_ecom_reservation_order` FOREIGN KEY (`order_id`) REFERENCES `spm_ecom_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `spm_ecom_variants`
--
ALTER TABLE `spm_ecom_variants`
  ADD CONSTRAINT `fk_spm_ecom_variant_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_spm_ecom_variant_sap` FOREIGN KEY (`sap_item_code`) REFERENCES `spm_ecom_sap_items` (`item_code`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `spm_marketplace_bundle_items`
--
ALTER TABLE `spm_marketplace_bundle_items`
  ADD CONSTRAINT `fk_spm_bundle_item_bundle` FOREIGN KEY (`bundle_id`) REFERENCES `spm_marketplace_bundles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_spm_bundle_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_spm_bundle_item_variant` FOREIGN KEY (`variant_id`) REFERENCES `spm_ecom_variants` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `spm_marketplace_collection_items`
--
ALTER TABLE `spm_marketplace_collection_items`
  ADD CONSTRAINT `fk_spm_collection_item_collection` FOREIGN KEY (`collection_id`) REFERENCES `spm_marketplace_collections` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_spm_collection_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_spm_collection_item_variant` FOREIGN KEY (`variant_id`) REFERENCES `spm_ecom_variants` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `spm_marketplace_flash_sale_items`
--
ALTER TABLE `spm_marketplace_flash_sale_items`
  ADD CONSTRAINT `fk_spm_flash_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_spm_flash_item_sale` FOREIGN KEY (`flash_sale_id`) REFERENCES `spm_marketplace_flash_sales` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_spm_flash_item_variant` FOREIGN KEY (`variant_id`) REFERENCES `spm_ecom_variants` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `spm_product_reviews`
--
ALTER TABLE `spm_product_reviews`
  ADD CONSTRAINT `fk_spm_product_review_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
