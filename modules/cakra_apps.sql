-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 03, 2026 at 06:21 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cakra_apps`
--

-- --------------------------------------------------------

--
-- Table structure for table `active_ingredients`
--

CREATE TABLE `active_ingredients` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `inn_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cas_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `active_ingredients`
--

INSERT INTO `active_ingredients` (`id`, `name`, `inn_name`, `cas_number`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Paracetamol', 'Acetaminophen', '103-90-2', 'Analgesik dan antipiretik', '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(2, 'Amoxicillin', 'Amoxicillin', '26787-78-0', 'Antibiotik golongan penisilin', '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(3, 'Warfarin', 'Warfarin', '81-81-2', 'Antikoagulan', '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(4, 'Ibuprofen', 'Ibuprofen', '15687-27-1', 'NSAID, analgesik dan antiinflamasi', '2026-11-20 10:00:00', '2026-11-20 10:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `cash_transactions`
--

CREATE TABLE `cash_transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `transaction_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_date` datetime NOT NULL,
  `transaction_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_type` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint UNSIGNED NOT NULL,
  `description` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ;

--
-- Dumping data for table `cash_transactions`
--

INSERT INTO `cash_transactions` (`id`, `transaction_number`, `transaction_date`, `transaction_type`, `reference_type`, `reference_id`, `description`, `amount`, `payment_method`, `created_by`, `created_at`, `organization_id`, `organization_unit_id`) VALUES
(1, 'CT20261111180850949130', '2026-11-11 18:08:50', 'in', 'sale', 8, 'Pembayaran POS POS-20261111-180848-347488', 2500.00, 'cash', 1, '2026-11-11 18:08:50', 2, 3),
(2, 'CT20261128223239889973', '2026-11-28 22:32:39', 'in', 'sale', 9, 'Pembayaran POS POS-20261128-223239-328123', 1200.00, 'cash', 1, '2026-11-28 22:32:39', 2, 3),
(3, 'CT20261129063222677289', '2026-11-29 06:32:22', 'in', 'sale', 10, 'Pembayaran POS POS-20261129-063222-764333', 6000.00, 'cash', 1, '2026-11-29 06:32:22', 2, 3),
(4, 'CT20261129174633249699', '2026-11-29 17:46:33', 'in', 'sale', 11, 'Pembayaran POS POS-20261129-174633-302699', 1332.00, 'cash', 1, '2026-11-29 17:46:33', 2, 3),
(5, 'CT20261129180543160664', '2026-11-29 18:05:43', 'in', 'sale', 12, 'Pembayaran POS POS-20261129-180543-476350', 1100.00, 'cash', 1, '2026-11-29 18:05:43', 2, 3),
(6, 'CT20261129222005230140', '2026-11-29 22:20:05', 'in', 'sale', 13, 'Pembayaran POS POS-20261129-222005-355913', 1101.00, 'cash', 1, '2026-11-29 22:20:05', 2, 3),
(7, 'CT20261201135412231727', '2026-12-01 13:54:12', 'in', 'sale', 15, 'Pembayaran POS POS-CAB-MAJ-20261201-000004', 1200.00, 'cash', 1, '2026-12-01 13:54:12', 2, 3),
(8, 'CT20261201140109280618', '2026-12-01 14:01:09', 'in', 'sale', 16, 'Pembayaran POS POS-CAB-MAJ-20261201-000005', 22800.00, 'cash', 1, '2026-12-01 14:01:09', 2, 3),
(9, 'CT20261202051017408174', '2026-12-02 05:10:17', 'in', 'sale', 17, 'Pembayaran POS POS-CAB-MAJ-20261202-000001', 22713.99, 'cash', 1, '2026-12-02 05:10:17', 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `module` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'umum',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `module`, `type`, `name`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'pharmacy', 'obat', 'Analgesik', NULL, 1, '2026-11-06 02:26:11', '2026-11-14 23:55:32'),
(2, 'pharmacy', 'obat', 'Antibiotik', NULL, 1, '2026-11-06 17:27:48', '2026-11-14 20:09:28'),
(4, 'pharmacy', 'obat', 'Vitamin', NULL, 1, '2026-11-14 20:09:39', '2026-11-14 20:09:39'),
(5, 'pharmacy', 'obat', 'Antihistamin', NULL, 1, '2026-11-14 23:39:15', '2026-11-14 23:39:15'),
(6, 'pharmacy', 'obat', 'Antihistaminaas', NULL, 1, '2026-11-14 23:39:15', '2026-11-22 21:41:13');

-- --------------------------------------------------------

--
-- Table structure for table `category_types`
--

CREATE TABLE `category_types` (
  `id` tinyint UNSIGNED NOT NULL,
  `module` varchar(30) NOT NULL,
  `code` varchar(30) NOT NULL,
  `label` varchar(50) NOT NULL,
  `sort_order` smallint UNSIGNED DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `category_types`
--

INSERT INTO `category_types` (`id`, `module`, `code`, `label`, `sort_order`, `is_active`) VALUES
(1, 'pharmacy', 'obat', 'Obat', 1, 1),
(2, 'pharmacy', 'alkes', 'Alat Kesehatan', 2, 1),
(3, 'pharmacy', 'herbal', 'Herbal', 3, 1),
(4, 'pharmacy', 'vitamin', 'Vitamin & Suplemen', 4, 1),
(5, 'pharmacy', 'kosmetik', 'Kosmetik', 5, 1),
(6, 'pharmacy', 'umum', 'Umum', 6, 1),
(7, 'minimarket', 'makanan', 'Makanan', 1, 1),
(8, 'minimarket', 'minuman', 'Minuman', 2, 1),
(9, 'minimarket', 'sembako', 'Sembako', 3, 1),
(10, 'minimarket', 'kebersihan', 'Kebersihan', 4, 1),
(11, 'minimarket', 'rumah_tangga', 'Rumah Tangga', 5, 1),
(12, 'minimarket', 'rokok', 'Rokok', 6, 1),
(13, 'minimarket', 'umum', 'Umum', 7, 1);

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `member_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `barcode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'retail',
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED DEFAULT NULL COMMENT 'NULL = dipakai bersama semua organisasi'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `code`, `member_number`, `barcode`, `name`, `customer_type`, `phone`, `email`, `address`, `is_active`, `created_by`, `updated_by`, `created_at`, `updated_at`, `organization_id`) VALUES
(1, 'CUS-001', NULL, '8889978657667', 'abce', 'grosir', '082214', 'abc@gmail.com', 'ksasa', 1, 1, 1, '2026-11-06 18:56:25', '2026-11-06 18:56:33', NULL),
(2, 'CUS-002', NULL, NULL, 'Customer 2', 'Retail', '088234221', 'customer@gmail.com', '-', 1, 1, NULL, '2026-11-29 06:34:33', '2026-11-29 06:34:33', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `customer_payments`
--

CREATE TABLE `customer_payments` (
  `id` bigint UNSIGNED NOT NULL,
  `payment_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `sale_id` bigint UNSIGNED DEFAULT NULL,
  `distribution_order_id` bigint UNSIGNED DEFAULT NULL,
  `payment_date` date NOT NULL,
  `amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_number` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ;

--
-- Dumping data for table `customer_payments`
--

INSERT INTO `customer_payments` (`id`, `payment_number`, `customer_id`, `sale_id`, `distribution_order_id`, `payment_date`, `amount`, `payment_method`, `reference_number`, `notes`, `created_by`, `created_at`, `updated_at`, `organization_id`, `organization_unit_id`) VALUES
(4, 'CP20261201135412585214', 2, 15, NULL, '2026-12-01', 1200.00, 'cash', NULL, 'Pembayaran POS POS-CAB-MAJ-20261201-000004', 1, '2026-12-01 13:54:12', NULL, 2, 3),
(5, 'CP20261202051017286561', 2, 17, NULL, '2026-12-02', 22713.99, 'cash', NULL, 'Pembayaran POS POS-CAB-MAJ-20261202-000001', 1, '2026-12-02 05:10:17', NULL, 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `deliveries`
--

CREATE TABLE `deliveries` (
  `id` bigint UNSIGNED NOT NULL,
  `delivery_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `distribution_order_id` bigint UNSIGNED NOT NULL,
  `delivery_date` date NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `recipient_name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recipient_phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address` text COLLATE utf8mb4_unicode_ci,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `deliveries`
--

INSERT INTO `deliveries` (`id`, `delivery_number`, `distribution_order_id`, `delivery_date`, `status`, `recipient_name`, `recipient_phone`, `shipping_address`, `notes`, `created_by`, `updated_by`, `created_at`, `updated_at`, `organization_id`, `organization_unit_id`) VALUES
(2, 'DLV-2026-000002', 2, '2026-11-07', 'posted', 'penerima di sekolah', '088888', 'Banuraja', 'contoh keseribu kalinya', 1, 1, '2026-11-07 00:32:54', '2026-11-07 00:38:29', 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `delivery_items`
--

CREATE TABLE `delivery_items` (
  `id` bigint UNSIGNED NOT NULL,
  `delivery_id` bigint UNSIGNED NOT NULL,
  `distribution_item_id` bigint UNSIGNED NOT NULL,
  `batch_id` bigint UNSIGNED NOT NULL,
  `quantity_dispatched` decimal(18,3) NOT NULL DEFAULT '0.000',
  `unit_price` decimal(18,2) NOT NULL DEFAULT '0.00',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `delivery_items`
--

INSERT INTO `delivery_items` (`id`, `delivery_id`, `distribution_item_id`, `batch_id`, `quantity_dispatched`, `unit_price`, `created_at`, `updated_at`) VALUES
(1, 2, 2, 1, 1.000, 2250.00, '2026-11-07 00:38:29', '2026-11-07 00:38:29');

-- --------------------------------------------------------

--
-- Table structure for table `distribution_items`
--

CREATE TABLE `distribution_items` (
  `id` bigint UNSIGNED NOT NULL,
  `distribution_order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity` decimal(18,3) NOT NULL DEFAULT '0.000',
  `unit_price` decimal(18,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(18,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `distribution_items`
--

INSERT INTO `distribution_items` (`id`, `distribution_order_id`, `product_id`, `quantity`, `unit_price`, `discount_amount`, `subtotal`, `notes`, `created_at`, `updated_at`) VALUES
(2, 2, 3, 1.000, 2250.00, 0.00, 2250.00, 'percobaan produk 67676 dengan nama amnsansm', '2026-11-07 00:23:56', '2026-11-07 00:23:56');

-- --------------------------------------------------------

--
-- Table structure for table `distribution_orders`
--

CREATE TABLE `distribution_orders` (
  `id` bigint UNSIGNED NOT NULL,
  `order_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `order_date` date NOT NULL,
  `requested_delivery_date` date DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `subtotal` decimal(18,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `tax_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `total_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `distribution_orders`
--

INSERT INTO `distribution_orders` (`id`, `order_number`, `customer_id`, `order_date`, `requested_delivery_date`, `status`, `subtotal`, `discount_amount`, `tax_amount`, `total_amount`, `notes`, `created_by`, `updated_by`, `created_at`, `updated_at`, `organization_id`, `organization_unit_id`) VALUES
(2, 'DO-20261107-002308-6842', 1, '2026-11-07', '2026-11-07', 'completed', 2250.00, 0.00, 0.00, 2250.00, 'percobaan lagi setelah 100x dicoba', 1, 1, '2026-11-07 00:23:56', '2026-11-07 00:38:29', 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sip_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `specialization` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`id`, `name`, `sip_number`, `specialization`, `phone`, `address`, `is_active`, `notes`, `created_at`, `updated_at`) VALUES
(1, 'Dr. Sunda', '1234567789', 'Penyakit', '082213212321', 'Jalan TOkoh Negara Desa Damai Sejahtera Kecamtan Linglung', 1, '-', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `document_number_counters`
--

CREATE TABLE `document_number_counters` (
  `document_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_key` char(8) COLLATE utf8mb4_unicode_ci NOT NULL,
  `organization_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `organization_unit_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `location_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `next_number` int UNSIGNED NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `document_number_counters`
--

INSERT INTO `document_number_counters` (`document_type`, `date_key`, `organization_id`, `organization_unit_id`, `location_code`, `next_number`, `created_at`, `updated_at`) VALUES
('inventory', '20261130', 0, 0, 'CAB-MAJ', 2, '2026-11-30 00:51:59', '2026-11-30 00:51:59'),
('sales', '20261130', 2, 3, '', 6, '2026-11-30 00:50:15', '2026-11-30 19:31:15'),
('sales', '20261201', 2, 3, '', 6, '2026-12-01 09:06:38', '2026-12-01 13:59:59'),
('sales', '20261202', 2, 3, '', 3, '2026-12-02 05:07:37', '2026-12-02 05:10:22');

-- --------------------------------------------------------

--
-- Table structure for table `document_number_types`
--

CREATE TABLE `document_number_types` (
  `document_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prefix` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `document_number_types`
--

INSERT INTO `document_number_types` (`document_type`, `prefix`, `is_active`, `created_at`, `updated_at`) VALUES
('cash_transaction', 'CT', 1, '2026-12-02 13:32:56', '2026-12-02 13:32:56'),
('customer_payment', 'CP', 1, '2026-12-02 13:32:56', '2026-12-02 13:32:56'),
('distribution', 'DST', 1, '2026-11-30 00:40:10', '2026-11-30 00:40:10'),
('finance', 'FIN', 1, '2026-11-30 00:40:10', '2026-11-30 00:40:10'),
('inventory', 'INV', 1, '2026-11-30 00:40:10', '2026-11-30 00:40:10'),
('procurement', 'PRC', 1, '2026-11-30 00:40:10', '2026-11-30 00:40:10'),
('sales', 'POS', 1, '2026-11-30 00:40:10', '2026-11-30 00:40:10');

-- --------------------------------------------------------

--
-- Table structure for table `drug_interactions`
--

CREATE TABLE `drug_interactions` (
  `id` bigint UNSIGNED NOT NULL,
  `ingredient_a_id` bigint UNSIGNED NOT NULL,
  `ingredient_b_id` bigint UNSIGNED NOT NULL,
  `severity` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'moderate',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `management` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint UNSIGNED NOT NULL,
  `expense_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expense_date` date NOT NULL,
  `category` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_number` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `goods_receipts`
--

CREATE TABLE `goods_receipts` (
  `id` bigint UNSIGNED NOT NULL,
  `receipt_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `purchase_order_id` bigint UNSIGNED NOT NULL,
  `received_date` date NOT NULL,
  `supplier_delivery_number` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `goods_receipts`
--

INSERT INTO `goods_receipts` (`id`, `receipt_number`, `purchase_order_id`, `received_date`, `supplier_delivery_number`, `status`, `notes`, `created_by`, `updated_by`, `created_at`, `updated_at`, `organization_id`, `organization_unit_id`) VALUES
(1, 'GR-2026-001', 2, '2026-11-06', 'SJ-2026-001', 'posted', NULL, 1, 1, '2026-11-06 20:02:55', '2026-11-06 20:24:37', 2, 3),
(3, 'GR-2026-002', 3, '2026-11-09', 'sp-002', 'posted', '95 heula', 1, 1, '2026-11-09 22:10:12', '2026-11-09 22:10:36', 2, 3),
(5, 'GR-2026-004', 3, '2026-11-19', '-', 'draft', NULL, 1, 1, '2026-11-19 10:38:51', '2026-11-19 10:38:51', 2, 3),
(6, 'GR-2026-005', 4, '2026-11-19', NULL, 'draft', NULL, 1, 1, '2026-11-19 10:39:26', '2026-11-19 10:39:26', 2, 3),
(7, 'GR-DUMP-20-PRODUCTS', 5, '2026-11-20', 'SJ-DUMP-001', 'posted', 'Dump stok awal', 1, 1, '2026-11-20 23:51:15', '2026-11-20 23:51:15', 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `goods_receipt_items`
--

CREATE TABLE `goods_receipt_items` (
  `id` bigint UNSIGNED NOT NULL,
  `goods_receipt_id` bigint UNSIGNED NOT NULL,
  `purchase_order_item_id` bigint UNSIGNED DEFAULT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity_received` decimal(16,3) NOT NULL DEFAULT '0.000',
  `unit_id` bigint UNSIGNED NOT NULL,
  `conversion_factor` decimal(18,6) NOT NULL DEFAULT '1.000000',
  `quantity_base` decimal(18,3) GENERATED ALWAYS AS (round((`quantity_received` * `conversion_factor`),3)) STORED,
  `batch_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expired_at` date DEFAULT NULL,
  `unit_cost` decimal(16,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `goods_receipt_items`
--

INSERT INTO `goods_receipt_items` (`id`, `goods_receipt_id`, `purchase_order_item_id`, `product_id`, `quantity_received`, `unit_id`, `conversion_factor`, `batch_number`, `expired_at`, `unit_cost`, `notes`, `created_at`, `updated_at`) VALUES
(1, 1, 4, 3, 1.000, 3, 1.000000, 'BATCH-001', '2026-11-30', 2500.00, NULL, '2026-11-06 20:02:55', '2026-11-06 20:02:55'),
(2, 3, 5, 1, 95.000, 3, 1.000000, 'BATCH-002', '2026-12-12', 2000.00, NULL, '2026-11-09 22:10:12', '2026-11-09 22:10:12'),
(3, 5, 5, 1, 96.000, 3, 1.000000, NULL, NULL, 2000.00, NULL, '2026-11-19 10:38:51', '2026-11-19 10:38:51'),
(4, 6, 6, 1, 1.000, 3, 1.000000, NULL, NULL, 2000.00, NULL, '2026-11-19 10:39:26', '2026-11-19 10:39:26'),
(5, 6, 7, 6, 1.000, 2, 1.000000, NULL, NULL, 10000.00, NULL, '2026-11-19 10:39:26', '2026-11-19 10:39:26'),
(6, 7, 8, 8, 100.000, 3, 1.000000, 'BATCH-008', '2027-12-31', 1500.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(7, 7, 9, 9, 100.000, 3, 1.000000, 'BATCH-009', '2027-12-31', 1200.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(8, 7, 10, 10, 100.000, 3, 1.000000, 'BATCH-010', '2027-12-31', 800.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(9, 7, 11, 11, 100.000, 3, 1.000000, 'BATCH-011', '2027-12-31', 2000.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(10, 7, 12, 12, 100.000, 3, 1.000000, 'BATCH-012', '2027-12-31', 500.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(11, 7, 13, 13, 100.000, 3, 1.000000, 'BATCH-013', '2027-12-31', 1500.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(12, 7, 14, 14, 100.000, 3, 1.000000, 'BATCH-014', '2027-12-31', 300.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(13, 7, 15, 15, 100.000, 3, 1.000000, 'BATCH-015', '2027-12-31', 400.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(14, 7, 16, 16, 100.000, 2, 1.000000, 'BATCH-016', '2027-12-31', 15000.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(15, 7, 17, 17, 100.000, 2, 1.000000, 'BATCH-017', '2027-12-31', 8000.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(16, 7, 18, 18, 100.000, 2, 1.000000, 'BATCH-018', '2027-12-31', 6000.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(17, 7, 19, 19, 100.000, 3, 1.000000, 'BATCH-019', '2027-12-31', 700.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(18, 7, 20, 20, 100.000, 3, 1.000000, 'BATCH-020', '2027-12-31', 900.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(19, 7, 21, 21, 100.000, 3, 1.000000, 'BATCH-021', '2027-12-31', 500.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(20, 7, 22, 22, 100.000, 3, 1.000000, 'BATCH-022', '2027-12-31', 600.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(21, 7, 23, 23, 100.000, 3, 1.000000, 'BATCH-023', '2027-12-31', 800.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(22, 7, 24, 24, 100.000, 3, 1.000000, 'BATCH-024', '2027-12-31', 700.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(23, 7, 25, 25, 100.000, 2, 1.000000, 'BATCH-025', '2027-12-31', 2500.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(24, 7, 26, 26, 100.000, 2, 1.000000, 'BATCH-026', '2027-12-31', 10000.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15'),
(25, 7, 27, 27, 100.000, 5, 1.000000, 'BATCH-027', '2027-12-31', 5000.00, NULL, '2026-11-20 23:51:15', '2026-11-20 23:51:15');

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `id` bigint UNSIGNED NOT NULL,
  `prescription_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sale_id` bigint UNSIGNED DEFAULT NULL,
  `customer_id` bigint UNSIGNED DEFAULT NULL,
  `doctor_id` bigint UNSIGNED DEFAULT NULL,
  `doctor_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doctor_sip_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `patient_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `patient_age` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `patient_gender` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prescription_date` date NOT NULL,
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `prescription_items`
--

CREATE TABLE `prescription_items` (
  `id` bigint UNSIGNED NOT NULL,
  `prescription_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `unit_id` bigint UNSIGNED NOT NULL,
  `sale_item_id` bigint UNSIGNED DEFAULT NULL,
  `quantity` decimal(18,3) NOT NULL,
  `conversion_factor` decimal(18,6) NOT NULL DEFAULT '1.000000',
  `quantity_base` decimal(18,3) GENERATED ALWAYS AS (round((`quantity` * `conversion_factor`),3)) STORED,
  `dosage_instruction` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usage_instruction` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `sort_order` smallint UNSIGNED NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `print_templates`
--

CREATE TABLE `print_templates` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) NOT NULL,
  `paper_type` varchar(20) NOT NULL,
  `paper_config` json NOT NULL,
  `design_json` json NOT NULL,
  `created_by` int UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `print_templates`
--

INSERT INTO `print_templates` (`id`, `name`, `type`, `paper_type`, `paper_config`, `design_json`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'test', 'kwitansi', '80mm', '{\"type\": \"80mm\", \"unit\": \"mm\", \"width\": 80, \"height\": 0, \"orientation\": \"portrait\"}', '{\"elements\": []}', 1, '2026-11-11 21:40:13', '2026-11-11 21:40:13');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `sku` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `barcode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `unit_id` bigint UNSIGNED NOT NULL,
  `purchase_price` decimal(18,2) NOT NULL DEFAULT '0.00',
  `selling_price` decimal(18,2) NOT NULL DEFAULT '0.00',
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `sku`, `barcode`, `name`, `category_id`, `unit_id`, `purchase_price`, `selling_price`, `description`, `is_active`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '1234', '8889978657667', 'amsasn', 1, 3, 2000.00, 2500.00, 'anmsnas', 1, 1, 1, '2026-11-06 18:19:28', '2026-11-20 21:36:52', NULL),
(3, '676766', '9090', 'Kombantrin', 1, 3, 2.00, 3.00, 'kklsd12345', 1, 1, 1, '2026-11-06 18:28:12', '2026-11-14 23:21:19', NULL),
(4, '1221', '1221', 'Vitacimin', 2, 2, 4999.90, 7500.00, 'lalalalala', 1, 1, 1, '2026-11-14 23:15:50', '2026-11-14 23:21:46', NULL),
(5, '122122', '122123', 'Vitacimin 2', 2, 2, 4999.90, 7500.00, 'lalalalala', 1, 1, 1, '2026-11-14 23:15:50', '2026-11-20 21:36:35', NULL),
(6, '22222', '22222', 'Rokok', 5, 2, 10000.00, 12500.00, 'nmxz', 1, 1, 1, '2026-11-19 06:32:58', '2026-11-19 06:32:58', NULL),
(7, 'PCT-500', '8991234567890', 'Paracetamol 500mg', 1, 2, 2000.00, 2500.00, NULL, 1, 1, NULL, '2026-11-20 19:12:10', NULL, NULL),
(8, 'SKU-008', '8990000000008', 'Amoxicillin 500mg', 2, 3, 1500.00, 2000.00, 'Antibiotik', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(9, 'SKU-009', '8990000000009', 'Ibuprofen 400mg', 1, 3, 1200.00, 1800.00, 'NSAID', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(10, 'SKU-010', '8990000000010', 'Cetirizine 10mg', 5, 3, 800.00, 1200.00, 'Antihistamin', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(11, 'SKU-011', '8990000000011', 'Omeprazole 20mg', 2, 3, 2000.00, 3000.00, 'PPI', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(12, 'SKU-012', '8990000000012', 'Vitamin C 500mg', 4, 3, 500.00, 1000.00, 'Suplemen', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(13, 'SKU-013', '8990000000013', 'Vitamin D3 1000IU', 4, 3, 1500.00, 2500.00, 'Suplemen', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(14, 'SKU-014', '8990000000014', 'Antasida DOEN', 1, 3, 300.00, 500.00, 'Antasida', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(15, 'SKU-015', '8990000000015', 'Dexamethasone 0.5mg', 2, 3, 400.00, 800.00, 'Kortikosteroid', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(16, 'SKU-016', '8990000000016', 'Salbutamol Inhaler', 2, 2, 15000.00, 20000.00, 'Bronkodilator', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(17, 'SKU-017', '8990000000017', 'Betadine Solution 30ml', 5, 2, 8000.00, 12000.00, 'Antiseptik', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(18, 'SKU-018', '8990000000018', 'Paracetamol Sirup 60ml', 1, 2, 6000.00, 9000.00, 'Analgesik Sirup', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(19, 'SKU-019', '8990000000019', 'Ambroxol 30mg', 2, 3, 700.00, 1200.00, 'Mukolitik', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(20, 'SKU-020', '8990000000020', 'Loratadine 10mg', 5, 3, 900.00, 1500.00, 'Antihistamin', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(21, 'SKU-021', '8990000000021', 'Metformin 500mg', 2, 3, 500.00, 1000.00, 'Antidiabetik', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(22, 'SKU-022', '8990000000022', 'Amlodipine 5mg', 2, 3, 600.00, 1100.00, 'Antihipertensi', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(23, 'SKU-OBT-001', '8990000000023', 'Simvastatin 20mg', 2, 3, 800.00, 1500.00, 'Statin', 1, 1, 1, '2026-11-20 23:50:42', '2026-12-02 04:05:34', NULL),
(24, 'SKU-024', '8990000000024', 'Ranitidine 150mg', 2, 3, 700.00, 1300.00, 'H2 Blocker', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(25, 'SKU-025', '8990000000025', 'Tolak Angin Cair', 4, 2, 2500.00, 4000.00, 'Herbal', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(26, 'SKU-026', '8990000000026', 'Minyak Kayu Putih 30ml', 4, 2, 10000.00, 15000.00, 'Herbal', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(27, 'SKU-027', '8990000000027', 'Hansaplast 10s', 5, 5, 5000.00, 8000.00, 'Plester', 1, 1, 1, '2026-11-20 23:50:42', '2026-11-20 23:50:42', NULL),
(28, 'PHA-OBT-001', '123456789', 'OBH Combi', 1, 5, 0.00, 0.00, NULL, 1, 1, 1, '2026-12-02 07:52:45', '2026-12-02 07:52:45', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_attributes`
--

CREATE TABLE `product_attributes` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `attr_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attr_group` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `severity` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value_num` decimal(18,3) DEFAULT NULL,
  `value_num_2` decimal(18,3) DEFAULT NULL,
  `value_json` json DEFAULT NULL,
  `ref_id` bigint UNSIGNED DEFAULT NULL,
  `ref_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` smallint UNSIGNED NOT NULL DEFAULT '0',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_attributes`
--

INSERT INTO `product_attributes` (`id`, `product_id`, `attr_type`, `attr_group`, `title`, `content`, `severity`, `value_num`, `value_num_2`, `value_json`, `ref_id`, `ref_type`, `is_primary`, `is_active`, `sort_order`, `created_by`, `created_at`, `updated_at`) VALUES
(12, 1, 'ingredient', NULL, '500 mg', NULL, NULL, NULL, NULL, NULL, 1, 'active_ingredients', 0, 1, 1, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(13, 1, 'interaction', NULL, 'Paracetamol + Warfarin', 'Risiko peningkatan INR dan perdarahan', 'major', NULL, NULL, '{\"management\": \"Monitor INR, sesuaikan dosis warfarin\"}', 3, 'active_ingredients', 0, 1, 1, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(14, 1, 'cert', 'halal', 'ID00110000234567', 'LPPOM MUI', NULL, NULL, NULL, '{\"doc_url\": \"/docs/halal-paracetamol.pdf\", \"issued_at\": \"2025-01-01\", \"expired_at\": \"2027-01-01\"}', NULL, NULL, 0, 1, 1, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(15, 1, 'cert', 'gmp', 'CPOB-2024-001', 'BPOM', NULL, NULL, NULL, '{\"issued_at\": \"2024-06-01\", \"expired_at\": \"2029-06-01\"}', NULL, NULL, 0, 1, 2, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(16, 1, 'recall', NULL, 'REC-2026-001', 'Kontaminasi mikroba pada batch tertentu', 'class_ii', NULL, NULL, '{\"status\": \"active\", \"batch_id\": 2, \"recalled_at\": \"2026-11-15\"}', NULL, NULL, 0, 1, 1, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(17, 1, 'distributor', NULL, 'DIST-PCT-001', NULL, NULL, NULL, NULL, NULL, 1, 'suppliers', 1, 1, 1, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(18, 3, 'unit', NULL, 'Tablet', NULL, NULL, 1.000, 3.000, NULL, 3, 'units', 1, 1, 1, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(19, 3, 'info', 'indication', NULL, 'Infeksi saluran kemih', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 1, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(20, 3, 'info', 'dosage_rule', 'Dewasa', '1 tablet 2x sehari', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 1, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(21, 3, 'info', 'side_effect', NULL, 'Mual, pusing', 'mild', NULL, NULL, NULL, NULL, NULL, 0, 1, 1, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(22, 3, 'ingredient', NULL, '1000 mg', NULL, NULL, NULL, NULL, NULL, 2, 'active_ingredients', 0, 1, 1, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(23, 3, 'cert', 'bpom', '123BPOM', 'BPOM', NULL, NULL, NULL, '{\"issued_at\": \"2024-01-01\", \"expired_at\": \"2029-01-01\"}', NULL, NULL, 0, 1, 1, 1, '2026-11-20 10:00:00', '2026-11-20 10:00:00'),
(24, 1, 'unit', NULL, 'tablet', NULL, NULL, 1.000, NULL, NULL, NULL, 'units', 1, 1, 1, 1, '2026-11-20 21:36:52', '2026-11-20 21:36:52'),
(25, 1, 'unit', NULL, 'strip', NULL, NULL, 10.000, NULL, NULL, NULL, 'units', 0, 1, 2, 1, '2026-11-20 21:36:52', '2026-11-20 21:36:52'),
(26, 1, 'unit', NULL, 'box', NULL, NULL, 100.000, NULL, NULL, NULL, 'units', 0, 1, 3, 1, '2026-11-20 21:36:52', '2026-11-20 21:36:52'),
(27, 1, 'image', NULL, NULL, NULL, NULL, NULL, NULL, '{\"url\": \"https://cakra.test\"}', NULL, NULL, 1, 1, 1, 1, '2026-11-20 21:36:52', '2026-11-20 21:36:52'),
(28, 1, 'info', 'indication', NULL, 'Demam, nyeri ringan hingga sedang', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 1, 1, '2026-11-20 21:36:52', '2026-11-20 21:36:52'),
(29, 1, 'info', 'dosage_rule', 'Dewasa', '1 tablet 3x sehari setelah makan', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 2, 1, '2026-11-20 21:36:52', '2026-11-20 21:36:52'),
(30, 1, 'info', 'side_effect', NULL, 'Mual, ruam kulit, gangguan hati (jarang)', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 3, 1, '2026-11-20 21:36:52', '2026-11-20 21:36:52'),
(31, 1, 'info', 'contraindication', NULL, 'Gagal hati berat', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 4, 1, '2026-11-20 21:36:52', '2026-11-20 21:36:52'),
(32, 1, 'info', 'warning', 'Kehamilan', 'Konsultasikan dengan dokter sebelum digunakan', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 5, 1, '2026-11-20 21:36:52', '2026-11-20 21:36:52'),
(33, 1, 'info', 'storage', NULL, 'Simpan di suhu ruang, jauh dari cahaya dan kelembapan', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 6, 1, '2026-11-20 21:36:52', '2026-11-20 21:36:52'),
(34, 1, 'info', 'dosage_rule', 'Anak 6-12 tahun', '1/2 tablet 3x sehari', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 7, 1, '2026-11-20 21:36:52', '2026-11-20 21:36:52'),
(35, 23, 'pharmacy', 'profile', 'Profil Farmasi', NULL, NULL, NULL, NULL, '{\"strength\": \"ZAAAAA\", \"max_stock\": null, \"min_stock\": 0, \"drug_class\": null, \"bpom_number\": null, \"dosage_form\": \"Krim\", \"generic_name\": \"Gnerik\", \"manufacturer\": null, \"rack_location\": null, \"active_ingredient\": \"Zaaaa\", \"requires_prescription\": 0}', NULL, NULL, 0, 1, 1, 1, '2026-11-22 23:17:24', '2026-12-02 04:05:34'),
(36, 28, 'pharmacy', 'profile', 'Profil Farmasi', NULL, NULL, NULL, NULL, '{\"strength\": null, \"max_stock\": null, \"min_stock\": 0, \"drug_class\": null, \"bpom_number\": null, \"dosage_form\": \"Kapsul\", \"generic_name\": null, \"manufacturer\": null, \"rack_location\": null, \"active_ingredient\": null, \"requires_prescription\": 0}', NULL, NULL, 0, 1, 1, 1, '2026-12-02 07:52:45', '2026-12-02 07:52:45');

-- --------------------------------------------------------

--
-- Table structure for table `product_batches`
--

CREATE TABLE `product_batches` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `goods_receipt_item_id` bigint UNSIGNED NOT NULL,
  `batch_number` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expired_at` date DEFAULT NULL,
  `received_quantity` decimal(18,3) NOT NULL DEFAULT '0.000',
  `quantity_remaining` decimal(18,3) NOT NULL DEFAULT '0.000',
  `unit_cost` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'available',
  `status_before_recall` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL,
  `id` )
) ;

--
-- Dumping data for table `product_batches`
--

INSERT INTO `product_batches` (`id`, `product_id`, `goods_receipt_item_id`, `batch_number`, `expired_at`, `received_quantity`, `quantity_remaining`, `unit_cost`, `status`, `status_before_recall`, `created_at`, `updated_at`, `organization_id`, `organization_unit_id`) VALUES
(1, 3, 1, 'BATCH-001', '2026-11-30', 1.000, 0.000, 2500.000000, 'available', NULL, '2026-11-06 20:24:37', '2026-11-07 00:38:29', 2, 3),
(2, 1, 2, 'BATCH-002', '2026-12-12', 95.000, 95.000, 2000.000000, 'available', NULL, '2026-11-09 22:10:36', '2026-11-11 18:08:50', 2, 3),
(23, 8, 6, 'BATCH-008', '2027-12-31', 100.000, 100.000, 1500.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(24, 9, 7, 'BATCH-009', '2027-12-31', 100.000, 100.000, 1200.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(25, 10, 8, 'BATCH-010', '2027-12-31', 100.000, 100.000, 800.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(26, 11, 9, 'BATCH-011', '2027-12-31', 100.000, 100.000, 2000.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(27, 12, 10, 'BATCH-012', '2027-12-31', 100.000, 100.000, 500.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(28, 13, 11, 'BATCH-013', '2027-12-31', 100.000, 100.000, 1500.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(29, 14, 12, 'BATCH-014', '2027-12-31', 100.000, 100.000, 300.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(30, 15, 13, 'BATCH-015', '2027-12-31', 100.000, 100.000, 400.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(31, 16, 14, 'BATCH-016', '2027-12-31', 100.000, 100.000, 15000.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(32, 17, 15, 'BATCH-017', '2027-12-31', 100.000, 100.000, 8000.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(33, 18, 16, 'BATCH-018', '2027-12-31', 100.000, 100.000, 6000.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(34, 19, 17, 'BATCH-019', '2027-12-31', 100.000, 80.000, 700.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-12-01 14:01:09', 2, 3),
(35, 20, 18, 'BATCH-020', '2027-12-31', 100.000, 100.000, 900.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(36, 21, 19, 'BATCH-021', '2027-12-31', 100.000, 100.000, 500.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(37, 22, 20, 'BATCH-022', '2027-12-31', 100.000, 100.000, 600.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-29 22:20:05', 2, 3),
(38, 23, 21, 'BATCH-023', '2027-12-31', 100.000, 98.000, 800.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-12-02 05:10:17', 2, 3),
(39, 24, 22, 'BATCH-024', '2027-12-31', 100.000, 100.000, 700.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(40, 25, 23, 'BATCH-025', '2027-12-31', 100.000, 100.000, 2500.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(41, 26, 24, 'BATCH-026', '2027-12-31', 100.000, 100.000, 10000.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3),
(42, 27, 25, 'BATCH-027', '2027-12-31', 100.000, 100.000, 5000.000000, 'available', NULL, '2026-11-20 23:51:41', '2026-11-20 23:51:41', 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `product_details`
--

CREATE TABLE `product_details` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `generic_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active_ingredient` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dosage_form` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `strength` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `drug_class` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bpom_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requires_prescription` tinyint(1) NOT NULL DEFAULT '0',
  `unit_conversion` json DEFAULT NULL,
  `min_stock` int NOT NULL DEFAULT '0',
  `max_stock` int DEFAULT NULL,
  `rack_location` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `manufacturer` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_details`
--

INSERT INTO `product_details` (`id`, `product_id`, `generic_name`, `active_ingredient`, `dosage_form`, `strength`, `drug_class`, `bpom_number`, `requires_prescription`, `unit_conversion`, `min_stock`, `max_stock`, `rack_location`, `manufacturer`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Paracetamol', 'Zat ada', 'Salep', '500 mg', 'bebas', 'DBL1234567890A1', 0, '{\"box\": 100, \"strip\": 10}', 20, 1000, 'A1', 'Kimia Farma', '2026-11-14 22:52:35', '2026-11-20 21:36:52', NULL),
(2, 3, 'Pacet', 'Zat', 'Suspensi', '1000', 'bebas_terbatas', '123BPOM', 0, '{\"box\": 100}', 1, NULL, 'A2', 'Bandung', '2026-11-14 23:10:28', '2026-11-14 23:21:20', NULL),
(3, 4, 'Pacet', NULL, 'Sirup', NULL, 'bebas', NULL, 1, NULL, 0, NULL, NULL, NULL, '2026-11-14 23:15:51', '2026-11-14 23:21:47', NULL),
(4, 6, 'Paracetamol', 'Zat', 'Tablet', '500', 'bebas', NULL, 0, NULL, 1, 1000, NULL, NULL, '2026-11-19 06:32:58', '2026-11-19 06:32:58', NULL),
(6, 7, 'Paracetamol', NULL, 'Tablet', '500 mg', 'bebas', 'DBL1234567890A1', 0, NULL, 20, NULL, NULL, NULL, NULL, NULL, NULL),
(7, 5, NULL, NULL, 'Injeksi', NULL, NULL, NULL, 0, NULL, 0, NULL, NULL, NULL, '2026-11-20 21:36:35', '2026-11-20 21:36:35', NULL),
(8, 8, 'Amoxicillin', 'Amoxicillin', 'Kapsul', '500 mg', 'keras', 'DBL1234567891A1', 1, '{\"box\": 100, \"strip\": 10}', 20, 500, 'B1', 'Kimia Farma', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(9, 9, 'Ibuprofen', 'Ibuprofen', 'Tablet', '400 mg', 'bebas_terbatas', 'DBL1234567892A1', 0, '{\"box\": 100, \"strip\": 10}', 20, 500, 'B2', 'Sanbe', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(10, 10, 'Cetirizine', 'Cetirizine', 'Tablet', '10 mg', 'bebas_terbatas', 'DBL1234567893A1', 0, NULL, 10, 300, 'B3', 'Dexa Medica', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(11, 11, 'Omeprazole', 'Omeprazole', 'Kapsul', '20 mg', 'keras', 'DBL1234567894A1', 1, NULL, 15, 300, 'B4', 'AstraZeneca', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(12, 12, 'Vitamin C', 'Ascorbic Acid', 'Tablet', '500 mg', 'bebas', 'DBL1234567895A1', 0, NULL, 50, 1000, 'C1', 'Sehat', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(13, 13, 'Vitamin D3', 'Cholecalciferol', 'Tablet', '1000 IU', 'bebas', 'DBL1234567896A1', 0, NULL, 50, 1000, 'C2', 'Sehat', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(14, 14, 'Antasida DOEN', 'Aluminium Hydroxide + Magnesium Hydroxide', 'Tablet', '200 mg', 'bebas', 'DBL1234567897A1', 0, NULL, 30, 500, 'C3', 'Indofarma', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(15, 15, 'Dexamethasone', 'Dexamethasone', 'Tablet', '0.5 mg', 'keras', 'DBL1234567898A1', 1, NULL, 20, 400, 'C4', 'Kimia Farma', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(16, 16, 'Salbutamol', 'Salbutamol', 'Inhaler', '100 mcg', 'keras', 'DBL1234567899A1', 1, NULL, 5, 100, 'D1', 'GSK', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(17, 17, 'Povidone Iodine', 'Povidone Iodine', 'Larutan', '10%', 'bebas', 'DBL1234567800A1', 0, NULL, 10, 200, 'D2', 'Mundipharma', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(18, 18, 'Paracetamol', 'Paracetamol', 'Sirup', '120 mg/5ml', 'bebas', 'DBL1234567801A1', 0, NULL, 10, 200, 'D3', 'Tempo Scan', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(19, 19, 'Ambroxol', 'Ambroxol', 'Tablet', '30 mg', 'bebas_terbatas', 'DBL1234567802A1', 0, NULL, 20, 300, 'D4', 'Sanofi', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(20, 20, 'Loratadine', 'Loratadine', 'Tablet', '10 mg', 'bebas_terbatas', 'DBL1234567803A1', 0, NULL, 10, 200, 'E1', 'Dexa Medica', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(21, 21, 'Metformin', 'Metformin', 'Tablet', '500 mg', 'keras', 'DBL1234567804A1', 1, NULL, 30, 600, 'E2', 'Kimia Farma', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(22, 22, 'Amlodipine', 'Amlodipine', 'Tablet', '5 mg', 'keras', 'DBL1234567805A1', 1, NULL, 20, 400, 'E3', 'Dexa Medica', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(23, 23, 'Simvastatin', 'Simvastatin', 'Tablet', '20 mg', 'keras', 'DBL1234567806A1', 1, NULL, 20, 400, 'E4', 'Kimia Farma', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(24, 24, 'Ranitidine', 'Ranitidine', 'Tablet', '150 mg', 'keras', 'DBL1234567807A1', 1, NULL, 20, 400, 'F1', 'GSK', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(25, 25, 'Tolak Angin', 'Herbal Extract', 'Cair', '15 ml', 'bebas', 'DBL1234567808A1', 0, NULL, 50, 1000, 'F2', 'Sido Muncul', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(26, 26, 'Minyak Kayu Putih', 'Cajuput Oil', 'Cair', '30 ml', 'bebas', 'DBL1234567809A1', 0, NULL, 50, 1000, 'F3', 'Eagle', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL),
(27, 27, 'Hansaplast', 'Plester', 'Plester', '10s', 'bebas', 'DBL1234567810A1', 0, NULL, 50, 1000, 'F4', 'Beiersdorf', '2026-11-20 23:50:53', '2026-11-20 23:50:53', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_dosage_forms`
--

CREATE TABLE `product_dosage_forms` (
  `id` tinyint UNSIGNED NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` smallint UNSIGNED NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_dosage_forms`
--

INSERT INTO `product_dosage_forms` (`id`, `name`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Tablet', 1, 1, '2026-11-14 22:34:59', '2026-11-14 22:34:59'),
(2, 'Kapsul', 2, 1, '2026-11-14 22:34:59', '2026-11-14 22:34:59'),
(3, 'Sirup', 3, 1, '2026-11-14 22:34:59', '2026-11-14 22:34:59'),
(4, 'Suspensi', 4, 1, '2026-11-14 22:34:59', '2026-11-14 22:34:59'),
(5, 'Salep', 5, 1, '2026-11-14 22:34:59', '2026-11-14 22:34:59'),
(6, 'Krim', 6, 1, '2026-11-14 22:34:59', '2026-11-14 22:34:59'),
(7, 'Tetes', 7, 1, '2026-11-14 22:34:59', '2026-11-14 22:34:59'),
(8, 'Injeksi', 8, 1, '2026-11-14 22:34:59', '2026-11-14 22:34:59'),
(9, 'Suppositoria', 9, 1, '2026-11-14 22:34:59', '2026-11-14 22:34:59'),
(10, 'Serbuk', 10, 1, '2026-11-14 22:34:59', '2026-11-14 22:34:59'),
(11, 'Gel', 11, 1, '2026-11-14 22:34:59', '2026-11-22 22:40:09'),
(12, 'Lainnya', 12, 1, '2026-11-14 22:34:59', '2026-11-14 22:34:59'),
(13, 'Lainnya 2', 0, 1, '2026-11-22 22:40:20', '2026-11-22 22:40:20');

-- --------------------------------------------------------

--
-- Table structure for table `product_drug_classes`
--

CREATE TABLE `product_drug_classes` (
  `id` tinyint UNSIGNED NOT NULL,
  `code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` smallint UNSIGNED NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_drug_classes`
--

INSERT INTO `product_drug_classes` (`id`, `code`, `label`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'bebas', 'Obat Bebas', 1, 1, '2026-11-14 22:34:28', '2026-11-14 22:34:28'),
(2, 'bebas_terbatas', 'Obat Bebas Terbatas', 2, 1, '2026-11-14 22:34:28', '2026-11-14 22:34:28'),
(3, 'keras', 'Obat Keras', 3, 1, '2026-11-14 22:34:28', '2026-11-14 22:34:28'),
(4, 'narkotika', 'Narkotika', 4, 1, '2026-11-14 22:34:28', '2026-11-14 22:34:28'),
(5, 'psikotropika', 'Psikotropika', 5, 1, '2026-11-14 22:34:28', '2026-11-14 22:34:28'),
(6, 'alkes', 'Alat Kesehatan', 6, 1, '2026-11-14 22:34:28', '2026-11-14 22:34:28'),
(7, 'umum', 'Umum', 7, 1, '2026-11-14 22:34:28', '2026-11-14 22:34:28');

-- --------------------------------------------------------

--
-- Table structure for table `product_prices`
--

CREATE TABLE `product_prices` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `unit_id` bigint UNSIGNED NOT NULL,
  `customer_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'NULL berarti harga umum',
  `min_qty` decimal(18,3) NOT NULL DEFAULT '1.000',
  `price` decimal(18,2) NOT NULL,
  `valid_from` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `valid_to` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `customer_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci GENERATED ALWAYS AS (coalesce(`customer_type`,_utf8mb4'__GENERAL__')) STORED,
  `from_key` datetime GENERATED ALWAYS AS (`valid_from`) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `open_key` tinyint GENERATED ALWAYS AS ((case when ((`is_active` = 1) and (`valid_to` is null)) then 1 else NULL end)) STORED
) ;

--
-- Dumping data for table `product_prices`
--

INSERT INTO `product_prices` (`id`, `product_id`, `unit_id`, `customer_type`, `min_qty`, `price`, `valid_from`, `valid_to`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 27, 5, NULL, 1.000, 8000.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(2, 1, 3, NULL, 1.000, 2500.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(3, 3, 3, NULL, 1.000, 3.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(4, 4, 2, NULL, 1.000, 7500.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(5, 5, 2, NULL, 1.000, 7500.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(6, 6, 2, NULL, 1.000, 12500.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(7, 7, 2, NULL, 1.000, 2500.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(8, 16, 2, NULL, 1.000, 20000.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(9, 17, 2, NULL, 1.000, 12000.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(10, 18, 2, NULL, 1.000, 9000.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(11, 25, 2, NULL, 1.000, 4000.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(12, 26, 2, NULL, 1.000, 15000.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(13, 8, 3, NULL, 1.000, 2000.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(14, 9, 3, NULL, 1.000, 1800.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(15, 10, 3, NULL, 1.000, 1200.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(16, 11, 3, NULL, 1.000, 3000.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(17, 12, 3, NULL, 1.000, 1000.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(18, 13, 3, NULL, 1.000, 2500.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(19, 14, 3, NULL, 1.000, 500.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(20, 15, 3, NULL, 1.000, 800.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(21, 19, 3, NULL, 1.000, 1200.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(22, 20, 3, NULL, 1.000, 1500.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(23, 21, 3, NULL, 1.000, 1000.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(24, 22, 3, NULL, 1.000, 1100.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(25, 23, 3, NULL, 1.000, 1500.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(26, 24, 3, NULL, 1.000, 1300.00, '2026-11-21 04:34:34', NULL, 1, '2026-11-21 04:34:34', '2026-11-21 04:34:34'),
(27, 23, 5, NULL, 1.000, 20000.00, '2026-12-02 04:05:34', NULL, 1, '2026-12-02 04:05:34', '2026-12-02 04:05:34'),
(28, 28, 5, NULL, 1.000, 0.00, '2026-12-02 07:52:45', NULL, 1, '2026-12-02 07:52:45', '2026-12-02 07:52:45');

-- --------------------------------------------------------

--
-- Table structure for table `product_recalls`
--

CREATE TABLE `product_recalls` (
  `id` bigint UNSIGNED NOT NULL,
  `recall_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `severity` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medium',
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `source` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `recalled_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `closed_at` datetime DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `product_recall_batches`
--

CREATE TABLE `product_recall_batches` (
  `id` bigint UNSIGNED NOT NULL,
  `recall_id` bigint UNSIGNED NOT NULL,
  `batch_id` bigint UNSIGNED NOT NULL,
  `quantity_at_recall` decimal(18,3) NOT NULL DEFAULT '0.000',
  `action_taken` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `product_recall_products`
--

CREATE TABLE `product_recall_products` (
  `id` bigint UNSIGNED NOT NULL,
  `recall_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_units`
--

CREATE TABLE `product_units` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `unit_id` bigint UNSIGNED NOT NULL,
  `conversion_factor` decimal(18,6) NOT NULL DEFAULT '1.000000' COMMENT 'Jumlah satuan dasar dalam satu unit ini',
  `barcode` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_base` tinyint(1) NOT NULL DEFAULT '0',
  `is_purchase_unit` tinyint(1) NOT NULL DEFAULT '0',
  `is_sale_unit` tinyint(1) NOT NULL DEFAULT '1',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` smallint UNSIGNED NOT NULL DEFAULT '0',
  `base_key` tinyint UNSIGNED GENERATED ALWAYS AS (if((`is_base` = 1),1,NULL)) STORED,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `product_units`
--

INSERT INTO `product_units` (`id`, `product_id`, `unit_id`, `conversion_factor`, `barcode`, `is_base`, `is_purchase_unit`, `is_sale_unit`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 27, 5, 1.000000, '8990000000027', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(2, 1, 3, 1.000000, '122222', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(3, 3, 3, 1.000000, '9090', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(4, 4, 2, 1.000000, '1221', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(5, 5, 2, 1.000000, '122123', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(6, 6, 2, 1.000000, '22222', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(7, 7, 2, 1.000000, '8991234567890', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(8, 16, 2, 1.000000, '8990000000016', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(9, 17, 2, 1.000000, '8990000000017', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(10, 18, 2, 1.000000, '8990000000018', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(11, 25, 2, 1.000000, '8990000000025', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(12, 26, 2, 1.000000, '8990000000026', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(13, 8, 3, 1.000000, '8990000000008', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(14, 9, 3, 1.000000, '8990000000009', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(15, 10, 3, 1.000000, '8990000000010', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(16, 11, 3, 1.000000, '8990000000011', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(17, 12, 3, 1.000000, '8990000000012', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(18, 13, 3, 1.000000, '8990000000013', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(19, 14, 3, 1.000000, '8990000000014', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(20, 15, 3, 1.000000, '8990000000015', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(21, 19, 3, 1.000000, '8990000000019', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(22, 20, 3, 1.000000, '8990000000020', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(23, 21, 3, 1.000000, '8990000000021', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(24, 22, 3, 1.000000, '8990000000022', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(25, 23, 3, 1.000000, '8990000000023', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(26, 24, 3, 1.000000, '8990000000024', 1, 1, 1, 1, 0, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(32, 1, 5, 100.000000, NULL, 0, 1, 1, 1, 10, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(33, 1, 4, 10.000000, NULL, 0, 1, 1, 1, 10, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(34, 3, 5, 100.000000, NULL, 0, 1, 1, 1, 10, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(35, 8, 5, 100.000000, NULL, 0, 1, 1, 1, 10, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(36, 8, 4, 10.000000, NULL, 0, 1, 1, 1, 10, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(37, 9, 5, 100.000000, NULL, 0, 1, 1, 1, 10, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(38, 9, 4, 10.000000, NULL, 0, 1, 1, 1, 10, '2026-11-21 04:32:43', '2026-11-21 04:32:43'),
(39, 23, 5, 1.000000, NULL, 0, 0, 1, 1, 1, '2026-12-02 04:05:34', '2026-12-02 04:05:34'),
(40, 28, 5, 1.000000, '123456789', 1, 1, 1, 1, 0, '2026-12-02 07:52:45', '2026-12-02 07:52:45');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

CREATE TABLE `purchase_orders` (
  `id` bigint UNSIGNED NOT NULL,
  `order_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier_id` bigint UNSIGNED NOT NULL,
  `purchase_mode` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'delivery',
  `order_date` date NOT NULL,
  `expected_date` date DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `subtotal` decimal(18,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `tax_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `total_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_orders`
--

INSERT INTO `purchase_orders` (`id`, `order_number`, `supplier_id`, `purchase_mode`, `order_date`, `expected_date`, `status`, `subtotal`, `discount_amount`, `tax_amount`, `total_amount`, `notes`, `created_by`, `updated_by`, `created_at`, `updated_at`, `organization_id`, `organization_unit_id`) VALUES
(2, 'PO-2026-001', 1, 'delivery', '2026-11-06', '2026-12-06', 'received', 2217.00, 0.00, 0.00, 2217.00, NULL, 1, 1, '2026-11-06 19:38:26', '2026-11-06 20:24:37', 2, 3),
(3, 'PO-20261109-316814', 1, 'delivery', '2026-11-09', '2026-11-09', 'partial', 192000.00, 0.00, 0.00, 192000.00, 'hjhhj', 1, 1, '2026-11-09 22:09:35', '2026-11-09 22:10:36', 2, 3),
(4, 'PO-20261119-079025', 1, 'delivery', '2026-11-19', NULL, 'draft', 11990.00, 1.00, 1.00, 11990.00, 'sds', 1, 1, '2026-11-19 08:24:37', '2026-11-19 08:24:37', 2, 3),
(5, 'PO-DUMP-20-PRODUCTS', 1, 'delivery', '2026-11-20', '2026-11-20', 'received', 1000000.00, 0.00, 0.00, 1000000.00, 'Dump stok awal 20 produk', 1, 1, '2026-11-20 23:51:04', '2026-11-20 23:51:04', 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_items`
--

CREATE TABLE `purchase_order_items` (
  `id` bigint UNSIGNED NOT NULL,
  `purchase_order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `quantity` decimal(18,3) NOT NULL DEFAULT '0.000',
  `unit_id` bigint UNSIGNED NOT NULL,
  `conversion_factor` decimal(18,6) NOT NULL DEFAULT '1.000000',
  `quantity_base` decimal(18,3) GENERATED ALWAYS AS (round((`quantity` * `conversion_factor`),3)) STORED,
  `unit_cost` decimal(18,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(18,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `purchase_order_items`
--

INSERT INTO `purchase_order_items` (`id`, `purchase_order_id`, `product_id`, `quantity`, `unit_id`, `conversion_factor`, `unit_cost`, `discount_amount`, `subtotal`, `notes`, `created_at`, `updated_at`) VALUES
(4, 2, 3, 1.000, 3, 1.000000, 2500.00, 283.00, 2217.00, NULL, '2026-11-06 19:38:26', '2026-11-06 19:38:26'),
(5, 3, 1, 96.000, 3, 1.000000, 2000.00, 0.00, 192000.00, NULL, '2026-11-09 22:09:35', '2026-11-09 22:09:35'),
(6, 4, 1, 1.000, 3, 1.000000, 2000.00, 0.00, 2000.00, NULL, '2026-11-19 08:24:37', '2026-11-19 08:24:37'),
(7, 4, 6, 1.000, 2, 1.000000, 10000.00, 10.00, 9990.00, NULL, '2026-11-19 08:24:37', '2026-11-19 08:24:37'),
(8, 5, 8, 100.000, 3, 1.000000, 1500.00, 0.00, 150000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(9, 5, 9, 100.000, 3, 1.000000, 1200.00, 0.00, 120000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(10, 5, 10, 100.000, 3, 1.000000, 800.00, 0.00, 80000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(11, 5, 11, 100.000, 3, 1.000000, 2000.00, 0.00, 200000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(12, 5, 12, 100.000, 3, 1.000000, 500.00, 0.00, 50000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(13, 5, 13, 100.000, 3, 1.000000, 1500.00, 0.00, 150000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(14, 5, 14, 100.000, 3, 1.000000, 300.00, 0.00, 30000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(15, 5, 15, 100.000, 3, 1.000000, 400.00, 0.00, 40000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(16, 5, 16, 100.000, 2, 1.000000, 15000.00, 0.00, 1500000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(17, 5, 17, 100.000, 2, 1.000000, 8000.00, 0.00, 800000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(18, 5, 18, 100.000, 2, 1.000000, 6000.00, 0.00, 600000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(19, 5, 19, 100.000, 3, 1.000000, 700.00, 0.00, 70000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(20, 5, 20, 100.000, 3, 1.000000, 900.00, 0.00, 90000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(21, 5, 21, 100.000, 3, 1.000000, 500.00, 0.00, 50000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(22, 5, 22, 100.000, 3, 1.000000, 600.00, 0.00, 60000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(23, 5, 23, 100.000, 3, 1.000000, 800.00, 0.00, 80000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(24, 5, 24, 100.000, 3, 1.000000, 700.00, 0.00, 70000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(25, 5, 25, 100.000, 2, 1.000000, 2500.00, 0.00, 250000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(26, 5, 26, 100.000, 2, 1.000000, 10000.00, 0.00, 1000000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04'),
(27, 5, 27, 100.000, 5, 1.000000, 5000.00, 0.00, 500000.00, NULL, '2026-11-20 23:51:04', '2026-11-20 23:51:04');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_returns`
--

CREATE TABLE `purchase_returns` (
  `id` bigint UNSIGNED NOT NULL,
  `return_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier_id` bigint UNSIGNED NOT NULL,
  `goods_receipt_id` bigint UNSIGNED NOT NULL,
  `return_date` date NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `reason` text COLLATE utf8mb4_unicode_ci,
  `total_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_return_items`
--

CREATE TABLE `purchase_return_items` (
  `id` bigint UNSIGNED NOT NULL,
  `purchase_return_id` bigint UNSIGNED NOT NULL,
  `goods_receipt_item_id` bigint UNSIGNED NOT NULL,
  `batch_id` bigint UNSIGNED NOT NULL,
  `quantity` decimal(18,3) NOT NULL DEFAULT '0.000',
  `unit_cost` decimal(18,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(18,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` bigint UNSIGNED NOT NULL,
  `sale_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED DEFAULT NULL,
  `sale_date` datetime NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `subtotal` decimal(18,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `tax_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `rounding_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `total_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `paid_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `amount_received` decimal(18,2) NOT NULL DEFAULT '0.00',
  `change_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `payment_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `settlement_mode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'paid',
  `payment_method` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_number` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `collateral_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`id`, `sale_number`, `organization_id`, `organization_unit_id`, `customer_id`, `sale_date`, `status`, `subtotal`, `discount_amount`, `tax_amount`, `rounding_amount`, `total_amount`, `paid_amount`, `amount_received`, `change_amount`, `payment_status`, `settlement_mode`, `payment_method`, `reference_number`, `due_date`, `collateral_note`, `notes`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(15, 'POS-CAB-MAJ-20261201-000004', 2, 3, 2, '2026-12-01 13:54:12', 'posted', 1200.00, 0.00, 0.00, 0.00, 1200.00, 1200.00, 1200.00, 0.00, 'paid', 'paid', 'cash', NULL, NULL, NULL, NULL, 1, 1, '2026-12-01 13:54:12', '2026-12-01 13:54:12'),
(16, 'POS-CAB-MAJ-20261201-000005', 2, 3, NULL, '2026-12-01 14:01:09', 'posted', 22800.00, 0.00, 0.00, 0.00, 22800.00, 22800.00, 22800.00, 0.00, 'paid', 'paid', 'cash', NULL, NULL, NULL, NULL, 1, 1, '2026-12-01 14:01:09', '2026-12-01 14:01:09'),
(17, 'POS-CAB-MAJ-20261202-000001', 2, 3, 2, '2026-12-02 05:10:17', 'posted', 21500.00, 1.00, 214.99, 0.00, 22713.99, 22713.99, 22713.99, 0.00, 'paid', 'paid', 'cash', NULL, NULL, NULL, 'nyobaan we heula, ceuk si monyet kudu ieu', 1, 1, '2026-12-02 05:10:17', '2026-12-02 05:10:17');

-- --------------------------------------------------------

--
-- Table structure for table `sales_audit_logs`
--

CREATE TABLE `sales_audit_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `sale_id` bigint UNSIGNED DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `old_status` varchar(20) DEFAULT NULL,
  `new_status` varchar(20) DEFAULT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `payload` json DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sales_number_reservations`
--

CREATE TABLE `sales_number_reservations` (
  `id` bigint UNSIGNED NOT NULL,
  `reservation_key` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sale_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_code` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `sale_id` bigint UNSIGNED DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'reserved',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sales_number_reservations`
--

INSERT INTO `sales_number_reservations` (`id`, `reservation_key`, `sale_number`, `location_code`, `organization_id`, `organization_unit_id`, `user_id`, `sale_id`, `status`, `created_at`, `updated_at`) VALUES
(45, '5520ec5a-aca9-4abc-bbaf-6d3682d23b7e', 'POS-CAB-MAJ-20261201-000004', 'CAB-MAJ', 2, 3, 1, 15, 'consumed', '2026-12-01 13:53:48', '2026-12-01 13:54:12'),
(46, '0aa61482-6ce1-4e82-87a6-7f6772d4fe51', 'POS-CAB-MAJ-20261201-000005', 'CAB-MAJ', 2, 3, 1, 16, 'consumed', '2026-12-01 13:59:59', '2026-12-01 14:01:09'),
(47, '4928ba56-b31f-4d9e-aa2a-9b1be8313f0f', 'POS-CAB-MAJ-20261202-000001', 'CAB-MAJ', 2, 3, 1, 17, 'consumed', '2026-12-02 05:07:37', '2026-12-02 05:10:17'),
(48, 'baffceea-995d-40b0-ae72-262697ce6ead', 'POS-CAB-MAJ-20261202-000002', 'CAB-MAJ', 2, 3, 1, NULL, 'reserved', '2026-12-02 05:10:22', '2026-12-02 05:10:22');

-- --------------------------------------------------------

--
-- Table structure for table `sales_returns`
--

CREATE TABLE `sales_returns` (
  `id` bigint UNSIGNED NOT NULL,
  `return_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `sale_id` bigint UNSIGNED DEFAULT NULL,
  `delivery_id` bigint UNSIGNED DEFAULT NULL,
  `return_date` date NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `reason` text COLLATE utf8mb4_unicode_ci,
  `total_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sales_return_items`
--

CREATE TABLE `sales_return_items` (
  `id` bigint UNSIGNED NOT NULL,
  `sales_return_id` bigint UNSIGNED NOT NULL,
  `sale_item_id` bigint UNSIGNED DEFAULT NULL,
  `delivery_item_id` bigint UNSIGNED DEFAULT NULL,
  `batch_id` bigint UNSIGNED NOT NULL,
  `quantity` decimal(18,3) NOT NULL DEFAULT '0.000',
  `unit_price` decimal(18,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(18,2) NOT NULL DEFAULT '0.00',
  `restockable` tinyint(1) NOT NULL DEFAULT '0',
  `condition_notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sale_additional_charges`
--

CREATE TABLE `sale_additional_charges` (
  `id` bigint UNSIGNED NOT NULL,
  `sale_id` bigint UNSIGNED NOT NULL,
  `type` varchar(30) NOT NULL,
  `label` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `sale_additional_charges`
--

INSERT INTO `sale_additional_charges` (`id`, `sale_id`, `type`, `label`, `description`, `amount`, `created_at`, `updated_at`) VALUES
(2, 17, 'other', 'Biaya lainnya', NULL, 1000.00, '2026-12-02 05:10:17', '2026-12-02 05:10:17');

-- --------------------------------------------------------

--
-- Table structure for table `sale_items`
--

CREATE TABLE `sale_items` (
  `id` bigint UNSIGNED NOT NULL,
  `sale_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `batch_id` bigint UNSIGNED DEFAULT NULL,
  `quantity` decimal(18,3) NOT NULL DEFAULT '0.000',
  `unit_id` bigint UNSIGNED NOT NULL,
  `conversion_factor` decimal(18,6) NOT NULL DEFAULT '1.000000',
  `quantity_base` decimal(18,3) GENERATED ALWAYS AS (round((`quantity` * `conversion_factor`),3)) STORED,
  `unit_price` decimal(18,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(18,2) NOT NULL DEFAULT '0.00',
  `unit_cost` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `sale_items`
--

INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `batch_id`, `quantity`, `unit_id`, `conversion_factor`, `unit_price`, `discount_amount`, `subtotal`, `unit_cost`, `notes`, `created_at`, `updated_at`) VALUES
(15, 15, 19, 34, 1.000, 3, 1.000000, 1200.00, 0.00, 1200.00, 700.000000, NULL, '2026-12-01 13:54:12', '2026-12-01 13:54:12'),
(16, 16, 19, 34, 19.000, 3, 1.000000, 1200.00, 0.00, 22800.00, 700.000000, NULL, '2026-12-01 14:01:09', '2026-12-01 14:01:09'),
(17, 17, 23, 38, 1.000, 3, 1.000000, 1500.00, 0.00, 1500.00, 800.000000, NULL, '2026-12-02 05:10:17', '2026-12-02 05:10:17'),
(18, 17, 23, 38, 1.000, 5, 1.000000, 20000.00, 0.00, 20000.00, 800.000000, NULL, '2026-12-02 05:10:17', '2026-12-02 05:10:17');

-- --------------------------------------------------------

--
-- Table structure for table `sale_payments`
--

CREATE TABLE `sale_payments` (
  `id` bigint UNSIGNED NOT NULL,
  `sale_id` bigint UNSIGNED NOT NULL,
  `payment_method` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(18,2) NOT NULL,
  `reference_number` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paid_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `sale_sync_requests`
--

CREATE TABLE `sale_sync_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `idempotency_key` varchar(128) COLLATE utf8mb4_general_ci NOT NULL,
  `payload_hash` char(64) COLLATE utf8mb4_general_ci NOT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL,
  `sale_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sale_sync_requests`
--

INSERT INTO `sale_sync_requests` (`id`, `user_id`, `idempotency_key`, `payload_hash`, `organization_id`, `organization_unit_id`, `sale_id`, `created_at`, `updated_at`) VALUES
(6, 1, 'f7aac1a9-15ce-498b-9910-49cfe5322868', 'e5439ed7920921e23f7a0a3bc37778217ef0aff17697ed132856f2903c1c6a06', 2, 3, 15, '2026-12-01 13:54:12', '2026-12-01 13:54:12'),
(8, 1, 'bc32f59a-ddb4-40be-a371-050c31256476', '6135d5d2b12058f8b20175cd357c8837f0bacaa525e44ec5b8d54b5d19e04264', 2, 3, 16, '2026-12-01 14:01:09', '2026-12-01 14:01:09'),
(10, 1, '314cee97-55af-495e-a431-9fc614ea571d', '85a76087d3598db948642285941ba79253d63140bcb79a8bb1aa886c3dc32b92', 2, 3, 17, '2026-12-02 05:10:17', '2026-12-02 05:10:18');

-- --------------------------------------------------------

--
-- Table structure for table `stock_movements`
--

CREATE TABLE `stock_movements` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `batch_id` bigint UNSIGNED NOT NULL,
  `movement_date` datetime NOT NULL,
  `movement_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_type` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint UNSIGNED NOT NULL,
  `quantity_in` decimal(18,3) NOT NULL DEFAULT '0.000',
  `quantity_out` decimal(18,3) NOT NULL DEFAULT '0.000',
  `unit_cost` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ;

--
-- Dumping data for table `stock_movements`
--

INSERT INTO `stock_movements` (`id`, `product_id`, `batch_id`, `movement_date`, `movement_type`, `reference_type`, `reference_id`, `quantity_in`, `quantity_out`, `unit_cost`, `notes`, `created_by`, `created_at`, `organization_id`, `organization_unit_id`) VALUES
(1, 3, 1, '2026-11-06 00:00:00', 'in', 'goods_receipt', 1, 1.000, 0.000, 2500.000000, 'Goods Receipt GR-2026-001', 1, NULL, 2, 3),
(2, 3, 1, '2026-11-07 00:00:00', 'out', 'delivery', 2, 0.000, 1.000, 2500.000000, 'Delivery DLV-2026-000002', 1, '2026-11-07 00:38:29', 2, 3),
(4, 1, 2, '2026-11-09 00:00:00', 'in', 'goods_receipt', 3, 95.000, 0.000, 2000.000000, 'Goods Receipt GR-2026-002', 1, NULL, 2, 3),
(11, 19, 34, '2026-12-01 13:54:12', 'out', 'sale', 15, 0.000, 1.000, 700.000000, 'Penjualan POS POS-CAB-MAJ-20261201-000004', 1, '2026-12-01 13:54:12', 2, 3),
(12, 19, 34, '2026-12-01 14:01:09', 'out', 'sale', 16, 0.000, 19.000, 700.000000, 'Penjualan POS POS-CAB-MAJ-20261201-000005', 1, '2026-12-01 14:01:09', 2, 3),
(13, 23, 38, '2026-12-02 05:10:17', 'out', 'sale', 17, 0.000, 1.000, 800.000000, 'Penjualan POS POS-CAB-MAJ-20261202-000001', 1, '2026-12-02 05:10:17', 2, 3),
(14, 23, 38, '2026-12-02 05:10:17', 'out', 'sale', 17, 0.000, 1.000, 800.000000, 'Penjualan POS POS-CAB-MAJ-20261202-000001', 1, '2026-12-02 05:10:17', 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `stock_opnames`
--

CREATE TABLE `stock_opnames` (
  `id` bigint UNSIGNED NOT NULL,
  `opname_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `opname_date` date NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_opnames`
--

INSERT INTO `stock_opnames` (`id`, `opname_number`, `opname_date`, `status`, `notes`, `created_by`, `updated_by`, `created_at`, `updated_at`, `organization_id`, `organization_unit_id`) VALUES
(3, 'SO-2026-001', '2026-11-06', 'posted', '-', 1, 1, '2026-11-06 22:01:34', '2026-11-06 22:05:45', 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `stock_opname_items`
--

CREATE TABLE `stock_opname_items` (
  `id` bigint UNSIGNED NOT NULL,
  `stock_opname_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `batch_id` bigint UNSIGNED NOT NULL,
  `system_quantity` decimal(18,3) NOT NULL DEFAULT '0.000',
  `counted_quantity` decimal(18,3) DEFAULT NULL,
  `difference_quantity` decimal(18,3) DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_opname_items`
--

INSERT INTO `stock_opname_items` (`id`, `stock_opname_id`, `product_id`, `batch_id`, `system_quantity`, `counted_quantity`, `difference_quantity`, `notes`, `created_at`, `updated_at`) VALUES
(1, 3, 3, 1, 1.000, 1.000, 0.000, '', '2026-11-06 22:01:34', '2026-11-06 22:05:44');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `code`, `name`, `phone`, `email`, `address`, `is_active`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'SUP-001', 'abcd', '0988', 'abcd@gmail.com', 'ksalks', 1, 1, NULL, '2026-11-06 18:52:05', '2026-11-06 18:52:05');

-- --------------------------------------------------------

--
-- Table structure for table `supplier_payments`
--

CREATE TABLE `supplier_payments` (
  `id` bigint UNSIGNED NOT NULL,
  `payment_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier_id` bigint UNSIGNED NOT NULL,
  `purchase_order_id` bigint UNSIGNED DEFAULT NULL,
  `payment_date` date NOT NULL,
  `amount` decimal(18,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_number` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abbreviation` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `name`, `abbreviation`, `created_at`, `updated_at`) VALUES
(1, 'Kilo Gram', 'kg', '2026-11-06 17:44:21', '2026-11-06 17:44:21'),
(2, 'Botol', 'btl', '2026-11-06 17:44:35', '2026-11-29 08:05:56'),
(3, 'Tablet', 'tab', '2026-11-20 19:09:45', '2026-11-20 19:09:45'),
(4, 'Strip', 'strip', '2026-11-20 19:09:45', '2026-11-20 19:09:45'),
(5, 'Box', 'box', '2026-11-20 19:09:45', '2026-11-20 19:09:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `active_ingredients`
--
ALTER TABLE `active_ingredients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ai_name` (`name`);

--
-- Indexes for table `cash_transactions`
--
ALTER TABLE `cash_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transaction_number` (`transaction_number`),
  ADD KEY `transaction_date` (`transaction_date`),
  ADD KEY `transaction_type` (`transaction_type`),
  ADD KEY `reference_type_reference_id` (`reference_type`,`reference_id`),
  ADD KEY `idx_ct_org_unit_date` (`organization_id`,`organization_unit_id`,`transaction_date`),
  ADD KEY `idx_cash_transactions_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `idx_categories_module` (`module`),
  ADD KEY `idx_categories_type` (`type`);

--
-- Indexes for table `category_types`
--
ALTER TABLE `category_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_module_code` (`module`,`code`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD UNIQUE KEY `uq_customers_member_number` (`member_number`),
  ADD UNIQUE KEY `uq_customers_barcode` (`barcode`),
  ADD KEY `name` (`name`),
  ADD KEY `customer_type` (`customer_type`),
  ADD KEY `idx_customers_code` (`code`),
  ADD KEY `idx_customers_org` (`organization_id`);

--
-- Indexes for table `customer_payments`
--
ALTER TABLE `customer_payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_number` (`payment_number`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `distribution_order_id` (`distribution_order_id`),
  ADD KEY `payment_date` (`payment_date`),
  ADD KEY `fk_customer_payments_sale` (`sale_id`),
  ADD KEY `idx_cp_org_unit_date` (`organization_id`,`organization_unit_id`,`payment_date`),
  ADD KEY `idx_customer_payments_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `deliveries`
--
ALTER TABLE `deliveries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `delivery_number` (`delivery_number`),
  ADD KEY `distribution_order_id` (`distribution_order_id`),
  ADD KEY `delivery_date` (`delivery_date`),
  ADD KEY `status` (`status`),
  ADD KEY `idx_deliveries_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `delivery_items`
--
ALTER TABLE `delivery_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `delivery_id` (`delivery_id`),
  ADD KEY `distribution_item_id` (`distribution_item_id`),
  ADD KEY `batch_id` (`batch_id`);

--
-- Indexes for table `distribution_items`
--
ALTER TABLE `distribution_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `distribution_order_id` (`distribution_order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `distribution_orders`
--
ALTER TABLE `distribution_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `order_date` (`order_date`),
  ADD KEY `status` (`status`),
  ADD KEY `idx_distribution_orders_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_doctors_sip` (`sip_number`),
  ADD KEY `idx_doctors_name` (`name`),
  ADD KEY `idx_doctors_active` (`is_active`);

--
-- Indexes for table `document_number_counters`
--
ALTER TABLE `document_number_counters`
  ADD PRIMARY KEY (`document_type`,`date_key`,`organization_id`,`organization_unit_id`,`location_code`),
  ADD KEY `idx_document_number_counter_date` (`date_key`);

--
-- Indexes for table `document_number_types`
--
ALTER TABLE `document_number_types`
  ADD PRIMARY KEY (`document_type`),
  ADD UNIQUE KEY `uq_document_number_prefix` (`prefix`);

--
-- Indexes for table `drug_interactions`
--
ALTER TABLE `drug_interactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_drug_interactions_pair` (`ingredient_a_id`,`ingredient_b_id`),
  ADD KEY `idx_drug_interactions_ingredient_b` (`ingredient_b_id`),
  ADD KEY `idx_drug_interactions_severity` (`severity`),
  ADD KEY `idx_drug_interactions_active` (`is_active`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `expense_number` (`expense_number`),
  ADD KEY `expense_date` (`expense_date`),
  ADD KEY `category` (`category`),
  ADD KEY `idx_expenses_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `goods_receipts`
--
ALTER TABLE `goods_receipts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `receipt_number` (`receipt_number`),
  ADD KEY `purchase_order_id` (`purchase_order_id`),
  ADD KEY `received_date` (`received_date`),
  ADD KEY `status` (`status`),
  ADD KEY `idx_goods_receipts_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `goods_receipt_items`
--
ALTER TABLE `goods_receipt_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `goods_receipt_id` (`goods_receipt_id`),
  ADD KEY `purchase_order_item_id` (`purchase_order_item_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `idx_gri_product_unit` (`product_id`,`unit_id`),
  ADD KEY `idx_gri_batch_expiry` (`batch_number`,`expired_at`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_prescriptions_number` (`prescription_number`),
  ADD KEY `idx_prescriptions_sale` (`sale_id`),
  ADD KEY `idx_prescriptions_customer` (`customer_id`),
  ADD KEY `idx_prescriptions_doctor` (`doctor_id`),
  ADD KEY `idx_prescriptions_date` (`prescription_date`),
  ADD KEY `idx_prescriptions_status` (`status`),
  ADD KEY `idx_prescriptions_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `prescription_items`
--
ALTER TABLE `prescription_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_prescription_items_prescription` (`prescription_id`),
  ADD KEY `idx_prescription_items_product_unit` (`product_id`,`unit_id`),
  ADD KEY `idx_prescription_items_sale_item` (`sale_item_id`);

--
-- Indexes for table `print_templates`
--
ALTER TABLE `print_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD KEY `barcode` (`barcode`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `unit_id` (`unit_id`),
  ADD KEY `idx_products_active_category` (`is_active`,`category_id`),
  ADD KEY `idx_products_name` (`name`),
  ADD KEY `idx_products_deleted_at` (`deleted_at`);

--
-- Indexes for table `product_attributes`
--
ALTER TABLE `product_attributes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pa_product_type` (`product_id`,`attr_type`),
  ADD KEY `idx_pa_type_group` (`attr_type`,`attr_group`),
  ADD KEY `idx_pa_ref` (`ref_type`,`ref_id`);

--
-- Indexes for table `product_batches`
--
ALTER TABLE `product_batches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `goods_receipt_item_id` (`goods_receipt_item_id`),
  ADD KEY `batch_number` (`batch_number`),
  ADD KEY `expired_at` (`expired_at`),
  ADD KEY `product_id_expired_at` (`product_id`,`expired_at`),
  ADD KEY `idx_product_batches_product_status` (`product_id`,`status`,`quantity_remaining`),
  ADD KEY `idx_product_batches_fefo` (`product_id`,`status`,`expired_at`,`quantity_remaining`),
  ADD KEY `idx_product_batches_number` (`batch_number`),
  ADD KEY `idx_pb_unit_fefo` (`organization_unit_id`,`product_id`,`status`,`expired_at`,`id`),
  ADD KEY `idx_product_batches_tenant_unit` (`organization_id`,`organization_unit_id`),
  ADD KEY `idx_pb_fefo` (`product_id`,`status`,(-31));

--
-- Indexes for table `product_details`
--
ALTER TABLE `product_details`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_id` (`product_id`),
  ADD KEY `drug_class` (`drug_class`),
  ADD KEY `idx_pd_drug_class` (`drug_class`);

--
-- Indexes for table `product_dosage_forms`
--
ALTER TABLE `product_dosage_forms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `is_active` (`is_active`);

--
-- Indexes for table `product_drug_classes`
--
ALTER TABLE `product_drug_classes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `is_active` (`is_active`);

--
-- Indexes for table `product_prices`
--
ALTER TABLE `product_prices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_product_prices_rule` (`product_id`,`unit_id`,`customer_key`,`min_qty`,`from_key`),
  ADD UNIQUE KEY `uq_product_prices_open` (`product_id`,`unit_id`,`customer_key`,`min_qty`,`open_key`),
  ADD KEY `idx_product_prices_lookup` (`product_id`,`unit_id`,`is_active`,`customer_type`,`min_qty`,`valid_from`,`valid_to`),
  ADD KEY `idx_product_prices_period` (`valid_from`,`valid_to`);

--
-- Indexes for table `product_recalls`
--
ALTER TABLE `product_recalls`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_product_recalls_number` (`recall_number`),
  ADD KEY `idx_product_recalls_status` (`status`),
  ADD KEY `idx_product_recalls_date` (`recalled_at`),
  ADD KEY `idx_product_recalls_organization` (`organization_id`);

--
-- Indexes for table `product_recall_batches`
--
ALTER TABLE `product_recall_batches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_recall_batches` (`recall_id`,`batch_id`),
  ADD KEY `idx_recall_batches_batch` (`batch_id`);

--
-- Indexes for table `product_recall_products`
--
ALTER TABLE `product_recall_products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_recall_products` (`recall_id`,`product_id`),
  ADD KEY `idx_recall_products_product` (`product_id`);

--
-- Indexes for table `product_units`
--
ALTER TABLE `product_units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_product_units_product_unit` (`product_id`,`unit_id`),
  ADD UNIQUE KEY `uq_product_units_base` (`product_id`,`base_key`),
  ADD UNIQUE KEY `uq_product_units_barcode` (`barcode`),
  ADD KEY `idx_product_units_unit` (`unit_id`),
  ADD KEY `idx_product_units_product_active` (`product_id`,`is_active`);

--
-- Indexes for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `order_date` (`order_date`),
  ADD KEY `status` (`status`),
  ADD KEY `idx_purchase_orders_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_order_id` (`purchase_order_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `idx_poi_product_unit` (`product_id`,`unit_id`);

--
-- Indexes for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `return_number` (`return_number`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `goods_receipt_id` (`goods_receipt_id`),
  ADD KEY `return_date` (`return_date`),
  ADD KEY `status` (`status`),
  ADD KEY `idx_purchase_returns_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `purchase_return_items`
--
ALTER TABLE `purchase_return_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_return_id` (`purchase_return_id`),
  ADD KEY `goods_receipt_item_id` (`goods_receipt_item_id`),
  ADD KEY `batch_id` (`batch_id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_sale_number` (`sale_number`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `sale_date` (`sale_date`),
  ADD KEY `status` (`status`),
  ADD KEY `payment_status` (`payment_status`),
  ADD KEY `idx_sales_status_id` (`status`,`id`),
  ADD KEY `idx_sales_payment_due` (`payment_status`,`due_date`),
  ADD KEY `idx_sales_org_unit_status` (`organization_id`,`organization_unit_id`,`status`,`id`),
  ADD KEY `idx_sales_org_unit_date` (`organization_id`,`organization_unit_id`,`sale_date`),
  ADD KEY `idx_sales_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `sales_audit_logs`
--
ALTER TABLE `sales_audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `sales_number_reservations`
--
ALTER TABLE `sales_number_reservations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_sales_number_reservation_key` (`reservation_key`),
  ADD UNIQUE KEY `uq_sales_number_reservation_number` (`sale_number`),
  ADD UNIQUE KEY `uq_sales_number_reservation_sale` (`sale_id`),
  ADD KEY `idx_sales_number_reservation_user_status` (`user_id`,`status`),
  ADD KEY `idx_sales_number_reservation_created` (`created_at`),
  ADD KEY `idx_snr_status_created` (`status`,`created_at`),
  ADD KEY `idx_snr_org_unit_status` (`organization_id`,`organization_unit_id`,`status`),
  ADD KEY `idx_sales_number_reservations_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `sales_returns`
--
ALTER TABLE `sales_returns`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `return_number` (`return_number`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `delivery_id` (`delivery_id`),
  ADD KEY `return_date` (`return_date`),
  ADD KEY `status` (`status`),
  ADD KEY `fk_sales_returns_sale` (`sale_id`),
  ADD KEY `idx_sales_returns_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `sales_return_items`
--
ALTER TABLE `sales_return_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sales_return_id` (`sales_return_id`),
  ADD KEY `delivery_item_id` (`delivery_item_id`),
  ADD KEY `batch_id` (`batch_id`),
  ADD KEY `fk_sales_return_items_sale_item` (`sale_item_id`);

--
-- Indexes for table `sale_additional_charges`
--
ALTER TABLE `sale_additional_charges`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sale_additional_charges_sale_id` (`sale_id`);

--
-- Indexes for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `batch_id` (`batch_id`),
  ADD KEY `idx_sale_items_sale_id` (`sale_id`),
  ADD KEY `idx_sale_items_product_unit` (`product_id`,`unit_id`);

--
-- Indexes for table `sale_payments`
--
ALTER TABLE `sale_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sale_payments_sale` (`sale_id`),
  ADD KEY `idx_sale_payments_method` (`payment_method`),
  ADD KEY `idx_sale_payments_paid_at` (`paid_at`),
  ADD KEY `idx_sale_payments_reference` (`reference_number`);

--
-- Indexes for table `sale_sync_requests`
--
ALTER TABLE `sale_sync_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_sale_sync_user_key` (`user_id`,`idempotency_key`),
  ADD KEY `sale_sync_requests_sale_id_index` (`sale_id`),
  ADD KEY `idx_ssr_sale_created` (`sale_id`,`created_at`),
  ADD KEY `idx_sale_sync_requests_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `batch_id` (`batch_id`),
  ADD KEY `movement_date` (`movement_date`),
  ADD KEY `reference_type_reference_id` (`reference_type`,`reference_id`),
  ADD KEY `product_id_movement_date` (`product_id`,`movement_date`),
  ADD KEY `idx_sm_unit_ref` (`organization_unit_id`,`reference_type`,`reference_id`),
  ADD KEY `idx_stock_movements_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `stock_opnames`
--
ALTER TABLE `stock_opnames`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `opname_number` (`opname_number`),
  ADD KEY `opname_date` (`opname_date`),
  ADD KEY `status` (`status`),
  ADD KEY `idx_stock_opnames_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `stock_opname_items`
--
ALTER TABLE `stock_opname_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `stock_opname_id_batch_id` (`stock_opname_id`,`batch_id`),
  ADD KEY `stock_opname_id` (`stock_opname_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `batch_id` (`batch_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `name` (`name`);

--
-- Indexes for table `supplier_payments`
--
ALTER TABLE `supplier_payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_number` (`payment_number`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `purchase_order_id` (`purchase_order_id`),
  ADD KEY `payment_date` (`payment_date`),
  ADD KEY `idx_supplier_payments_tenant_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `abbreviation` (`abbreviation`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `active_ingredients`
--
ALTER TABLE `active_ingredients`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `cash_transactions`
--
ALTER TABLE `cash_transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `category_types`
--
ALTER TABLE `category_types`
  MODIFY `id` tinyint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `customer_payments`
--
ALTER TABLE `customer_payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `deliveries`
--
ALTER TABLE `deliveries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `delivery_items`
--
ALTER TABLE `delivery_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `distribution_items`
--
ALTER TABLE `distribution_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `distribution_orders`
--
ALTER TABLE `distribution_orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `drug_interactions`
--
ALTER TABLE `drug_interactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `goods_receipts`
--
ALTER TABLE `goods_receipts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `goods_receipt_items`
--
ALTER TABLE `goods_receipt_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prescription_items`
--
ALTER TABLE `prescription_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `print_templates`
--
ALTER TABLE `print_templates`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `product_attributes`
--
ALTER TABLE `product_attributes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `product_batches`
--
ALTER TABLE `product_batches`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_details`
--
ALTER TABLE `product_details`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `product_dosage_forms`
--
ALTER TABLE `product_dosage_forms`
  MODIFY `id` tinyint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `product_drug_classes`
--
ALTER TABLE `product_drug_classes`
  MODIFY `id` tinyint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `product_prices`
--
ALTER TABLE `product_prices`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_recalls`
--
ALTER TABLE `product_recalls`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_recall_batches`
--
ALTER TABLE `product_recall_batches`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_recall_products`
--
ALTER TABLE `product_recall_products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_units`
--
ALTER TABLE `product_units`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_return_items`
--
ALTER TABLE `purchase_return_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sales_audit_logs`
--
ALTER TABLE `sales_audit_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sales_number_reservations`
--
ALTER TABLE `sales_number_reservations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `sales_returns`
--
ALTER TABLE `sales_returns`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sales_return_items`
--
ALTER TABLE `sales_return_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sale_additional_charges`
--
ALTER TABLE `sale_additional_charges`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_items`
--
ALTER TABLE `sale_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_payments`
--
ALTER TABLE `sale_payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_sync_requests`
--
ALTER TABLE `sale_sync_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `stock_movements`
--
ALTER TABLE `stock_movements`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stock_opnames`
--
ALTER TABLE `stock_opnames`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stock_opname_items`
--
ALTER TABLE `stock_opname_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `supplier_payments`
--
ALTER TABLE `supplier_payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `customer_payments`
--
ALTER TABLE `customer_payments`
  ADD CONSTRAINT `customer_payments_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `customer_payments_distribution_order_id_foreign` FOREIGN KEY (`distribution_order_id`) REFERENCES `distribution_orders` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_customer_payments_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `deliveries`
--
ALTER TABLE `deliveries`
  ADD CONSTRAINT `deliveries_distribution_order_id_foreign` FOREIGN KEY (`distribution_order_id`) REFERENCES `distribution_orders` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `delivery_items`
--
ALTER TABLE `delivery_items`
  ADD CONSTRAINT `delivery_items_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `product_batches` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `delivery_items_delivery_id_foreign` FOREIGN KEY (`delivery_id`) REFERENCES `deliveries` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `delivery_items_distribution_item_id_foreign` FOREIGN KEY (`distribution_item_id`) REFERENCES `distribution_items` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `distribution_items`
--
ALTER TABLE `distribution_items`
  ADD CONSTRAINT `distribution_items_distribution_order_id_foreign` FOREIGN KEY (`distribution_order_id`) REFERENCES `distribution_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `distribution_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `distribution_orders`
--
ALTER TABLE `distribution_orders`
  ADD CONSTRAINT `distribution_orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `document_number_counters`
--
ALTER TABLE `document_number_counters`
  ADD CONSTRAINT `fk_document_number_counter_type` FOREIGN KEY (`document_type`) REFERENCES `document_number_types` (`document_type`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `drug_interactions`
--
ALTER TABLE `drug_interactions`
  ADD CONSTRAINT `fk_drug_interactions_ingredient_a` FOREIGN KEY (`ingredient_a_id`) REFERENCES `active_ingredients` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_drug_interactions_ingredient_b` FOREIGN KEY (`ingredient_b_id`) REFERENCES `active_ingredients` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `goods_receipts`
--
ALTER TABLE `goods_receipts`
  ADD CONSTRAINT `goods_receipts_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `goods_receipt_items`
--
ALTER TABLE `goods_receipt_items`
  ADD CONSTRAINT `fk_gri_product_unit` FOREIGN KEY (`product_id`,`unit_id`) REFERENCES `product_units` (`product_id`, `unit_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `goods_receipt_items_goods_receipt_id_foreign` FOREIGN KEY (`goods_receipt_id`) REFERENCES `goods_receipts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `goods_receipt_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `goods_receipt_items_purchase_order_item_id_foreign` FOREIGN KEY (`purchase_order_item_id`) REFERENCES `purchase_order_items` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `fk_prescriptions_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_prescriptions_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_prescriptions_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `prescription_items`
--
ALTER TABLE `prescription_items`
  ADD CONSTRAINT `fk_prescription_items_prescription` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_prescription_items_product_unit` FOREIGN KEY (`product_id`,`unit_id`) REFERENCES `product_units` (`product_id`, `unit_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_prescription_items_sale_item` FOREIGN KEY (`sale_item_id`) REFERENCES `sale_items` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `products_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `product_attributes`
--
ALTER TABLE `product_attributes`
  ADD CONSTRAINT `fk_pa_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `product_batches`
--
ALTER TABLE `product_batches`
  ADD CONSTRAINT `product_batches_goods_receipt_item_id_foreign` FOREIGN KEY (`goods_receipt_item_id`) REFERENCES `goods_receipt_items` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `product_batches_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `product_details`
--
ALTER TABLE `product_details`
  ADD CONSTRAINT `product_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `product_prices`
--
ALTER TABLE `product_prices`
  ADD CONSTRAINT `fk_product_prices_product_unit` FOREIGN KEY (`product_id`,`unit_id`) REFERENCES `product_units` (`product_id`, `unit_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `product_recall_batches`
--
ALTER TABLE `product_recall_batches`
  ADD CONSTRAINT `fk_recall_batches_batch` FOREIGN KEY (`batch_id`) REFERENCES `product_batches` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_recall_batches_recall` FOREIGN KEY (`recall_id`) REFERENCES `product_recalls` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `product_recall_products`
--
ALTER TABLE `product_recall_products`
  ADD CONSTRAINT `fk_recall_products_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_recall_products_recall` FOREIGN KEY (`recall_id`) REFERENCES `product_recalls` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `product_units`
--
ALTER TABLE `product_units`
  ADD CONSTRAINT `fk_product_units_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_product_units_unit` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `purchase_orders_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `purchase_order_items`
--
ALTER TABLE `purchase_order_items`
  ADD CONSTRAINT `fk_poi_product_unit` FOREIGN KEY (`product_id`,`unit_id`) REFERENCES `product_units` (`product_id`, `unit_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_order_items_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD CONSTRAINT `purchase_returns_goods_receipt_id_foreign` FOREIGN KEY (`goods_receipt_id`) REFERENCES `goods_receipts` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_returns_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `purchase_return_items`
--
ALTER TABLE `purchase_return_items`
  ADD CONSTRAINT `purchase_return_items_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `product_batches` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_return_items_goods_receipt_item_id_foreign` FOREIGN KEY (`goods_receipt_item_id`) REFERENCES `goods_receipt_items` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `purchase_return_items_purchase_return_id_foreign` FOREIGN KEY (`purchase_return_id`) REFERENCES `purchase_returns` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `sales_audit_logs`
--
ALTER TABLE `sales_audit_logs`
  ADD CONSTRAINT `fk_sales_audit_logs_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `sales_number_reservations`
--
ALTER TABLE `sales_number_reservations`
  ADD CONSTRAINT `fk_sales_number_reservation_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `sales_returns`
--
ALTER TABLE `sales_returns`
  ADD CONSTRAINT `fk_sales_returns_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `sales_returns_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `sales_returns_delivery_id_foreign` FOREIGN KEY (`delivery_id`) REFERENCES `deliveries` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `sales_return_items`
--
ALTER TABLE `sales_return_items`
  ADD CONSTRAINT `fk_sales_return_items_sale_item` FOREIGN KEY (`sale_item_id`) REFERENCES `sale_items` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `sales_return_items_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `product_batches` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `sales_return_items_delivery_item_id_foreign` FOREIGN KEY (`delivery_item_id`) REFERENCES `delivery_items` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `sales_return_items_sales_return_id_foreign` FOREIGN KEY (`sales_return_id`) REFERENCES `sales_returns` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sale_additional_charges`
--
ALTER TABLE `sale_additional_charges`
  ADD CONSTRAINT `fk_sale_additional_charges_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD CONSTRAINT `fk_sale_items_product_unit` FOREIGN KEY (`product_id`,`unit_id`) REFERENCES `product_units` (`product_id`, `unit_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `sale_items_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `product_batches` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `sale_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `sale_items_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `sale_payments`
--
ALTER TABLE `sale_payments`
  ADD CONSTRAINT `fk_sale_payments_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `sale_sync_requests`
--
ALTER TABLE `sale_sync_requests`
  ADD CONSTRAINT `sale_sync_requests_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD CONSTRAINT `stock_movements_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `product_batches` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `stock_movements_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `stock_opname_items`
--
ALTER TABLE `stock_opname_items`
  ADD CONSTRAINT `stock_opname_items_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `product_batches` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `stock_opname_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `stock_opname_items_stock_opname_id_foreign` FOREIGN KEY (`stock_opname_id`) REFERENCES `stock_opnames` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `supplier_payments`
--
ALTER TABLE `supplier_payments`
  ADD CONSTRAINT `supplier_payments_purchase_order_id_foreign` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `supplier_payments_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
