-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 05, 2026 at 07:19 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `studyzone_db`
--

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
-- Table structure for table `history`
--

CREATE TABLE `history` (
  `id` int(11) NOT NULL,
  `room_id` varchar(10) DEFAULT NULL,
  `user_name` varchar(50) DEFAULT NULL,
  `action` varchar(20) DEFAULT NULL,
  `timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `history`
--

INSERT INTO `history` (`id`, `room_id`, `user_name`, `action`, `timestamp`) VALUES
(1, 'R001', 'Mahasiswa 1', 'Mulai', '2026-01-01 23:54:57'),
(2, 'R30451', 'Mahasiswa 1', 'Mulai', '2026-01-04 17:47:55'),
(3, 'R30451', 'Mahasiswa 1', 'Mulai', '2026-01-04 17:48:01'),
(4, 'R35558', 'Mahasiswa 1', 'Mulai', '2026-01-04 17:48:22'),
(5, 'R35558', 'Mahasiswa 1', 'Mulai', '2026-01-04 17:48:24'),
(6, 'R35558', 'Mahasiswa 1', 'Selesai', '2026-01-04 18:01:28'),
(7, 'R001', 'Mahasiswa 1', 'Mulai', '2026-01-04 18:05:30'),
(8, 'R001', 'Mahasiswa 1', 'Selesai', '2026-01-04 18:05:34'),
(9, 'R69743', 'Mahasiswa 1', 'Mulai', '2026-01-04 18:05:56'),
(10, 'R69743', 'Mahasiswa 1', 'Selesai', '2026-01-04 18:05:59'),
(11, 'R001', 'Mahasiswa 1', 'Mulai', '2026-01-04 20:46:09'),
(12, 'R001', 'Mahasiswa 1', 'Selesai', '2026-01-04 20:46:13'),
(13, 'R34476', 'Mahasiswa 1', 'Mulai', '2026-01-05 10:53:17'),
(14, 'R34476', 'Mahasiswa 1', 'Selesai', '2026-01-05 10:53:19'),
(15, 'R7066', 'Mahasiswa 1', 'Mulai', '2026-01-05 10:55:58'),
(16, 'R49506', 'Mahasiswa 1', 'Mulai', '2026-01-05 12:42:29'),
(17, 'R49506', 'Mahasiswa 1', 'Selesai', '2026-01-05 12:42:38'),
(18, 'R34476', 'Mahasiswa 1', 'Mulai', '2026-01-05 12:43:06');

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
(3, '0001_01_01_000002_create_jobs_table', 1);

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
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `room_id` varchar(10) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `facilities` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT '/images/default.jpg',
  `rules` text DEFAULT NULL,
  `schedule` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`room_id`, `name`, `type`, `location`, `capacity`, `status`, `description`, `facilities`, `image_path`, `rules`, `schedule`) VALUES
('R27515', 'Ruang Belajar A32', 'Ruang Kelas', 'Gedung A, Lantai 3', 20, 'Available', 'Ruangan untuk kegiatan belajar mengajar', 'TV/Proyektor, AC, papan tulis, meja, kursi, stop kontak', 'default.jpg', 'Dilarang keras merusak fasilitas, Jaga kebersihan ruangan', '07.00-18.00'),
('R28469', 'Ruang Belajar A11', 'Ruang Kelas', 'Gedung A, Lantai 1', 30, 'Available', 'Ruangan untuk kegiatan belajar mengajar', 'TV/Proyektor, AC, papan tulis, meja, kursi, stop kontak', 'default.jpg', 'Dilarang keras merusak fasilitas, Jaga kebersihan ruangan', '07.00-18.00'),
('R34476', 'Ruang Belajar A13', 'Ruang Kelas', 'Gedung A, Lantai 1', 50, 'In Use', 'Ruangan untuk kegiatan belajar mengajar', 'TV/Proyektor, AC, papan tulis, meja, kursi, stop kontak,', 'default.jpg', 'Dilarang keras merusak fasilitas, Jaga kebersihan ruangan', '07.00-18.00'),
('R49506', 'Ruang Baca H2', 'Ruang Kelas', 'Gedung A, Lantai 1', 30, 'Available', 'Ruang belajar', 'TV, AC, wifi, meja, kursi', 'default.jpg', 'Dialrang keras merusak fasilitas', '07.00-18.00'),
('R50945', 'Ruang Multimedia B11', 'Ruang Komputer', 'Gedung B, Lantai 1', 20, 'Available', 'ruangan untuk materi atau praktikum komputer', 'Komputer, CPU, WiFi, AC, TV, headphone, mouse, printer, meja, kursi, stop kontak', 'default.jpg', 'Dilarang makan, dilarang berisik, dilarang keras merusak fasilitas, Jaga kebersihan ruangan', '07.00-15.00'),
('R55907', 'Ruang Diskusi A12', 'Ruang Rapat', 'Gedung A, Lantai 1', 10, 'Available', 'ruangan untuk rapat atau berdiskusi dalam jumlah kecil.', 'Proyektor, AC, WiFi, meja, kursi, stop kontak', 'default.jpg', 'Dilarang makan, dilarang berisik, dilarang keras merusak fasilitas, Jaga kebersihan ruangan', '07.00-18.00'),
('R64310', 'Ruang Baca A21', 'Ruang Baca', 'Gedung A, Lantai 2', 15, 'Available', 'ruangan untuk membaca buku, mengerjakan tugas dalam keadaan tenang (tidak berisik)', 'AC, WiFi, meja, kursi, stop kontak', 'default.jpg', 'Dilarang makan, dilarang berisik, dilarang keras merusak fasilitas, Jaga kebersihan ruangan', '07.00-18.00'),
('R68766', 'Ruang Multimedia B21', 'Ruang Komputer', 'Gedung B, Lantai 2', 15, 'Available', 'ruangan untuk materi atau praktikum komputer', 'Komputer, CPU, WiFi, AC, TV, headphone, mouse, printer, meja, kursi, stop kontak', 'default.jpg', 'Dilarang makan, dilarang berisik, dilarang keras merusak fasilitas, Jaga kebersihan ruangan', '07.00-18.00'),
('R7066', 'Ruang Multimedia B12', 'Ruang Komputer', 'Gedung B, Lantai 1', 20, 'In Use', 'ruangan untuk materi atau praktikum komputer', 'Komputer, CPU, WiFi, AC, TV, headphone, mouse, printer, meja, kursi, stop kontak', 'default.jpg', 'Dilarang makan, dilarang berisik, dilarang keras merusak fasilitas, Jaga kebersihan ruangan', '07.00-21.00'),
('R74447', 'Ruang Belajar A31', 'Ruang Kelas', 'Gedung A, Lantai 3', 25, 'Available', 'Ruangan untuk kegiatan belajar mengajar', 'TV/Proyektor, AC, papan tulis, meja, kursi, stop kontak', 'default.jpg', 'Dilarang keras merusak fasilitas, Jaga kebersihan ruangan', '07.00-18.00'),
('R85459', 'Ruang Belajar A12', 'Ruang Kelas', 'Gedung A, Lantai 1', 40, 'Available', 'Ruangan untuk kegiatan belajar mengajar', 'TV/Proyektor, AC, papan tulis, meja, kursi, stop kontak', 'default.jpg', 'Dilarang keras merusak fasilitas, Jaga kebersihan ruangan', '07.00-18.00'),
('R87846', 'Ruang Diskusi A11', 'Ruang Rapat', 'Gedung A, Lantai 1', 15, 'Available', 'ruangan untuk rapat atau berdiskusi dalam jumlah kecil', 'Proyektor, AC, WiFi, meja, kursi, stop kontak', 'default.jpg', 'Dilarang makan, dilarang berisik, dilarang keras merusak fasilitas, Jaga kebersihan ruangan', '07.00-18.00');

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
('G0UrtTsqXIafBlG589qlJT94cZ2dQuWMwynOMkff', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:146.0) Gecko/20100101 Firefox/146.0', 'YTozOntzOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjY6Il90b2tlbiI7czo0MDoiWnV4TE5FcUFRVGc4Sk9xcDlBcXpzcEJWOXZLZXFiZVl3WlFNTUR6ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fX0=', 1767592567);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `history`
--
ALTER TABLE `history`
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
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`room_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `history`
--
ALTER TABLE `history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
