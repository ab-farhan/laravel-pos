-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 02, 2025 at 08:36 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `qpos`
--

-- --------------------------------------------------------

--
-- Table structure for table `boards`
--

CREATE TABLE `boards` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hourly_price` decimal(8,2) NOT NULL,
  `half_hour_price` decimal(8,2) NOT NULL,
  `per_game_price` decimal(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `boards`
--

INSERT INTO `boards` (`id`, `name`, `hourly_price`, `half_hour_price`, `per_game_price`, `created_at`, `updated_at`) VALUES
(1, 'Board 1', 180.00, 100.00, 60.00, NULL, '2025-10-01 15:04:34'),
(2, 'Board 2', 180.00, 100.00, 60.00, NULL, '2025-10-02 08:28:04'),
(3, 'Board 3', 180.00, 100.00, 60.00, NULL, '2025-10-02 08:28:12'),
(4, 'Board 4', 180.00, 100.00, 60.00, NULL, '2025-10-02 08:28:23');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` bigint UNSIGNED NOT NULL,
  `board_id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_time` timestamp NOT NULL,
  `end_time` timestamp NULL DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `total_hours` decimal(8,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `board_id`, `customer_id`, `category`, `start_time`, `end_time`, `price`, `total_hours`, `total_amount`, `created_at`, `updated_at`) VALUES
(42, 1, 1, 'hourly', '2025-10-01 13:32:57', '2025-10-01 14:00:02', 181.00, 0.27, 81.45, '2025-09-30 13:32:57', '2025-09-30 14:00:02'),
(43, 1, 1, 'hourly', '2025-10-01 13:33:44', '2025-10-01 14:01:50', 181.00, 0.28, 84.47, '2025-10-01 13:33:44', '2025-10-01 14:01:50'),
(44, 1, 1, 'hourly', '2025-10-01 14:01:42', '2025-10-01 14:34:31', 181.00, 0.32, 96.53, '2025-10-01 14:01:42', '2025-10-01 14:34:31'),
(45, 1, 1, 'hourly', '2025-10-01 14:25:56', '2025-10-01 14:39:10', 181.00, 0.13, 39.22, '2025-10-01 14:25:56', '2025-10-01 14:39:10'),
(46, 1, 1, 'hourly', '2025-10-01 15:20:12', '2025-10-01 15:39:28', 180.00, 0.19, 57.00, '2025-10-01 15:20:12', '2025-10-01 15:39:28'),
(47, 1, 1, 'half_hour', '2025-10-01 15:40:38', '2025-10-01 15:45:23', 100.00, 0.04, 100.00, '2025-10-01 15:40:38', '2025-10-01 15:45:23'),
(48, 2, 1, 'per_game', '2025-10-01 15:47:20', '2025-10-01 15:50:51', 60.00, 0.03, 60.00, '2025-10-01 15:47:20', '2025-10-01 15:50:51'),
(49, 1, 1, 'hourly', '2025-10-02 05:36:08', '2025-10-02 06:37:20', 180.00, 1.01, 183.00, '2025-10-02 06:36:08', '2025-10-02 06:37:20');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `image`, `name`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Glover Ltd', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(2, NULL, 'Balistreri, Maggio and Harber', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(3, NULL, 'Lockman Ltd', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(4, NULL, 'Braun-Parisian', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(5, NULL, 'Gulgowski, Dibbert and Boyle', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(6, NULL, 'Ruecker-Herman', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(7, NULL, 'Price, Murphy and Wiegand', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(8, NULL, 'Boehm-Ortiz', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(9, NULL, 'Bode-Huels', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(10, NULL, 'Kutch Ltd', NULL, 1, '2025-09-20 16:33:15', '2025-09-20 16:33:15');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `image`, `name`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 'impedit', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(2, NULL, 'blanditiis', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(3, NULL, 'exercitationem', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(4, NULL, 'molestiae', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(5, NULL, 'quae', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(6, NULL, 'consectetur', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(7, NULL, 'et', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(8, NULL, 'repellendus', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(9, NULL, 'ex', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(10, NULL, 'nisi', NULL, 1, '2025-09-20 16:33:14', '2025-09-20 16:33:14');

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `symbol` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `name`, `code`, `symbol`, `active`, `created_at`, `updated_at`) VALUES
(11, 'Bangladeshi Taka', 'BDT', '৳', 1, '2025-09-20 16:33:08', '2025-09-20 16:33:08');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `phone`, `address`, `created_at`, `updated_at`) VALUES
(1, 'Walking Customer', NULL, NULL, '2025-09-20 16:33:07', '2025-09-20 16:33:07');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `forget_passwords`
--

CREATE TABLE `forget_passwords` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `otp` int DEFAULT NULL,
  `failed_attempt` smallint NOT NULL DEFAULT '0',
  `token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suspend_duration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `resent_count` smallint NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_05_11_051813_create_forget_passwords_table', 1),
(6, '2023_07_18_170442_create_permission_tables', 1),
(7, '2024_09_10_161412_create_categories_table', 1),
(8, '2024_09_10_161420_create_brands_table', 1),
(9, '2024_09_10_161421_create_units_table', 1),
(10, '2024_09_10_161422_create_products_table', 1),
(11, '2024_09_10_161609_create_pos_carts_table', 1),
(12, '2024_09_10_161620_create_customers_table', 1),
(13, '2024_09_10_161625_create_orders_table', 1),
(14, '2024_09_10_161633_create_order_products_table', 1),
(15, '2024_10_15_144038_create_order_transactions_table', 1),
(16, '2024_10_16_123030_create_suppliers_table', 1),
(17, '2024_10_16_173030_create_purchases_table', 1),
(18, '2024_10_16_190049_create_purchase_items_table', 1),
(19, '2024_10_31_105132_create_currencies_table', 1),
(20, '2025_03_24_105855_modify_discount_columns_in_products_table', 1),
(21, '2025_09_22_211115_create_boards_table', 2),
(22, '2025_09_22_211511_create_bookings_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 3);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `discount` double NOT NULL DEFAULT '0',
  `sub_total` double NOT NULL DEFAULT '0' COMMENT 'sumOf(total) from order_products table',
  `total` double NOT NULL DEFAULT '0' COMMENT 'sub_total - discount',
  `paid` double NOT NULL DEFAULT '0' COMMENT 'customer paid amount',
  `due` double NOT NULL DEFAULT '0' COMMENT 'total - paid',
  `note` text COLLATE utf8mb4_unicode_ci,
  `is_returned` tinyint(1) NOT NULL DEFAULT '0',
  `status` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `customer_id`, `discount`, `sub_total`, `total`, `paid`, `due`, `note`, `is_returned`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 100.87, 1076.87, 976, 976, -0, NULL, 0, 1, '2025-09-20 16:41:28', '2025-09-20 16:41:28'),
(2, 1, 1, 10, 196.8, 186.8, 186, 0.8, NULL, 0, 0, '2025-09-22 14:15:00', '2025-09-22 14:15:00'),
(3, 1, 1, 0, 49.2, 49.2, 0, 49.2, NULL, 0, 0, '2025-09-22 15:55:10', '2025-09-22 15:55:10');

-- --------------------------------------------------------

--
-- Table structure for table `order_products`
--

CREATE TABLE `order_products` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `price` double NOT NULL DEFAULT '0',
  `purchase_price` double NOT NULL DEFAULT '0',
  `discount` double NOT NULL DEFAULT '0',
  `sub_total` double NOT NULL DEFAULT '0',
  `total` double NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_products`
--

INSERT INTO `order_products` (`id`, `order_id`, `product_id`, `quantity`, `price`, `purchase_price`, `discount`, `sub_total`, `total`, `created_at`, `updated_at`) VALUES
(1, 1, 32, 1, 653, 364, 96, 653, 557, '2025-09-20 16:41:28', '2025-09-20 16:41:28'),
(2, 1, 38, 1, 559, 176, 39.13, 559, 519.87, '2025-09-20 16:41:28', '2025-09-20 16:41:28'),
(3, 2, 44, 4, 984, 230, 3739.2, 3936, 196.8, '2025-09-22 14:15:00', '2025-09-22 14:15:00'),
(4, 3, 44, 1, 984, 230, 934.8, 984, 49.2, '2025-09-22 15:55:10', '2025-09-22 15:55:10');

-- --------------------------------------------------------

--
-- Table structure for table `order_transactions`
--

CREATE TABLE `order_transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `amount` double(10,2) UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `paid_by` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'bank,cash,card',
  `transaction_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_transactions`
--

INSERT INTO `order_transactions` (`id`, `amount`, `order_id`, `customer_id`, `user_id`, `paid_by`, `transaction_id`, `created_at`, `updated_at`) VALUES
(1, 976.00, 1, 1, 1, 'cash', NULL, '2025-09-20 16:41:28', '2025-09-20 16:41:28'),
(2, 186.00, 2, 1, 1, 'cash', NULL, '2025-10-02 14:15:00', '2025-09-22 14:15:00');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'dashboard_view', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(2, 'customer_create', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(3, 'customer_view', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(4, 'customer_update', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(5, 'customer_delete', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(6, 'customer_sales', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(7, 'supplier_view', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(8, 'supplier_create', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(9, 'supplier_update', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(10, 'supplier_delete', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(11, 'product_create', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(12, 'product_view', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(13, 'product_update', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(14, 'product_delete', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(15, 'product_import', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(16, 'brand_create', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(17, 'brand_view', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(18, 'brand_update', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(19, 'brand_delete', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(20, 'category_create', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(21, 'category_view', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(22, 'category_update', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(23, 'category_delete', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(24, 'unit_create', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(25, 'unit_view', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(26, 'unit_update', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(27, 'unit_delete', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(28, 'sale_create', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(29, 'sale_view', 'web', '2025-09-20 16:33:10', '2025-09-20 16:33:10'),
(30, 'sale_update', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(31, 'sale_delete', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(32, 'purchase_create', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(33, 'purchase_view', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(34, 'purchase_update', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(35, 'purchase_delete', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(36, 'reports_summary', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(37, 'reports_sales', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(38, 'reports_inventory', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(39, 'currency_create', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(40, 'currency_view', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(41, 'currency_update', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(42, 'currency_delete', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(43, 'currency_set_default', 'web', '2025-09-20 16:33:11', '2025-09-20 16:33:11'),
(44, 'role_create', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(45, 'role_view', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(46, 'role_update', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(47, 'role_delete', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(48, 'permission_view', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(49, 'user_create', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(50, 'user_view', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(51, 'user_update', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(52, 'user_delete', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(53, 'user_suspend', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(54, 'website_settings', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(55, 'contact_settings', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(56, 'socials_settings', 'web', '2025-09-20 16:33:12', '2025-09-20 16:33:12'),
(57, 'style_settings', 'web', '2025-09-20 16:33:13', '2025-09-20 16:33:13'),
(58, 'custom_settings', 'web', '2025-09-20 16:33:13', '2025-09-20 16:33:13'),
(59, 'notification_settings', 'web', '2025-09-20 16:33:13', '2025-09-20 16:33:13'),
(60, 'website_status_settings', 'web', '2025-09-20 16:33:13', '2025-09-20 16:33:13'),
(61, 'invoice_settings', 'web', '2025-09-20 16:33:13', '2025-09-20 16:33:13'),
(62, 'product_purchase', 'web', '2025-09-20 16:33:14', '2025-09-20 16:33:14'),
(63, 'sale_edit', 'web', '2025-09-20 16:33:14', '2025-09-20 16:33:14');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pos_carts`
--

CREATE TABLE `pos_carts` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pos_carts`
--

INSERT INTO `pos_carts` (`id`, `product_id`, `user_id`, `quantity`, `created_at`, `updated_at`) VALUES
(13, 44, 1, 1, '2025-09-22 16:16:36', '2025-09-22 16:16:36');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `brand_id` bigint UNSIGNED DEFAULT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `price` double(10,2) NOT NULL DEFAULT '0.00',
  `discount` double(10,2) DEFAULT NULL,
  `discount_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_price` double(10,2) NOT NULL DEFAULT '0.00',
  `quantity` int NOT NULL DEFAULT '0',
  `expire_date` date DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `image`, `name`, `slug`, `sku`, `description`, `category_id`, `brand_id`, `unit_id`, `price`, `discount`, `discount_type`, `purchase_price`, `quantity`, `expire_date`, `status`, `created_at`, `updated_at`) VALUES
(1, '', 'Lou Abshire', 'sed-quia-delectus-modi-eum-ut-enim-dolorum', 'd82a9652-f02f-3f37-9b17-9128b370e89f', 'Aliquid consequatur ex aut ea non harum. Enim quia impedit voluptatem molestias voluptas praesentium cumque nihil. Reprehenderit ratione molestiae soluta odio. Pariatur corrupti fuga ad veritatis aperiam ipsam. Et rerum exercitationem ex sit illo.', 6, 7, 2, 479.00, 62.00, 'fixed', 570.00, 0, '2025-12-22', 1, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(2, '', 'Harold Armstrong', 'sunt-ut-adipisci-laborum-non-omnis-possimus-sit-doloremque', 'c01bddc8-2dff-33e8-b640-8ccfb90a87b4', 'Ipsam fugit laudantium non et. Unde reiciendis blanditiis tempore porro sunt. Perspiciatis impedit aut voluptatem animi pariatur. Consectetur architecto inventore amet nihil culpa reiciendis et. Nulla pariatur quo corrupti.', 3, 9, 2, 389.00, 26.00, 'percentage', 778.00, 0, '2025-10-24', 1, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(3, '', 'Pierce Macejkovic', 'ex-esse-itaque-saepe', '8ee7549c-0557-3fe7-99f6-027726e7420e', 'Dolor velit sed praesentium veritatis quos vel. Et quam iste aliquid harum. Provident non soluta voluptatibus et consequatur fugit enim. Doloribus enim occaecati ut facilis laudantium.', 10, 8, 5, 149.00, 66.00, 'fixed', 645.00, 6, '2026-06-20', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:17'),
(4, '', 'Jacinto Sporer', 'aut-dolores-nihil-consequuntur-laboriosam-delectus', '2c10e936-b1a1-3a63-bbfe-61ec626c2dba', 'Recusandae et delectus rem vel consequuntur impedit explicabo. Et animi sit saepe repellat earum excepturi. Qui nisi sed voluptate similique voluptas aut consequatur.', 2, 5, 6, 784.00, 43.00, 'fixed', 374.00, 0, '2025-10-08', 1, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(5, '', 'Natalia Lakin', 'id-eos-aliquid-autem-accusamus-officia-hic-in', '5aba4c32-b0fc-3adb-bb7f-ec4738559f7e', 'Et nobis voluptatem explicabo eos dolor quas quo sequi. Accusamus tempora quibusdam illo rerum sit voluptas saepe commodi. Illum deserunt quisquam quo dolor culpa voluptates. Ut ea at voluptatum in necessitatibus est.', 1, 5, 3, 349.00, 66.00, 'fixed', 149.00, 3, '2025-11-18', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:17'),
(6, 'media/products/1758392319_mojo_soft_drinks_1_liter_1.jpg', 'Ariel Okuneva', 'est-error-beatae-aliquam', '32d68c4f-e357-33f9-9605-b42a682ba338', 'Maiores a mollitia facere sit voluptatem. Illo non autem enim assumenda. Earum illo non facilis aut natus.', 6, 10, 2, 512.00, 92.00, 'fixed', 395.00, 6, '2025-11-11', 0, '2025-09-20 16:33:15', '2025-09-20 18:18:39'),
(7, '', 'Garfield Reichel', 'sed-veritatis-sunt-sunt-fugit-quia-hic-facere', '91df59be-8c26-3b25-b1ef-75060c58947e', 'Perferendis autem earum recusandae maxime laborum earum sit. Vitae soluta omnis quod facere sint sint. Nam molestias inventore quasi at sint sit ducimus.', 6, 5, 6, 770.00, 46.00, 'fixed', 114.00, 2, '2026-02-27', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:17'),
(8, '', 'Prof. Lamont Kuhlman', 'fugit-voluptates-beatae-nam-sint-tempora', '8a15475f-e67f-3c63-aa9b-979808b0a61d', 'Minima quia est et dicta minima dolores qui. Nobis nam repudiandae eius eaque officia dolores adipisci. Fugiat excepturi iure est adipisci fugiat id.', 10, 8, 6, 174.00, 22.00, 'fixed', 821.00, 1, '2025-12-18', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:17'),
(9, '', 'Dr. Cornell Stoltenberg MD', 'laudantium-in-similique-consequatur-iste-et-rerum-architecto', '4f8b6a83-087c-39d7-97da-66363af45f19', 'Fugit quae debitis eum eligendi autem autem. Incidunt iure et explicabo. Pariatur praesentium atque sit distinctio. Enim reiciendis odit aut sit.', 10, 5, 2, 554.00, 37.00, 'percentage', 375.00, 0, '2026-01-11', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(10, '', 'Vesta Bednar', 'debitis-ut-et-consequatur', '560592c3-9a7c-3726-b5b7-bce120568755', 'Et optio sequi vero. Aut qui aut qui quis quasi. Vel magnam illo nulla perferendis nihil magni.', 4, 2, 1, 289.00, 98.00, 'percentage', 310.00, 10, '2026-05-26', 0, '2025-09-20 16:33:15', '2025-09-20 18:11:43'),
(11, '', 'Barry Hammes', 'saepe-laboriosam-quas-ipsam-mollitia-eveniet-aperiam-recusandae', 'a4a9284f-5a07-33ff-887c-520684bdd1cf', 'Reiciendis est quaerat ut tenetur asperiores. Nostrum sint eos consectetur id est dicta. Officiis voluptatem vel tenetur ratione qui reiciendis sequi.', 6, 8, 3, 820.00, 59.00, 'percentage', 123.00, 10, '2026-02-24', 1, '2025-09-20 16:33:15', '2025-09-20 16:33:17'),
(12, '', 'Kelley Block DVM', 'sed-doloribus-ipsum-libero-voluptatem-quam-voluptatem', '3b4139f6-aeac-324a-91a7-000511dffa42', 'Tempora enim dolor asperiores odio vero illo aut. Dolore labore fuga repellat dicta. Aut maxime id aperiam. Eligendi eveniet in odit voluptates ea illum modi.', 6, 1, 4, 434.00, 4.00, 'percentage', 878.00, 0, '2025-12-24', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(13, '', 'Prof. Velva Purdy', 'aut-rerum-non-et-facilis-illum', '61b89178-8e96-3fb9-a32f-fd71f684492f', 'In culpa quos nulla qui eos architecto est. Officiis quia quidem quis aperiam quas nisi. Quidem perferendis autem magni quisquam consequatur architecto sit. Suscipit ut ipsam dolor neque omnis reprehenderit consequatur.', 2, 10, 2, 911.00, 62.00, 'percentage', 495.00, 0, '2026-07-11', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(14, '', 'Mr. Andrew Hilpert', 'quia-culpa-qui-enim-qui-tempora-maiores-rerum-eligendi', '309d64ad-7812-35d6-a5e1-7cc7648a35ec', 'Ipsa molestias sunt facilis quia quis est quidem et. Eveniet exercitationem reprehenderit quisquam sit. Sunt ea est quia at eveniet ipsam. Velit eaque suscipit quam qui. Quis at eveniet consectetur maiores.', 1, 2, 5, 711.00, 43.00, 'fixed', 68.00, 7, '2026-06-03', 1, '2025-09-20 16:33:15', '2025-09-20 16:33:17'),
(15, '', 'Wellington Mills', 'commodi-aspernatur-deleniti-adipisci-illum-asperiores-autem-et', 'dfac685e-ac54-32e1-9140-5ae39ab75914', 'Et illo omnis rerum beatae quos. Provident cumque consequatur quae tenetur omnis molestiae. Qui iste doloremque magni quisquam laboriosam expedita vero.', 2, 6, 5, 928.00, 29.00, 'fixed', 157.00, 0, '2026-08-27', 1, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(16, '', 'Luther Pfeffer', 'et-ratione-velit-atque', '000cf0c2-1c96-3e82-a367-9e2eae6042e9', 'Consequatur id molestias aut enim qui dolorum. Consequatur consequatur inventore repudiandae pariatur ipsam sit at vel. Id ullam autem enim qui minus.', 5, 10, 2, 567.00, 35.00, 'percentage', 119.00, 1, '2026-08-08', 1, '2025-09-20 16:33:15', '2025-09-20 16:33:17'),
(17, '', 'Emelie Kemmer', 'et-molestiae-sequi-illo-vel', '910fa52b-efcc-3f9f-a886-75e64dab81c7', 'Quos voluptatem reprehenderit laborum suscipit ipsa. Et ducimus et voluptatibus velit ea. Aut quia consequatur quis repellendus optio quas. Sint quisquam autem suscipit omnis corrupti vel reiciendis mollitia.', 10, 3, 5, 736.00, 6.00, 'percentage', 292.00, 0, '2025-12-23', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(18, '', 'Prof. Gretchen Gusikowski', 'sapiente-quibusdam-nesciunt-assumenda-eum-aut', 'a46356b0-810f-3180-b0e3-e854261d119c', 'Rerum aut esse officia rem sequi. Modi tempora natus voluptatem expedita est quam. Rerum pariatur quis sed necessitatibus.', 6, 5, 3, 686.00, 4.00, 'percentage', 258.00, 0, '2026-04-14', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(19, '', 'Efren Bogan', 'molestiae-sit-molestiae-officiis-rem-placeat', '57d9e515-0473-3165-bef9-8cadfcb6fe12', 'Voluptatem dignissimos sapiente qui dolore quo fugit. Nobis quidem non aut voluptatem sed voluptas. Placeat sit qui voluptatibus sapiente.', 3, 2, 3, 111.00, 61.00, 'fixed', 658.00, 8, '2026-01-12', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:17'),
(20, '', 'Jerel Hermiston', 'aliquam-voluptas-cumque-impedit-natus-quibusdam-laboriosam-quod-sunt', 'c2f78c2e-23de-38c9-b2b0-c7fcce655357', 'Enim eveniet quia eveniet est ut labore sit molestiae. Voluptate odit eveniet exercitationem sunt. Alias ipsa ipsa reprehenderit dignissimos rerum. Exercitationem dolores quo aperiam est dicta commodi.', 3, 2, 6, 252.00, 58.00, 'percentage', 240.00, 0, '2026-07-21', 1, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(21, '', 'Miss Mina Pfeffer', 'saepe-dicta-eos-aliquid-laborum-impedit-fuga-dolores', 'f853f298-64dd-32e8-9cf1-ec09b3a5b080', 'Quod rerum aliquid dolore rerum. Minima nihil cupiditate ea repellendus cum et tenetur. Sed eaque aut saepe dolorem veritatis dolores.', 9, 9, 3, 510.00, 24.00, 'percentage', 505.00, 0, '2026-01-31', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(22, '', 'Mr. Garrick Becker', 'mollitia-aut-rerum-veritatis-eveniet-et-corrupti-dolorem-voluptatum', 'c2829c26-0cda-397f-95f6-02318677cc95', 'Aut ea aut incidunt delectus blanditiis atque animi. Nam autem magnam quia sed est facilis. Quasi dicta tempore et soluta et eligendi dolores sunt. Aut reprehenderit nesciunt modi cupiditate.', 7, 5, 1, 620.00, 52.00, 'percentage', 2.00, 0, '2026-05-07', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(23, '', 'Velda Hand', 'est-quibusdam-dolorem-optio-quae-est', 'ed4f468b-269e-35a2-a590-2e18e19ef24f', 'Occaecati sapiente quibusdam aut nostrum voluptate qui. Dolores natus nihil deleniti ut est.', 8, 5, 4, 828.00, 83.00, 'percentage', 256.00, 0, '2026-05-13', 1, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(24, '', 'Millie Kemmer', 'sit-quis-voluptates-magni-aspernatur-quas-quisquam', '16c16c86-e61e-317a-8fec-6dd4b78f29e2', 'Eos voluptas quae blanditiis et ea. Voluptatem ratione assumenda facilis dicta commodi iure. Quis quis quo corrupti.', 5, 7, 2, 625.00, 46.00, 'fixed', 486.00, 2, '2026-01-18', 1, '2025-09-20 16:33:15', '2025-09-20 16:33:17'),
(25, '', 'Lyda Swaniawski', 'adipisci-ea-corrupti-et', '8be68c83-e195-3f56-aca4-7f508f3c3da2', 'Autem temporibus aut animi consequatur ex numquam. Assumenda rerum consectetur et fugiat. Qui ipsa qui vel.', 7, 5, 5, 354.00, 34.00, 'fixed', 860.00, 0, '2026-01-07', 0, '2025-09-20 16:33:15', '2025-09-20 16:33:15'),
(26, '', 'Irving Stoltenberg Sr.', 'aliquam-distinctio-sit-nihil-consequatur-dolores', '024ed394-d6b4-3cdd-a30a-5754b6ed8882', 'Et dolorum ut impedit quo quo esse voluptate. Sequi ratione quam qui amet molestiae fugit eveniet. Rem illo facere assumenda consequuntur eaque et reiciendis. Animi earum omnis aut sit totam.', 10, 10, 2, 866.00, 49.00, 'fixed', 612.00, 5, '2026-06-01', 0, '2025-09-20 16:33:16', '2025-09-20 16:33:17'),
(27, 'media/products/1758392529_360_F_224404329_KrZ69DD38fjb4zYKL01AKCy46zALlkWv.jpg', 'Toby Bednar', 'illum-aliquid-consequatur-amet', '8ed1531f-ce37-3f17-9a29-f0734721f9d9', 'Sed porro vel in culpa tenetur asperiores. Impedit esse iusto accusantium sequi. Optio sit dolor quia velit culpa omnis. Aut iusto quia modi quibusdam ut.', 6, 6, 3, 378.00, 14.00, 'percentage', 103.00, 0, '2026-02-14', 1, '2025-09-20 16:33:16', '2025-09-20 18:22:09'),
(28, '', 'Ms. Marlee Bergnaum DVM', 'eaque-ipsam-est-est-perspiciatis', '8afdf6ca-d388-3fac-af4b-bd4a8d7b2b36', 'Molestiae ipsa porro et qui ad ex. Molestias dolor et laudantium sit et. Magni perspiciatis quisquam et eos ut. Sapiente aut voluptatem quis ex qui assumenda.', 7, 1, 3, 322.00, 11.00, 'percentage', 358.00, 5, '2025-12-01', 0, '2025-09-20 16:33:16', '2025-09-20 16:33:17'),
(29, '', 'Prof. Erika Marvin', 'magnam-officiis-reiciendis-fugiat-dolores-eius-tempora', '797eebd5-adfb-354d-93ac-88e53ed19ca4', 'Qui eum voluptatibus qui sint natus. Voluptas asperiores aut nemo eveniet. Aliquam beatae quos vel omnis ut aut illo id. Aliquid consequatur voluptatem fugiat accusantium et.', 10, 5, 1, 714.00, 96.00, 'percentage', 316.00, 0, '2026-02-18', 0, '2025-09-20 16:33:16', '2025-09-20 16:33:16'),
(30, '', 'Noble Satterfield', 'voluptatem-in-modi-molestiae-distinctio-officia', '607c4d8f-2bc1-38e8-805a-e8464a17ad78', 'Dolor dolorem dolor dolor nam expedita enim. Fugit ipsum velit sint nisi velit quia. Harum qui tenetur cupiditate in natus iusto velit. Necessitatibus recusandae est a ipsam consectetur. Est labore doloribus aut similique excepturi dolor repellendus.', 3, 5, 4, 799.00, 69.00, 'fixed', 774.00, 0, '2026-07-27', 1, '2025-09-20 16:33:16', '2025-09-20 16:33:16'),
(31, '', 'Shaniya Marvin', 'tempora-reiciendis-et-quod-sunt-voluptas-dolorem-nulla-corrupti', 'b2a5b8f7-1225-3f16-8409-016c8224df73', 'Non est reiciendis facere nobis rerum magnam dolore. Odio repellat quidem a qui voluptas et. Possimus facilis beatae non ratione delectus.', 7, 10, 4, 268.00, 32.00, 'percentage', 826.00, 0, '2026-06-06', 1, '2025-09-20 16:33:16', '2025-09-20 16:33:16'),
(32, '', 'Dr. Lamar Mills III', 'ut-tenetur-eum-quis-dolores-quia-dolores', '5b459516-ce9e-306f-b3c7-e8d267e57fec', 'Consequatur aspernatur odio nulla quas quas. Sequi et ea ut quo non qui at. Cum fuga totam ut aliquid nostrum repellendus natus.', 4, 5, 6, 653.00, 96.00, 'fixed', 364.00, 5, '2026-03-08', 1, '2025-09-20 16:33:16', '2025-09-20 16:41:28'),
(33, '', 'Ms. Linnea Barrows I', 'ipsum-omnis-illo-adipisci-ut-ut-nobis', '10daff0b-2283-375d-aa22-e31053abf5a0', 'Quis et eligendi voluptatem debitis veritatis labore. Voluptatum nam fuga expedita corrupti quas sint quia. Consequuntur voluptas hic magnam error.', 5, 8, 2, 868.00, 51.00, 'fixed', 884.00, 6, '2026-06-21', 1, '2025-09-20 16:33:16', '2025-09-20 16:33:17'),
(34, '', 'Sydni Predovic Sr.', 'esse-maxime-aut-perspiciatis-veritatis-ullam-nostrum', '252945bb-3d8f-3ceb-9519-791cc266ad60', 'Cum voluptatem ab excepturi sapiente harum et nemo. Omnis sed qui eos qui aut animi impedit ut. Ut reprehenderit magni sit.', 8, 2, 2, 970.00, 25.00, 'percentage', 135.00, 5, '2025-12-13', 1, '2025-09-20 16:33:16', '2025-09-20 16:33:17'),
(35, '', 'Prof. Aliya Vandervort MD', 'animi-autem-quis-ad-sunt', '5acab8d5-8f37-3ba4-84d5-6ac4b8e1b63b', 'Facilis doloribus ad voluptatem soluta. Pariatur blanditiis esse perspiciatis perferendis vel. Corporis fugit nisi distinctio et maiores tempore necessitatibus.', 10, 6, 4, 738.00, 39.00, 'percentage', 476.00, 6, '2026-02-09', 0, '2025-09-20 16:33:16', '2025-09-20 16:33:17'),
(36, '', 'Charity Maggio PhD', 'harum-nihil-et-hic', 'c7d8b4bb-3d20-3ab3-b873-dc5df210ed77', 'Et enim ut ea asperiores consequuntur. Esse ut commodi beatae quia autem ipsam at. Aperiam veniam neque repellendus cumque aut omnis. Similique omnis molestiae id consequatur assumenda.', 4, 7, 1, 236.00, 7.00, 'percentage', 92.00, 15, '2026-04-18', 0, '2025-09-20 16:33:16', '2025-09-20 16:33:17'),
(37, '', 'Mr. Laurel White', 'impedit-provident-temporibus-qui-quis-maxime-molestiae', '021c1141-591e-3c24-af7d-e043a3246e20', 'Alias aliquid exercitationem aliquam quae. Recusandae et et reprehenderit quia et sed. Rem non reprehenderit veniam aliquam perferendis dolor. Beatae mollitia qui ipsa officia voluptas.', 3, 7, 6, 997.00, 58.00, 'percentage', 529.00, 4, '2025-12-13', 1, '2025-09-20 16:33:16', '2025-09-20 16:33:17'),
(38, '', 'Jailyn Lang', 'deleniti-ut-et-unde-et-ducimus-repudiandae-qui', 'f6ef32e6-6c0c-3c2f-8882-2428f069f923', 'Officia quod quia quod sunt. Numquam veniam vel cum at fuga dolorem quas. Voluptate adipisci molestias repudiandae sit quaerat aut rerum.', 10, 9, 3, 559.00, 7.00, 'percentage', 176.00, 5, '2026-07-30', 1, '2025-09-20 16:33:16', '2025-09-20 16:41:28'),
(39, '', 'Mr. Alan Kuhic DVM', 'fugit-unde-ratione-ratione-alias-minus-eum', '1368577c-8b01-3819-8fdb-fddac1309f0f', 'Culpa distinctio inventore explicabo nihil ut et quia quis. Magnam ipsam quaerat illum. Sit ut vel eveniet qui quos ad autem est.', 10, 2, 2, 595.00, 86.00, 'percentage', 41.00, 2, '2026-05-04', 0, '2025-09-20 16:33:16', '2025-09-20 16:33:17'),
(40, '', 'Mrs. Gina Reichel', 'perferendis-laborum-quia-dolorum', 'f7a0c06b-460c-3f56-97ad-7e9bd4a5ed4d', 'Omnis non et et tenetur ex quas. Dignissimos aliquid expedita exercitationem. Nisi consequatur quae voluptatibus et quae velit odit.', 6, 7, 5, 242.00, 68.00, 'fixed', 297.00, 1, '2025-12-10', 1, '2025-09-20 16:33:16', '2025-09-20 16:33:17'),
(41, '', 'Ova Zulauf', 'et-qui-est-qui-ut-velit-ducimus-dolores', '4a9439e4-5020-39ca-8a19-d28e0c6bba5b', 'Magni et animi necessitatibus esse nisi. Beatae vero corporis voluptatem excepturi porro repudiandae porro veniam. Sapiente est consequatur dolor laborum. Sit dolorem nobis ex quia provident assumenda. Sed est nam expedita placeat autem.', 4, 3, 4, 336.00, 51.00, 'fixed', 95.00, 0, '2026-07-01', 0, '2025-09-20 16:33:16', '2025-09-20 16:33:16'),
(42, '', 'Ms. Leola Roob II', 'et-quis-id-recusandae-voluptas-iste-rerum', '3d6c1ad1-efbe-382e-a83a-227fe3f18b02', 'Voluptatem in quia ipsa cum est hic. Reprehenderit illo ut ad dolorem ipsam. Ab est aut dolorem corporis rerum facere ut. Omnis quod et est nihil.', 2, 1, 6, 820.00, 34.00, 'fixed', 135.00, 0, '2026-03-26', 1, '2025-09-20 16:33:16', '2025-09-20 16:33:16'),
(43, '', 'Marina Hill', 'id-vel-dolorem-quo-doloribus', 'd7e38021-6dd9-3a50-9ff3-a377bf831cbd', 'Sequi ea repellat voluptatem quos id laborum. Expedita numquam occaecati aut voluptas reiciendis.', 5, 5, 6, 650.00, 40.00, 'percentage', 1.00, 0, '2026-02-26', 1, '2025-09-20 16:33:16', '2025-09-20 16:33:16'),
(44, 'media/products/1758392378_mojo_soft_drinks_1_liter_1.jpg', 'Berry Satterfield', 'rerum-facilis-fugit-quia-quae-occaecati', 'f759b2f2-da6d-30e8-b950-463dc3d517b8', 'Dolores placeat nemo eveniet quod omnis nulla. Et ex natus magni nam. Velit totam et in labore. Facere est nam pariatur dicta.', 5, 9, 5, 984.00, 95.00, 'percentage', 230.00, 5, '2026-01-29', 1, '2025-09-20 16:33:16', '2025-09-22 15:55:10'),
(45, '', 'Antonia Frami', 'facilis-voluptas-quidem-non-accusantium-dolores-autem-quia', '2098e9a6-eb06-371d-a37e-2526a63ec96f', 'Fuga eos sed quod qui vel delectus corrupti. Pariatur voluptatibus repudiandae nihil quos consequatur porro corrupti. Id vel reiciendis omnis velit cupiditate.', 4, 10, 6, 957.00, 53.00, 'percentage', 538.00, 0, '2026-04-21', 0, '2025-09-20 16:33:16', '2025-09-20 16:33:16'),
(46, '', 'Aidan Morar', 'consectetur-repudiandae-vel-ut-et', '9bc23708-9b33-3d6c-adc5-8991818da09c', 'Sint ea voluptatum ab ullam ipsum delectus. Harum consequatur est non non. Quia aut perspiciatis et nam perspiciatis voluptate eum. Enim porro tenetur voluptatum corrupti delectus.', 1, 1, 4, 630.00, 47.00, 'fixed', 752.00, 0, '2026-06-29', 1, '2025-09-20 16:33:16', '2025-09-20 16:33:16'),
(47, '', 'Ms. Lacy White', 'est-aperiam-consequatur-qui', 'd11bd01f-c445-3805-bf94-596951f42a5e', 'Nam debitis est dolores quod. Suscipit in harum eum voluptates porro consequuntur laborum fugit. Vitae fugit voluptatum ipsam voluptas velit. Sapiente dolorum itaque quia.', 2, 5, 5, 320.00, 55.00, 'percentage', 817.00, 0, '2025-11-11', 0, '2025-09-20 16:33:16', '2025-09-20 16:33:16'),
(48, '', 'Dejuan Hermann', 'dicta-odit-veniam-sit-ad', '78e6dee2-5ca4-31c0-bb4b-3841c98749a7', 'Distinctio molestiae labore blanditiis rerum sed est maxime. Nihil porro quibusdam sint distinctio. Dicta sit quia et mollitia. Fuga autem quis porro quia.', 5, 9, 3, 862.00, 78.00, 'fixed', 856.00, 7, '2025-10-19', 0, '2025-09-20 16:33:16', '2025-09-20 16:33:17'),
(49, '', 'Miss Estella Kohler', 'eum-eum-sit-enim-rerum-nobis-vel-ut', 'c20c82d8-824c-3de5-a0f2-153fcfe0d70b', 'Accusantium mollitia similique cum velit dolor perspiciatis minima aut. Deleniti iste fugit doloribus repellat cum recusandae eos. Fugiat inventore ab ipsum perferendis possimus voluptate totam.', 5, 3, 5, 582.00, 88.00, 'percentage', 736.00, 5, '2026-03-03', 1, '2025-09-20 16:33:16', '2025-09-20 16:33:17'),
(50, '', 'Mrs. Eudora Leuschke', 'veritatis-earum-ut-autem-accusamus-omnis', '871b3e75-8492-3178-9462-b2eec34112ff', 'Dolorem eum assumenda ea et. Id debitis excepturi qui quidem. Quia debitis ratione architecto sapiente sapiente quis ut eum. Velit voluptatem odio in tenetur qui.', 1, 9, 3, 455.00, 22.00, 'percentage', 356.00, 0, '2026-07-31', 1, '2025-09-20 16:33:16', '2025-09-20 16:33:16');

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` bigint UNSIGNED NOT NULL,
  `supplier_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `sub_total` double(10,2) NOT NULL DEFAULT '0.00',
  `tax` double(10,2) NOT NULL DEFAULT '0.00',
  `discount_value` double(10,2) NOT NULL DEFAULT '0.00',
  `discount_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fixed',
  `shipping` double(10,2) NOT NULL DEFAULT '0.00',
  `grand_total` double(10,2) NOT NULL DEFAULT '0.00',
  `status` tinyint NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchases`
--

INSERT INTO `purchases` (`id`, `supplier_id`, `user_id`, `sub_total`, `tax`, `discount_value`, `discount_type`, `shipping`, `grand_total`, `status`, `date`, `created_at`, `updated_at`) VALUES
(1, 6, 3, 2592.00, 6.00, 15.00, 'fixed', 15.00, 2747.52, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(2, 5, 1, 4554.00, 11.00, 10.00, 'fixed', 19.00, 5063.94, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(3, 3, 2, 4424.00, 6.00, 31.00, 'fixed', 13.00, 4671.44, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(4, 2, 1, 818.00, 7.00, 7.00, 'fixed', 13.00, 881.26, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(5, 7, 1, 6125.00, 9.00, 17.00, 'fixed', 27.00, 6686.25, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(6, 2, 1, 4221.00, 15.00, 30.00, 'fixed', 16.00, 4840.15, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(7, 3, 1, 1148.00, 6.00, 33.00, 'fixed', 18.00, 1201.88, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(8, 1, 2, 9272.00, 13.00, 22.00, 'fixed', 13.00, 10468.36, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(9, 7, 3, 12347.00, 9.00, 9.00, 'fixed', 10.00, 13459.23, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(10, 8, 3, 768.00, 12.00, 19.00, 'fixed', 19.00, 860.16, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(11, 2, 1, 3100.00, 0.00, 0.00, 'fixed', 0.00, 3100.00, 1, '2025-09-19 18:00:00', '2025-09-20 18:11:43', '2025-09-20 18:11:43'),
(12, 1, 1, 2300.00, 0.00, 0.00, 'fixed', 0.00, 2300.00, 1, '2025-09-20 18:00:00', '2025-09-20 18:24:28', '2025-09-20 18:24:28');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_items`
--

CREATE TABLE `purchase_items` (
  `id` bigint UNSIGNED NOT NULL,
  `purchase_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `purchase_price` double(10,2) NOT NULL DEFAULT '0.00',
  `price` double(10,2) NOT NULL DEFAULT '0.00',
  `quantity` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_items`
--

INSERT INTO `purchase_items` (`id`, `purchase_id`, `product_id`, `purchase_price`, `price`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 1, 14, 68.00, 711.00, 7, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(2, 1, 37, 529.00, 997.00, 4, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(3, 2, 6, 395.00, 512.00, 6, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(4, 2, 32, 364.00, 653.00, 6, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(5, 3, 49, 736.00, 582.00, 5, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(6, 3, 5, 149.00, 349.00, 3, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(7, 3, 40, 297.00, 242.00, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(8, 4, 39, 41.00, 595.00, 2, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(9, 4, 36, 92.00, 236.00, 8, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(10, 5, 33, 884.00, 868.00, 6, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(11, 5, 8, 821.00, 174.00, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(12, 6, 35, 476.00, 738.00, 2, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(13, 6, 11, 123.00, 820.00, 10, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(14, 6, 35, 476.00, 738.00, 4, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(15, 6, 34, 135.00, 970.00, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(16, 7, 38, 176.00, 559.00, 6, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(17, 7, 36, 92.00, 236.00, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(18, 8, 3, 645.00, 149.00, 6, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(19, 8, 36, 92.00, 236.00, 6, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(20, 8, 28, 358.00, 322.00, 5, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(21, 8, 26, 612.00, 866.00, 5, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(22, 9, 48, 856.00, 862.00, 7, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(23, 9, 24, 486.00, 625.00, 2, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(24, 9, 16, 119.00, 567.00, 1, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(25, 9, 19, 658.00, 111.00, 8, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(26, 10, 7, 114.00, 770.00, 2, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(27, 10, 34, 135.00, 970.00, 4, '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(28, 11, 10, 310.00, 289.00, 10, '2025-09-20 18:11:43', '2025-09-20 18:11:43'),
(29, 12, 44, 230.00, 984.00, 10, '2025-09-20 18:24:28', '2025-09-20 18:24:28');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2025-09-20 16:33:07', '2025-09-20 16:33:07'),
(2, 'cashier', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09'),
(3, 'sales_associate', 'web', '2025-09-20 16:33:09', '2025-09-20 16:33:09');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(45, 1),
(46, 1),
(47, 1),
(48, 1),
(49, 1),
(50, 1),
(51, 1),
(52, 1),
(53, 1),
(54, 1),
(55, 1),
(56, 1),
(57, 1),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(3, 2),
(11, 2),
(12, 2),
(13, 2),
(14, 2),
(15, 2),
(28, 2),
(29, 2),
(62, 2),
(28, 3),
(29, 3),
(63, 3);

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `phone`, `address`, `created_at`, `updated_at`) VALUES
(1, 'Own Supplier', '012345678', NULL, '2025-09-20 16:33:07', '2025-09-20 16:33:07'),
(2, 'Abel Larson', '1-651-829-0712', '84352 Kiehn Club\nNorth Glen, ME 84645-3240', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(3, 'Fanny Huel DDS', '+1-657-712-7198', '36652 Adams Terrace\nSouth Edwardohaven, MO 64491-5128', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(4, 'Jovani Kreiger', '1-253-687-6943', '999 Nikolaus Stream Suite 041\nProsaccoview, DC 28914', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(5, 'Felipa Osinski', '+1-903-293-0419', '5008 Friesen Streets\nShakiratown, DE 58676', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(6, 'Carlo Daugherty III', '1-484-389-0611', '11571 Willie Plains Suite 735\nMicahmouth, KY 89726-3302', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(7, 'Carson Kuphal', '+12546905564', '45790 Krystina Club\nNorth Christop, MI 64252', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(8, 'Tia Gottlieb', '+18063323647', '57901 Adriana Lake Suite 361\nIsaishire, KS 60108-0583', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(9, 'Robin McDermott I', '330.401.3253', '15060 Evie Orchard\nDuBuqueton, CA 41411', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(10, 'Hazle O\'Hara', '678.710.8033', '438 Tromp Flat Suite 049\nNorth Jovanside, NH 82470', '2025-09-20 16:33:17', '2025-09-20 16:33:17'),
(11, 'Josianne Kirlin', '+16182596948', '60494 Connelly Light Suite 557\nNorth Marcelleville, WI 85290', '2025-09-20 16:33:17', '2025-09-20 16:33:17');

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `title`, `short_name`, `created_at`, `updated_at`) VALUES
(1, 'Piece', 'pcs', '2025-09-20 16:33:08', '2025-09-20 16:33:08'),
(2, 'Kilogram', 'kg', '2025-09-20 16:33:08', '2025-09-20 16:33:08'),
(3, 'Liter', 'L', '2025-09-20 16:33:08', '2025-09-20 16:33:08'),
(4, 'Meter', 'm', '2025-09-20 16:33:08', '2025-09-20 16:33:08'),
(5, 'Dozen', 'dz', '2025-09-20 16:33:08', '2025-09-20 16:33:08'),
(6, 'Box', 'box', '2025-09-20 16:33:08', '2025-09-20 16:33:08');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profile_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_google_registered` tinyint(1) NOT NULL DEFAULT '0',
  `is_suspended` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `username`, `profile_image`, `google_id`, `is_google_registered`, `is_suspended`, `created_at`, `updated_at`) VALUES
(1, 'Mr Admin', 'pos@gmail.com', NULL, '$2a$12$tL1ZmqXgOIPXAXV9p/YAz.nfCNmE9mOh5WteALeWzAOWDsbYwIEOm', 'wLZ8xaodZHQp1pohn9we278fs8Jp6fPIx1onjs8ZDyqE9Fkv81DekhWouiEX', '68ced743950f9', NULL, NULL, 0, 0, '2025-09-20 16:33:07', '2025-10-02 08:06:48'),
(2, 'Mr Cashier', 'cashier@gmail.com', NULL, '$2a$12$tL1ZmqXgOIPXAXV9p/YAz.nfCNmE9mOh5WteALeWzAOWDsbYwIEOm', NULL, '68ced74963acb', NULL, NULL, 0, 0, '2025-09-20 16:33:13', '2025-09-20 16:33:13'),
(3, 'Mr Sales', 'sales@gmail.com', NULL, '$2a$12$tL1ZmqXgOIPXAXV9p/YAz.nfCNmE9mOh5WteALeWzAOWDsbYwIEOm', NULL, '68ced74975187', NULL, NULL, 0, 0, '2025-09-20 16:33:13', '2025-09-20 16:33:13');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `boards`
--
ALTER TABLE `boards`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `currencies_code_unique` (`code`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customers_phone_unique` (`phone`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `forget_passwords`
--
ALTER TABLE `forget_passwords`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `forget_passwords_user_id_unique` (`user_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `order_products`
--
ALTER TABLE `order_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_products_order_id_foreign` (`order_id`),
  ADD KEY `order_products_product_id_foreign` (`product_id`);

--
-- Indexes for table `order_transactions`
--
ALTER TABLE `order_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_transactions_order_id_foreign` (`order_id`),
  ADD KEY `order_transactions_customer_id_foreign` (`customer_id`),
  ADD KEY `order_transactions_user_id_foreign` (`user_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `pos_carts`
--
ALTER TABLE `pos_carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pos_carts_product_id_foreign` (`product_id`),
  ADD KEY `pos_carts_user_id_foreign` (`user_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD UNIQUE KEY `products_sku_unique` (`sku`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`),
  ADD KEY `products_unit_id_foreign` (`unit_id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchases_supplier_id_foreign` (`supplier_id`),
  ADD KEY `purchases_user_id_foreign` (`user_id`);

--
-- Indexes for table `purchase_items`
--
ALTER TABLE `purchase_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_items_purchase_id_foreign` (`purchase_id`),
  ADD KEY `purchase_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `suppliers_phone_unique` (`phone`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `boards`
--
ALTER TABLE `boards`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `forget_passwords`
--
ALTER TABLE `forget_passwords`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `order_products`
--
ALTER TABLE `order_products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `order_transactions`
--
ALTER TABLE `order_transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pos_carts`
--
ALTER TABLE `pos_carts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `purchase_items`
--
ALTER TABLE `purchase_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_products`
--
ALTER TABLE `order_products`
  ADD CONSTRAINT `order_products_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_transactions`
--
ALTER TABLE `order_transactions`
  ADD CONSTRAINT `order_transactions_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_transactions_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pos_carts`
--
ALTER TABLE `pos_carts`
  ADD CONSTRAINT `pos_carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pos_carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchases_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_items`
--
ALTER TABLE `purchase_items`
  ADD CONSTRAINT `purchase_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_items_purchase_id_foreign` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
