-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Sep 15, 2025 at 11:23 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laundry`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Satuan', '2025-05-22 08:30:23', '2025-05-22 08:30:23'),
(2, 'Kiloan', '2025-05-22 08:30:23', '2025-05-22 08:30:23');

-- --------------------------------------------------------

--
-- Table structure for table `complaint_suggestions`
--

DROP TABLE IF EXISTS `complaint_suggestions`;
CREATE TABLE IF NOT EXISTS `complaint_suggestions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` char(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `reply` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `complaint_suggestions_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
CREATE TABLE IF NOT EXISTS `items` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `items_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Baju', '2025-05-22 08:30:23', '2025-05-22 08:30:23'),
(2, 'Celana', '2025-05-22 08:30:23', '2025-05-22 08:30:23');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2019_08_19_000000_create_failed_jobs_table', 1),
(3, '2022_04_26_214509_create_items_table', 1),
(4, '2022_04_26_220421_create_categories_table', 1),
(5, '2022_04_26_220542_create_complaint_suggestions_table', 1),
(6, '2022_04_26_221116_create_services_table', 1),
(7, '2022_04_26_221214_create_statuses_table', 1),
(8, '2022_04_26_221346_create_transactions_table', 1),
(9, '2022_04_26_222040_create_price_lists_table', 1),
(10, '2022_04_26_222156_create_vouchers_table', 1),
(11, '2022_04_26_222157_create_user_vouchers_table', 1),
(12, '2022_04_26_222913_create_transaction_details_table', 1),
(13, '2022_08_16_090618_create_service_type_table', 1),
(14, '2022_08_16_091616_add_service_type_to_transactions', 1),
(15, '2022_08_19_140133_add_payment_amount_transaction', 1),
(16, '2022_10_18_211852_create_jobs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `price_lists`
--

DROP TABLE IF EXISTS `price_lists`;
CREATE TABLE IF NOT EXISTS `price_lists` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `item_id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `service_id` bigint UNSIGNED NOT NULL,
  `price` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `price_lists_item_id_foreign` (`item_id`),
  KEY `price_lists_category_id_foreign` (`category_id`),
  KEY `price_lists_service_id_foreign` (`service_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `price_lists`
--

INSERT INTO `price_lists` (`id`, `item_id`, `category_id`, `service_id`, `price`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 1, 10000, '2025-05-26 05:45:55', '2025-05-26 05:45:55'),
(2, 1, 1, 1, 10000, '2025-05-26 05:45:55', '2025-05-26 05:45:55'),
(3, 2, 2, 1, 10000, '2025-05-26 05:45:55', '2025-05-26 05:45:55'),
(4, 2, 1, 1, 10000, '2025-05-26 05:45:55', '2025-05-26 05:45:55');

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

DROP TABLE IF EXISTS `schedules`;
CREATE TABLE IF NOT EXISTS `schedules` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `type` enum('daily','weekly','monthly','custom') COLLATE utf8mb4_general_ci NOT NULL,
  `rules` json DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `last_run` datetime DEFAULT NULL,
  `last_proccess` date DEFAULT NULL,
  `time` time NOT NULL,
  `order_details` json NOT NULL,
  `total_amount` int NOT NULL,
  `service_type_id` bigint UNSIGNED DEFAULT NULL,
  `voucher_id` bigint UNSIGNED DEFAULT NULL,
  `pickup_option` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `status` enum('active','paused','cancelled') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_schedules_user` (`user_id`),
  KEY `fk_schedules_service` (`service_type_id`),
  KEY `fk_schedules_voucher` (`voucher_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schedules`
--

INSERT INTO `schedules` (`id`, `user_id`, `type`, `rules`, `start_date`, `end_date`, `last_run`, `last_proccess`, `time`, `order_details`, `total_amount`, `service_type_id`, `voucher_id`, `pickup_option`, `status`, `created_at`, `updated_at`) VALUES
(10, 2, 'weekly', '{\"custom\": [null], \"weekly\": [\"senin\", \"selasa\", \"rabu\", \"kamis\"]}', '2025-09-15', NULL, '2025-09-15 15:30:32', '2025-09-15', '14:00:00', '[{\"price\": 10000, \"total\": 40000, \"amount\": 10000, \"item_id\": 1, \"quantity\": 3, \"subtotal\": 30000, \"item_name\": \"Baju\", \"service_id\": 1, \"category_id\": 2, \"service_name\": \"Cuci\", \"category_name\": \"Kiloan\"}]', 40000, 2, NULL, 'app', 'active', '2025-09-15 08:01:21', '2025-09-15 08:30:32'),
(11, 2, 'monthly', '{\"custom\": [null], \"monthly\": [\"15\"]}', '2025-09-15', NULL, '2025-09-15 17:45:31', '2025-09-15', '17:47:00', '[{\"price\": 10000, \"total\": 30000, \"amount\": 10000, \"item_id\": 1, \"quantity\": 2, \"subtotal\": 20000, \"item_name\": \"Baju\", \"service_id\": 1, \"category_id\": 1, \"service_name\": \"Cuci\", \"category_name\": \"Satuan\"}]', 30000, 2, NULL, 'app', 'active', '2025-09-15 10:45:25', '2025-09-15 10:46:27');

-- --------------------------------------------------------

--
-- Table structure for table `schedule_logs`
--

DROP TABLE IF EXISTS `schedule_logs`;
CREATE TABLE IF NOT EXISTS `schedule_logs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `schedule_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `user_email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` enum('email sent','failed','skipped') COLLATE utf8mb4_general_ci NOT NULL,
  `reason` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `recipients` json DEFAULT NULL,
  `error` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `schedule_logs_schedule_id_index` (`schedule_id`),
  KEY `schedule_logs_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schedule_logs`
--

INSERT INTO `schedule_logs` (`id`, `schedule_id`, `user_id`, `user_email`, `status`, `reason`, `recipients`, `error`, `created_at`, `updated_at`) VALUES
(1, 10, 2, 'zetsu680@gmail.com', 'email sent', 'weekly match (senin)', '[\"zetsu680@gmail.com\", \"muhammad.toffazal@gmail.com\"]', NULL, '2025-09-15 08:30:32', '2025-09-15 08:30:32'),
(2, 11, 2, 'zetsu680@gmail.com', 'email sent', 'monthly match (day 15)', '[\"zetsu680@gmail.com\", \"muhammad.toffazal@gmail.com\"]', NULL, '2025-09-15 10:45:31', '2025-09-15 10:45:31');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
CREATE TABLE IF NOT EXISTS `services` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `services_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Cuci', '2025-05-22 08:30:23', '2025-05-22 08:30:23'),
(2, 'Setrika', '2025-05-22 08:30:23', '2025-05-22 08:30:23');

-- --------------------------------------------------------

--
-- Table structure for table `service_types`
--

DROP TABLE IF EXISTS `service_types`;
CREATE TABLE IF NOT EXISTS `service_types` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cost` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `service_types`
--

INSERT INTO `service_types` (`id`, `name`, `description`, `cost`, `created_at`, `updated_at`) VALUES
(1, 'Regular Service', 'Layanan reguler dengan lama waktu pengerjaan yang tidak tentu', 0, '2025-05-22 08:30:23', '2025-05-22 08:30:23'),
(2, 'Priority Service', 'Layanan prioritas dengan waktu pengerjaan satu hari', 10000, '2025-05-22 08:30:23', '2025-05-22 08:30:23');

-- --------------------------------------------------------

--
-- Table structure for table `statuses`
--

DROP TABLE IF EXISTS `statuses`;
CREATE TABLE IF NOT EXISTS `statuses` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `statuses_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `statuses`
--

INSERT INTO `statuses` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Belum Dikerjakan', '2025-05-22 08:30:23', '2025-05-22 08:30:23'),
(2, 'Sedang Dikerjakan', '2025-05-22 08:30:23', '2025-05-22 08:30:23'),
(3, 'Selesai', '2025-05-22 08:30:23', '2025-05-22 08:30:23');

-- --------------------------------------------------------

--
-- Table structure for table `stok`
--

DROP TABLE IF EXISTS `stok`;
CREATE TABLE IF NOT EXISTS `stok` (
  `idstok` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(250) NOT NULL,
  `stok` int NOT NULL,
  PRIMARY KEY (`idstok`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stok`
--

INSERT INTO `stok` (`idstok`, `nama`, `stok`) VALUES
(1, 'Deterjen', 60);

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `status_id` bigint UNSIGNED NOT NULL,
  `service_type_id` bigint UNSIGNED DEFAULT NULL,
  `admin_id` bigint UNSIGNED NOT NULL,
  `member_id` bigint UNSIGNED NOT NULL,
  `finish_date` timestamp NULL DEFAULT NULL,
  `service_cost` int UNSIGNED NOT NULL DEFAULT '0',
  `discount` int NOT NULL,
  `total` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment_amount` int NOT NULL DEFAULT '0',
  `bukti_pembayaran` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `metodepembayaran` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `transactions_status_id_foreign` (`status_id`),
  KEY `transactions_admin_id_foreign` (`admin_id`),
  KEY `transactions_member_id_foreign` (`member_id`),
  KEY `transactions_service_type_id_foreign` (`service_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `status_id`, `service_type_id`, `admin_id`, `member_id`, `finish_date`, `service_cost`, `discount`, `total`, `created_at`, `updated_at`, `payment_amount`, `bukti_pembayaran`, `metodepembayaran`) VALUES
(9, 3, 2, 1, 2, '2025-05-27 11:18:43', 10000, 0, 20000, '2025-05-27 11:18:22', '2025-05-27 11:18:43', 20000, 'uploads/1748341102_Capture.JPG', 'transfer'),
(10, 3, 2, 2, 2, '2025-05-27 11:23:42', 10000, 0, 20000, '2025-05-27 11:23:04', '2025-05-27 11:23:42', 20000, 'uploads/1748341384_Capture.JPG', 'transfer'),
(16, 2, 2, 1, 2, NULL, 10000, 0, 30000, '2025-09-14 09:31:26', '2025-09-15 08:51:13', 30000, 'uploads/1757838686_Untitled-1.png', 'transfer'),
(17, 3, 2, 1, 2, '2025-09-15 08:46:32', 10000, 0, 20000, '2025-09-14 13:04:00', '2025-09-15 08:46:32', 20000, 'uploads/1757851440_Untitled-1.png', 'transfer'),
(18, 2, 2, 1, 2, NULL, 10000, 0, 40000, '2025-09-15 08:30:31', '2025-09-15 08:54:30', 40000, NULL, 'transfer'),
(19, 3, 2, 1, 2, '2025-09-15 10:47:15', 10000, 0, 30000, '2025-09-15 10:46:27', '2025-09-15 10:47:15', 30000, NULL, 'transfer');

-- --------------------------------------------------------

--
-- Table structure for table `transaction_details`
--

DROP TABLE IF EXISTS `transaction_details`;
CREATE TABLE IF NOT EXISTS `transaction_details` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `transaction_id` bigint UNSIGNED NOT NULL,
  `price_list_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL,
  `price` int NOT NULL,
  `sub_total` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transaction_details_transaction_id_foreign` (`transaction_id`),
  KEY `transaction_details_price_list_id_foreign` (`price_list_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transaction_details`
--

INSERT INTO `transaction_details` (`id`, `transaction_id`, `price_list_id`, `quantity`, `price`, `sub_total`, `created_at`, `updated_at`) VALUES
(7, 9, 1, 1, 10000, 10000, '2025-05-27 11:18:22', '2025-05-27 11:18:22'),
(8, 10, 1, 1, 10000, 10000, '2025-05-27 11:23:04', '2025-05-27 11:23:04'),
(10, 16, 1, 2, 10000, 20000, '2025-09-14 09:31:26', '2025-09-14 09:31:26'),
(11, 17, 2, 1, 10000, 10000, '2025-09-14 13:04:00', '2025-09-14 13:04:00'),
(12, 18, 1, 3, 10000, 30000, '2025-09-15 08:30:31', '2025-09-15 08:30:31'),
(13, 19, 2, 2, 10000, 20000, '2025-09-15 10:46:27', '2025-09-15 10:46:27');

-- --------------------------------------------------------

--
-- Table structure for table `transaction_logs`
--

DROP TABLE IF EXISTS `transaction_logs`;
CREATE TABLE IF NOT EXISTS `transaction_logs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `transaction_id` bigint UNSIGNED NOT NULL,
  `changed_by` bigint UNSIGNED NOT NULL,
  `old_status` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `new_status` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `note` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transaction_logs_transaction_id_index` (`transaction_id`),
  KEY `transaction_logs_changed_by_index` (`changed_by`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaction_logs`
--

INSERT INTO `transaction_logs` (`id`, `transaction_id`, `changed_by`, `old_status`, `new_status`, `note`, `created_at`, `updated_at`) VALUES
(1, 17, 1, '2', '1', 'Status transaksi diubah oleh admin', '2025-09-15 08:42:13', '2025-09-15 15:42:13'),
(2, 17, 1, 'Sedang Dikerjakan', 'Selesai', 'Status transaksi diubah oleh admin', '2025-09-15 08:46:32', '2025-09-15 15:46:32'),
(3, 16, 1, 'Belum Dikerjakan', 'Sedang Dikerjakan', 'Status transaksi diubah oleh admin', '2025-09-15 08:51:13', '2025-09-15 15:51:13'),
(4, 19, 1, 'Belum Dikerjakan', 'Sedang Dikerjakan', 'Status transaksi diubah oleh admin', '2025-09-15 10:46:48', '2025-09-15 17:46:48'),
(5, 19, 1, 'Sedang Dikerjakan', 'Selesai', 'Status transaksi diubah oleh admin', '2025-09-15 10:47:15', '2025-09-15 17:47:15');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` tinyint NOT NULL DEFAULT '2',
  `gender` char(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `profile_picture` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default.jpg',
  `point` int NOT NULL DEFAULT '0',
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_role_index` (`role`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `gender`, `address`, `phone_number`, `profile_picture`, `point`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin Laundry', 'admin@gmail.com', NULL, '$2y$10$wazW6BZ6jrS0k5O1WYt4qu0eDGSjCm8gbdHlGEdBulDTeJRXZ0m3K', 1, NULL, NULL, NULL, 'default.jpg', 0, NULL, '2025-05-22 08:30:23', '2025-05-22 08:30:23'),
(2, 'Fahrul Adib', 'fahruladib09@gmail.com', NULL, '$2y$10$wazW6BZ6jrS0k5O1WYt4qu0eDGSjCm8gbdHlGEdBulDTeJRXZ0m3K', 2, 'L', 'Jl. Sisingamangaraja No.35, RT.1/RW.4, Gunung, Kec. Kby. Baru, Kota Jakarta Selatan, Daerah Khusus Ibukota Jakarta 12120, Indonesia', '089613325456', 'default.jpg', 10, NULL, '2025-05-26 03:25:54', '2025-09-15 10:45:45'),
(4, 'Owner', 'owner@gmail.com', NULL, '$2y$10$wazW6BZ6jrS0k5O1WYt4qu0eDGSjCm8gbdHlGEdBulDTeJRXZ0m3K', 4, NULL, NULL, NULL, 'default.jpg', 0, NULL, NULL, NULL),
(5, 'Kasir', 'kasir@gmail.com', NULL, '$2y$10$wazW6BZ6jrS0k5O1WYt4qu0eDGSjCm8gbdHlGEdBulDTeJRXZ0m3K', 3, NULL, NULL, NULL, 'default.jpg', 0, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_vouchers`
--

DROP TABLE IF EXISTS `user_vouchers`;
CREATE TABLE IF NOT EXISTS `user_vouchers` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `voucher_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `used` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_vouchers_voucher_id_foreign` (`voucher_id`),
  KEY `user_vouchers_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

DROP TABLE IF EXISTS `vouchers`;
CREATE TABLE IF NOT EXISTS `vouchers` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_value` int NOT NULL,
  `point_need` int NOT NULL,
  `active_status` tinyint(1) NOT NULL DEFAULT '1',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `complaint_suggestions`
--
ALTER TABLE `complaint_suggestions`
  ADD CONSTRAINT `complaint_suggestions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `price_lists`
--
ALTER TABLE `price_lists`
  ADD CONSTRAINT `price_lists_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `price_lists_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `price_lists_service_id_foreign` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`);

--
-- Constraints for table `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `fk_schedules_service` FOREIGN KEY (`service_type_id`) REFERENCES `service_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_schedules_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_schedules_voucher` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `schedule_logs`
--
ALTER TABLE `schedule_logs`
  ADD CONSTRAINT `schedule_logs_schedule_id_foreign` FOREIGN KEY (`schedule_id`) REFERENCES `schedules` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `schedule_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `transactions_member_id_foreign` FOREIGN KEY (`member_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `transactions_service_type_id_foreign` FOREIGN KEY (`service_type_id`) REFERENCES `service_types` (`id`),
  ADD CONSTRAINT `transactions_status_id_foreign` FOREIGN KEY (`status_id`) REFERENCES `statuses` (`id`);

--
-- Constraints for table `transaction_details`
--
ALTER TABLE `transaction_details`
  ADD CONSTRAINT `transaction_details_price_list_id_foreign` FOREIGN KEY (`price_list_id`) REFERENCES `price_lists` (`id`),
  ADD CONSTRAINT `transaction_details_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`);

--
-- Constraints for table `transaction_logs`
--
ALTER TABLE `transaction_logs`
  ADD CONSTRAINT `transaction_logs_changed_by_foreign` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaction_logs_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_vouchers`
--
ALTER TABLE `user_vouchers`
  ADD CONSTRAINT `user_vouchers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_vouchers_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
