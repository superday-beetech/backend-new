-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 03, 2026 at 06:23 PM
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
-- Database: `cakra`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_access_tokens`
--

CREATE TABLE `auth_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `family_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `token_hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `access_token_hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `consumed_at` datetime DEFAULT NULL,
  `expires_at` datetime NOT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `replaced_by_hash` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_access_tokens`
--

INSERT INTO `auth_access_tokens` (`id`, `user_id`, `family_id`, `token_hash`, `access_token_hash`, `user_agent`, `ip_address`, `consumed_at`, `expires_at`, `revoked_at`, `replaced_by_hash`, `created_at`) VALUES
(4, 1, 'fb288b718974595093900f5c066773e3', '568265159cc47b3341dea21bb7211f17c24b2467b9d6505cf714c433fa5b1b38', 'ff7150ab0ce8d070ab25c80e4b4f18682fd8f343fdd34d91f5e5eb0c411acdd8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 01:57:16', NULL, NULL, '2026-10-30 01:57:16'),
(5, 1, '6ac7a41f02627767e2fd765269f6952c', 'be06f263115d238133d12f0ddf616a76bd348946aad967c8cc1ceebbb00517ee', '2f08d034f806be0833f388ab17f1281dcc89eb54825da7e0f0b8417add1e0303', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 02:02:37', NULL, NULL, '2026-10-30 02:02:37'),
(6, 1, '9117cd797cfc5d7d4b0114ea00e66ab2', '589e159f125c1aa4dc8b939fcd6acfb046327ba9f4aa68e45fe068a1eb3fbe14', '448354221a90c71c64cd28cbb06f735694215a1f0cd031ce156d15a2d6b3a08e', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 02:05:15', NULL, NULL, '2026-10-30 02:05:15'),
(7, 1, '91a6d7b1f74dc15a30925a68a7aeac28', 'b3c65e848094702a750d144a96d38cf3b7812f6d2bc1c9a30467305463e100cc', '41c8d9b9db6098c2fb8dfc0bfec482573d32291380eaa781aeb6d055c12da106', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 02:09:37', NULL, NULL, '2026-10-30 02:09:37'),
(8, 1, 'fd0daaea86b0e73e52bdfbe6c5f5e065', 'f1558700179bd53babe90681548b260dc2ac27ccd2e2b7a624b25a62f6294731', '8a26f93e804d6c712fd7e5df5521338c6159a2bdb5493d268a14388ff577ba2f', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 02:23:24', NULL, NULL, '2026-10-30 02:23:24'),
(9, 1, 'a43a968bedf94ed746d2871004b7c813', '8025eb3d542ebeded872455295ce0f4b5c36b961d0396d58074da7e14f4a16d4', '04b34c0936832638cd09ebdc1e235e62f85f382193efb204c06c54d266337df2', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 02:46:24', NULL, NULL, '2026-10-30 02:46:24'),
(10, 1, 'a6b23e17543267c297f8efb8c5c1af94', '628a05f03327afbcad3846c303cd7185c98cb19cd5083d892a654bb15720faf8', '01a5ead928950c089021aca76c1cd355ab6e2c68bd96c7e7ab114e40dbcb4c94', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 03:02:00', NULL, NULL, '2026-10-30 03:02:00'),
(11, 1, '135943a2e00767bae547d261ccab2199', '7899998ae6e775ff67ac416c60f768af3f683ede115678af832b8ef29d461011', '2fc9d1ea1b33fa17e2f263bbb26d807aa99cb9ca558ad49d4790a9c6ba242085', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 03:24:51', NULL, NULL, '2026-10-30 03:24:51'),
(12, 1, '8c862b19161c97d0fe7dddb40ab76400', '8d46557c429324978bf9ecab618e8d8bc56384738c055fb142d2cbecfbf1ea1e', 'f971113c910057f41d16d937e118dd10583112b7a973cc06ac2869bc402bdc51', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 03:45:16', NULL, NULL, '2026-10-30 03:45:16'),
(13, 1, 'd88ae77a31fe19468c56865cb99c0aab', 'a391bcc096045f89aca77376f5784c5183f58742f61a3513b780ac0187eb4a0f', '05ea56e1849f4513cd078fe818d7530522bca00068b21a9e23e80024d217c017', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 03:56:19', NULL, NULL, '2026-10-30 03:56:19'),
(14, 1, 'a94b8be5e0cd83ec4e60238567f100fe', '4d5c1c8e2fef22ef2d908d4ac4bf954c2c1d2ba33298cad274830e0d8115eb04', '73ad167ad42aab9d0db906781602b828789822a374c9308bea36ae0c0eee0fbc', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 12:47:40', NULL, NULL, '2026-10-30 12:47:40'),
(15, 1, '6fbc84e91f9266157ba84bf6a3785fdc', 'e6e8a86ca888c582addec934e85b009c1dd63e706fe2d5076e002f58d601b1ef', 'eeb73cb3f6dd3835edff893431283b1d5b2606e5ebcb8890302eba3189959d25', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 13:35:01', NULL, NULL, '2026-10-30 13:35:01'),
(16, 1, '1de84a2f17943f10ba9b897f922a270d', '45d85bafba627318f866b286ebb8da64924e0345fb1358558d50c851a7a17401', '62e1718ee75b857c84e7acd8f94ad0bb6d5f48b265e21c0abda7f549f32cdde8', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 13:51:18', NULL, NULL, '2026-10-30 13:51:18'),
(17, 1, '4b4c3e109d23a1b15de254241ef51640', '56fc7c642d265ebfb991f0066b6983e3ea6ae456f3baffaf5d0b50467796529e', '9be3bca1569db83b8105550e9a043e202df89ace20fba95f5ae7fb3b675d3cea', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 14:11:50', NULL, NULL, '2026-10-30 14:11:50'),
(18, 1, '47fd50889fd7f4e80a7639b27b27ca75', '20397cc9a201b36d2ecc9b87600e34ff41863be8d9632cd4915673da3fe64a34', 'bc8088c0e30c50ff8c067519ff8767b034103ec2a9469285edb76d35b398ec59', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 14:30:10', NULL, NULL, '2026-10-30 14:30:10'),
(19, 1, 'c3c2c2d27540dd6cb81b99ffc7da8432', 'f357ed09efca424ee39f685bbff8dee38b86bc2967422f73cfd99db809f9d43b', 'ebc24e7df6149b9eeee15c631d102f4cd95e687ac27ed5cf886a3583cd7c521d', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 15:30:39', NULL, NULL, '2026-10-30 15:30:39'),
(20, 1, '1287c1595de95f9332a02eae900132ac', '0ef62beba831beb8a416f3043e0c1979cf8007a46e574a40a529d88480474efb', 'b0fc9cea2eac5e18421b6e4ca3173af43b725ac04cfb9cae19d77b6c88586714', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', '::1', NULL, '2026-10-31 16:00:05', NULL, NULL, '2026-10-30 16:00:05');

-- --------------------------------------------------------

--
-- Table structure for table `auth_groups`
--

CREATE TABLE `auth_groups` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_groups`
--

INSERT INTO `auth_groups` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', 'Akses penuh pengelolaan sistem ACN', NULL, NULL),
(2, 'admin', 'Administrator operasional sistem', NULL, NULL),
(3, 'user', 'Bebas', NULL, NULL),
(4, 'developer', 'Pengembang sistem', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `auth_groups_permissions`
--

CREATE TABLE `auth_groups_permissions` (
  `group_id` int UNSIGNED NOT NULL,
  `permission_id` int UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_groups_permissions`
--

INSERT INTO `auth_groups_permissions` (`group_id`, `permission_id`, `created_at`) VALUES
(1, 11, '2026-10-26 18:28:37'),
(1, 12, '2026-10-26 18:28:37'),
(1, 22, '2026-10-26 18:28:37');

-- --------------------------------------------------------

--
-- Table structure for table `auth_groups_users`
--

CREATE TABLE `auth_groups_users` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `group` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_groups_users`
--

INSERT INTO `auth_groups_users` (`id`, `user_id`, `group`, `created_at`) VALUES
(2, 2, 'user', '2026-10-20 22:30:50'),
(4, 1, 'developer', '0000-00-00 00:00:00'),
(5, 1, 'superadmin', '0000-00-00 00:00:00'),
(6, 3, 'developer', '0000-00-00 00:00:00'),
(7, 3, 'user', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `auth_identities`
--

CREATE TABLE `auth_identities` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `secret2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `expires` datetime DEFAULT NULL,
  `extra` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `force_reset` tinyint(1) NOT NULL DEFAULT '0',
  `last_used_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_identities`
--

INSERT INTO `auth_identities` (`id`, `user_id`, `type`, `name`, `secret`, `secret2`, `expires`, `extra`, `force_reset`, `last_used_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'email_password', 'hactived@gmail.com', '', '', NULL, NULL, 0, '2026-12-02 20:24:31', '2026-10-19 21:33:03', '2026-12-02 20:24:31');

-- --------------------------------------------------------

--
-- Table structure for table `auth_logins`
--

CREATE TABLE `auth_logins` (
  `id` int UNSIGNED NOT NULL,
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_agent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `identifier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_logins`
--

INSERT INTO `auth_logins` (`id`, `ip_address`, `user_agent`, `id_type`, `identifier`, `user_id`, `date`, `success`) VALUES
(60, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 02:09:02', 1),
(61, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 13:11:42', 1),
(62, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 23:10:43', 1),
(63, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-01 17:13:36', 1),
(64, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-01 18:23:45', 1),
(65, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-01 22:03:15', 1),
(66, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-01 23:01:31', 1),
(67, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-01 23:58:26', 1),
(68, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-02 04:52:07', 1),
(69, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-02 05:02:53', 1),
(70, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-03 18:44:52', 1),
(71, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-03 23:40:11', 1),
(72, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-04 08:37:14', 1),
(73, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-04 22:47:19', 1),
(74, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-05 09:03:26', 1),
(75, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-05 12:28:55', 1),
(76, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-06 01:16:46', 1),
(77, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-06 01:50:25', 1),
(78, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-06 17:16:19', 1),
(79, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-06 18:11:58', 1),
(80, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-07 08:43:31', 1),
(81, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-07 20:37:47', 1),
(82, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-08 05:24:12', 1),
(83, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-08 17:48:54', 1),
(84, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-08 22:40:00', 1),
(85, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-09 02:35:33', 1),
(86, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-09 02:36:00', 1),
(87, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-09 08:53:08', 1),
(88, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-09 21:34:27', 1),
(89, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-10 08:28:44', 1),
(90, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-10 20:04:06', 1),
(91, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-10 23:20:08', 1),
(92, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-11 12:02:23', 1),
(93, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', 'username', 'hactived', 1, '2026-11-11 12:05:32', 1),
(94, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-11 12:13:19', 1),
(95, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-12 11:07:31', 1),
(96, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-12 15:31:25', 1),
(97, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-12 15:55:24', 1),
(98, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-12 16:06:59', 1),
(99, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-13 01:21:44', 1),
(100, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-14 16:17:35', 1),
(101, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-14 16:40:39', 1),
(102, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-14 17:53:27', 1),
(103, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-14 19:54:43', 1),
(104, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-15 00:03:28', 1),
(105, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-15 03:49:05', 1),
(106, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-15 18:34:25', 1),
(107, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-17 21:38:28', 1),
(108, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-17 22:13:52', 1),
(109, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-18 00:56:47', 1),
(110, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-18 01:33:42', 1),
(111, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-18 04:10:31', 1),
(112, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-18 18:00:28', 1),
(113, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 6.0.1; Moto G (4)) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Mobile Safari/537.36', 'username', 'hactived', 1, '2026-11-18 19:05:31', 1),
(114, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-18 22:40:53', 1),
(115, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-19 01:47:18', 1),
(116, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-19 08:35:51', 1),
(117, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-19 09:51:10', 1),
(118, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-19 17:20:59', 1),
(119, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-19 22:31:04', 1),
(120, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-20 17:14:48', 1),
(121, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-20 17:29:34', 1),
(122, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-21 13:16:25', 1),
(123, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-22 19:44:28', 1),
(124, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-22 23:15:35', 1),
(125, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-23 01:39:55', 1),
(126, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-23 10:42:09', 1),
(127, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-23 21:47:04', 1),
(128, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-23 22:06:41', 1),
(129, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-23 22:06:58', 1),
(130, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-24 05:57:00', 1),
(131, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-24 06:10:54', 1),
(132, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-24 06:15:27', 1),
(133, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-24 06:16:31', 1),
(134, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-24 06:17:28', 1),
(135, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-24 21:06:29', 1),
(136, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-25 19:22:56', 1),
(137, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-26 14:00:30', 1),
(138, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-27 17:35:33', 1),
(139, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-28 05:01:53', 1),
(140, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-28 05:38:38', 1),
(141, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-28 05:52:38', 1),
(142, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-28 09:27:25', 1),
(143, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-28 17:18:44', 1),
(144, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-28 20:05:24', 1),
(145, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-29 06:27:01', 1),
(146, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-29 10:55:42', 1),
(147, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-29 11:17:55', 1),
(148, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-29 15:42:36', 1),
(149, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-29 20:37:23', 1),
(150, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-11-30 14:42:57', 1),
(151, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-12-01 07:43:37', 1),
(152, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-12-01 13:53:40', 1),
(153, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-12-01 19:12:04', 1),
(154, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-12-02 03:14:29', 1),
(155, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-12-02 11:47:20', 1),
(156, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-12-02 20:24:31', 1);

-- --------------------------------------------------------

--
-- Table structure for table `auth_permissions`
--

CREATE TABLE `auth_permissions` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_permissions`
--

INSERT INTO `auth_permissions` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(11, 'backend.emailtemplates.preview', '122a templates', '2026-10-25 15:54:16', '2026-10-26 15:25:47'),
(12, 'backend.navigation.view', 'Memberi izin untuk melihat Backend Navigation melalui modul Backend.', '2026-10-25 15:54:16', '2026-10-25 15:54:16'),
(13, 'backend.settings.view', 'Memberi izin untuk melihat Backend Settings melalui modul Backend.', '2026-10-25 15:54:16', '2026-10-25 15:54:16'),
(14, 'routeregistry.apply', 'Memberi izin untuk menerapkan konfigurasi Routeregistry melalui modul RouteRegistry.', '2026-10-25 15:54:16', '2026-10-25 15:54:16'),
(15, 'routeregistry.getverbs', 'Memberi izin untuk menjalankan operasi Routeregistry melalui modul RouteRegistry.', '2026-10-25 15:54:16', '2026-10-25 15:54:16'),
(16, 'routeregistry.previewshieldpermissions', 'Memberi izin untuk menjalankan operasi Routeregistry melalui modul RouteRegistry.', '2026-10-25 15:54:16', '2026-10-25 15:54:16'),
(17, 'routeregistry.registered', 'Memberi izin untuk melihat daftar endpoint terdaftar Routeregistry melalui modul RouteRegistry.', '2026-10-25 15:54:16', '2026-10-25 15:54:16'),
(18, 'routeregistry.scan', 'Memberi izin untuk memindai dan menginventarisasi Routeregistry melalui modul RouteRegistry.', '2026-10-25 15:54:16', '2026-10-25 15:54:16'),
(19, 'routeregistry.syncpermissions', 'Memberi izin untuk menyinkronkan permission Routeregistry melalui modul RouteRegistry.', '2026-10-25 15:54:16', '2026-10-25 15:54:16'),
(20, 'routeregistry.syncshieldpermissions', 'Memberi izin untuk menjalankan operasi Routeregistry melalui modul RouteRegistry.', '2026-10-25 15:54:16', '2026-10-25 15:54:16'),
(21, 'routeregistry.update', 'Memberi izin untuk memperbarui Routeregistry melalui modul RouteRegistry.', '2026-10-25 15:54:16', '2026-10-25 15:54:16'),
(22, 'routeregistry.view', 'Memberi izin untuk melihat Routeregistry melalui modul RouteRegistry.', '2026-10-25 15:54:16', '2026-10-25 15:54:16');

-- --------------------------------------------------------

--
-- Table structure for table `auth_permissions_users`
--

CREATE TABLE `auth_permissions_users` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permissions_users`
--

INSERT INTO `auth_permissions_users` (`id`, `user_id`, `permission`, `created_at`) VALUES
(1, 1, 'backend.emailtemplates.preview', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `auth_rbac_audit_logs`
--

CREATE TABLE `auth_rbac_audit_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `actor_user_id` int UNSIGNED DEFAULT NULL,
  `target_user_id` int UNSIGNED DEFAULT NULL,
  `action` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `ip_address` varbinary(16) DEFAULT NULL,
  `user_agent` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_remember_tokens`
--

CREATE TABLE `auth_remember_tokens` (
  `id` int UNSIGNED NOT NULL,
  `selector` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `hashedValidator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `expires` datetime NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_token_logins`
--

CREATE TABLE `auth_token_logins` (
  `id` int UNSIGNED NOT NULL,
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_agent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `identifier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_token_logins`
--

INSERT INTO `auth_token_logins` (`id`, `ip_address`, `user_agent`, `id_type`, `identifier`, `user_id`, `date`, `success`) VALUES
(76, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 01:57:16', 1),
(77, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 02:02:37', 1),
(78, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 02:05:15', 1),
(79, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 02:09:37', 1),
(80, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-10-30 02:11:39', 0),
(81, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 02:23:24', 1),
(82, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-10-30 02:23:28', 0),
(83, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 02:46:24', 1),
(84, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 03:02:00', 1),
(85, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 03:24:51', 1),
(86, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', NULL, '2026-10-30 03:29:27', 0),
(87, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', NULL, '2026-10-30 03:29:30', 0),
(88, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 03:45:16', 1),
(89, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 03:56:19', 1),
(90, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 12:47:40', 1),
(91, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 13:35:01', 1),
(92, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 13:51:18', 1),
(93, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 14:11:50', 1),
(94, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 14:30:10', 1),
(95, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 15:30:39', 1),
(96, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'username', 'hactived', 1, '2026-10-30 16:00:05', 1),
(97, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:10:46', 0),
(98, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:10:51', 0),
(99, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:11:03', 0),
(100, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:11:33', 0),
(101, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:12:46', 0),
(102, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:13:34', 0),
(103, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:13:44', 0),
(104, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:14:26', 0),
(105, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:18:48', 0),
(106, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:19:49', 0),
(107, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:20:00', 0),
(108, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:20:23', 0),
(109, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:20:33', 0),
(110, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:21:12', 0),
(111, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:21:12', 0),
(112, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:21:13', 0),
(113, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:21:13', 0),
(114, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:21:17', 0),
(115, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:21:21', 0),
(116, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:21:43', 0),
(117, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:21:45', 0),
(118, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:21:54', 0),
(119, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:23:50', 0),
(120, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:24:22', 0),
(121, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:24:28', 0),
(122, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:24:54', 0),
(123, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:26:11', 0),
(124, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:26:17', 0),
(125, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:26:32', 0),
(126, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:38:29', 0),
(127, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:38:36', 0),
(128, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:39:22', 0),
(129, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:39:27', 0),
(130, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:39:39', 0),
(131, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:42:48', 0),
(132, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:46:37', 0),
(133, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:46:41', 0),
(134, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:47:11', 0),
(135, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:47:15', 0),
(136, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:47:37', 0),
(137, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:49:25', 0),
(138, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:52:11', 0),
(139, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:52:18', 0),
(140, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:52:51', 0),
(141, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:53:16', 0),
(142, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:54:38', 0),
(143, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 15:57:26', 0),
(144, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 16:00:22', 0),
(145, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 16:00:27', 0),
(146, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 16:03:08', 0),
(147, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 16:03:12', 0),
(148, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 16:03:20', 0),
(149, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 16:03:33', 0),
(150, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 16:04:11', 0),
(151, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 16:05:08', 0),
(152, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 16:25:30', 0),
(153, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 17:19:55', 0),
(154, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 17:32:25', 0),
(155, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 17:40:50', 0),
(156, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 17:41:16', 0),
(157, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-01 17:41:28', 0),
(158, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:08:13', 0),
(159, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:09:03', 0),
(160, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:09:23', 0),
(161, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:09:49', 0),
(162, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:10:09', 0),
(163, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:10:12', 0),
(164, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:10:58', 0),
(165, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:10:59', 0),
(166, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:11:00', 0),
(167, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:11:00', 0),
(168, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:11:07', 0),
(169, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:11:08', 0),
(170, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:11:08', 0),
(171, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:11:14', 0),
(172, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:11:14', 0),
(173, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:11:30', 0),
(174, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:11:30', 0),
(175, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:11:30', 0),
(176, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:23:36', 0),
(177, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:25:13', 0),
(178, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:25:14', 0),
(179, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:25:23', 0),
(180, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:25:26', 0),
(181, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:25:42', 0),
(182, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:27:15', 0),
(183, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:27:34', 0),
(184, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:28:33', 0),
(185, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:28:35', 0),
(186, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:29:04', 0),
(187, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:29:09', 0),
(188, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:29:29', 0),
(189, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:29:37', 0),
(190, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:56:01', 0),
(191, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:57:00', 0),
(192, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:57:00', 0),
(193, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:57:01', 0),
(194, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:57:01', 0),
(195, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:57:02', 0),
(196, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:57:26', 0),
(197, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:57:48', 0),
(198, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:57:48', 0),
(199, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:57:48', 0),
(200, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:58:26', 0),
(201, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:58:30', 0),
(202, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:58:31', 0),
(203, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:58:38', 0),
(204, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 05:59:51', 0),
(205, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:01:16', 0),
(206, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:01:16', 0),
(207, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:01:16', 0),
(208, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:01:34', 0),
(209, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:01:34', 0),
(210, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:01:35', 0),
(211, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:02:32', 0),
(212, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:02:32', 0),
(213, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:02:33', 0),
(214, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:04:43', 0),
(215, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:04:50', 0),
(216, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:04:50', 0),
(217, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:04:50', 0),
(218, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:06:19', 0),
(219, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:06:19', 0),
(220, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:06:20', 0),
(221, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:07:13', 0),
(222, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:07:18', 0),
(223, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:07:18', 0),
(224, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:07:19', 0),
(225, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:07:47', 0),
(226, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:07:52', 0),
(227, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:07:52', 0),
(228, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:07:53', 0),
(229, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:09:57', 0),
(230, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:09:57', 0),
(231, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:09:58', 0),
(232, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:10:20', 0),
(233, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:10:28', 0),
(234, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:10:28', 0),
(235, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:11:10', 0),
(236, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:11:12', 0),
(237, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:12:02', 0),
(238, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:12:03', 0),
(239, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:12:05', 0),
(240, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:12:06', 0),
(241, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:12:14', 0),
(242, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:12:21', 0),
(243, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:12:21', 0),
(244, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:12:29', 0),
(245, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:13:51', 0),
(246, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:13:58', 0),
(247, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:13:59', 0),
(248, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:14:41', 0),
(249, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:14:50', 0),
(250, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:14:50', 0),
(251, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:15:02', 0),
(252, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:15:10', 0),
(253, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:15:11', 0),
(254, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:15:53', 0),
(255, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:16:00', 0),
(256, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:16:00', 0),
(257, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:18:39', 0),
(258, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:18:43', 0),
(259, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:28:47', 0),
(260, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:28:47', 0),
(261, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:28:47', 0),
(262, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:28:54', 0),
(263, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:28:54', 0),
(264, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:05', 0),
(265, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:06', 0),
(266, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:06', 0),
(267, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:24', 0),
(268, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:25', 0),
(269, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:25', 0),
(270, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:31', 0),
(271, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:31', 0),
(272, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:31', 0),
(273, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:35', 0),
(274, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:35', 0),
(275, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:49', 0),
(276, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:50', 0),
(277, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:29:50', 0),
(278, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:30:02', 0),
(279, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:30:03', 0),
(280, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:30:03', 0),
(281, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:30:03', 0),
(282, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:30:03', 0),
(283, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:30:03', 0),
(284, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:30:03', 0),
(285, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:30:03', 0),
(286, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:30:03', 0),
(287, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:30:09', 0),
(288, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:30:09', 0),
(289, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:32:29', 0),
(290, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:32:29', 0),
(291, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:32:29', 0),
(292, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:11', 0),
(293, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:11', 0),
(294, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:12', 0),
(295, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:12', 0),
(296, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:12', 0),
(297, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:12', 0),
(298, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:12', 0),
(299, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:55', 0),
(300, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:55', 0),
(301, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:55', 0),
(302, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:57', 0),
(303, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:35:57', 0),
(304, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:36:03', 0),
(305, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:36:03', 0),
(306, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:41:39', 0),
(307, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:41:40', 0),
(308, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:41:40', 0),
(309, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:46:48', 0),
(310, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:46:51', 0),
(311, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:47:02', 0),
(312, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:47:46', 0),
(313, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:47:48', 0),
(314, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:48:12', 0),
(315, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:30', 0),
(316, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:30', 0),
(317, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:31', 0),
(318, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:42', 0),
(319, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:47', 0),
(320, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:47', 0),
(321, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:47', 0),
(322, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:54', 0),
(323, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:54', 0),
(324, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:54', 0),
(325, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:56', 0),
(326, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:49:56', 0),
(327, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:50:17', 0),
(328, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:50:17', 0),
(329, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:50:17', 0),
(330, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:58:17', 0),
(331, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:58:18', 0),
(332, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:58:18', 0),
(333, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:24', 0),
(334, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:25', 0),
(335, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:25', 0),
(336, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:27', 0),
(337, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:27', 0),
(338, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:27', 0),
(339, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:28', 0),
(340, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:28', 0),
(341, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:28', 0),
(342, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:34', 0),
(343, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:34', 0),
(344, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 06:59:34', 0),
(345, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:08', 0),
(346, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:08', 0),
(347, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:08', 0);
INSERT INTO `auth_token_logins` (`id`, `ip_address`, `user_agent`, `id_type`, `identifier`, `user_id`, `date`, `success`) VALUES
(348, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:09', 0),
(349, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:10', 0),
(350, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:10', 0),
(351, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:37', 0),
(352, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:38', 0),
(353, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:38', 0),
(354, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:51', 0),
(355, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:51', 0),
(356, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:51', 0),
(357, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:52', 0),
(358, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:52', 0),
(359, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:52', 0),
(360, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:52', 0),
(361, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:52', 0),
(362, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:53', 0),
(363, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:53', 0),
(364, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:53', 0),
(365, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:01:53', 0),
(366, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:03:24', 0),
(367, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:03:24', 0),
(368, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:03:24', 0),
(369, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:03:42', 0),
(370, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:03:43', 0),
(371, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:03:43', 0),
(372, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:03:43', 0),
(373, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:03:43', 0),
(374, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:03:43', 0),
(375, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:45', 0),
(376, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:45', 0),
(377, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:46', 0),
(378, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:50', 0),
(379, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:50', 0),
(380, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:50', 0),
(381, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:51', 0),
(382, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:51', 0),
(383, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:51', 0),
(384, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:51', 0),
(385, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:52', 0),
(386, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:05:52', 0),
(387, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:06:35', 0),
(388, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:06:35', 0),
(389, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:06:35', 0),
(390, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:06:46', 0),
(391, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:06:46', 0),
(392, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:06:46', 0),
(393, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:07:03', 0),
(394, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:07:03', 0),
(395, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:07:03', 0),
(396, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:10:41', 0),
(397, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:10:42', 0),
(398, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:10:42', 0),
(399, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:10:54', 0),
(400, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:10:54', 0),
(401, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:10:54', 0),
(402, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:11:09', 0),
(403, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:11:10', 0),
(404, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:11:10', 0),
(405, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:11:31', 0),
(406, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:11:32', 0),
(407, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:11:32', 0),
(408, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:12:07', 0),
(409, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:12:08', 0),
(410, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:12:08', 0),
(411, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:19:58', 0),
(412, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:19:58', 0),
(413, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:19:58', 0),
(414, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:20:17', 0),
(415, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:20:17', 0),
(416, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:20:32', 0),
(417, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:20:32', 0),
(418, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:20:40', 0),
(419, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:20:40', 0),
(420, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:20:43', 0),
(421, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:20:43', 0),
(422, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:22:11', 0),
(423, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:22:11', 0),
(424, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:27:11', 0),
(425, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:27:12', 0),
(426, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:27:12', 0),
(427, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:27:13', 0),
(428, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:27:13', 0),
(429, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:28:32', 0),
(430, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:28:33', 0),
(431, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:28:33', 0),
(432, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:28:59', 0),
(433, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:28:59', 0),
(434, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:28:59', 0),
(435, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:29:00', 0),
(436, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:29:00', 0),
(437, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:29:51', 0),
(438, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:29:51', 0),
(439, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:30:01', 0),
(440, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:30:01', 0),
(441, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:30:03', 0),
(442, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:30:03', 0),
(443, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:04', 0),
(444, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:04', 0),
(445, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:04', 0),
(446, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:14', 0),
(447, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:14', 0),
(448, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:14', 0),
(449, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:18', 0),
(450, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:18', 0),
(451, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:18', 0),
(452, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:23', 0),
(453, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:24', 0),
(454, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:24', 0),
(455, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:28', 0),
(456, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:28', 0),
(457, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:28', 0),
(458, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:32', 0),
(459, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:32', 0),
(460, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:31:32', 0),
(461, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:12', 0),
(462, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:13', 0),
(463, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:13', 0),
(464, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:28', 0),
(465, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:29', 0),
(466, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:29', 0),
(467, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:29', 0),
(468, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:29', 0),
(469, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:29', 0),
(470, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:29', 0),
(471, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:30', 0),
(472, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:30', 0),
(473, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:30', 0),
(474, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:30', 0),
(475, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:30', 0),
(476, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:53', 0),
(477, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:53', 0),
(478, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:53', 0),
(479, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:56', 0),
(480, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:35:56', 0),
(481, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:36:05', 0),
(482, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:36:05', 0),
(483, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:36:06', 0),
(484, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:36:06', 0),
(485, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:36:18', 0),
(486, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:36:18', 0),
(487, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:36:19', 0),
(488, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:37:08', 0),
(489, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:37:09', 0),
(490, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:37:17', 0),
(491, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:37:17', 0),
(492, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:37:19', 0),
(493, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:37:19', 0),
(494, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:38:16', 0),
(495, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:38:16', 0),
(496, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:38:16', 0),
(497, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:38:19', 0),
(498, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:38:19', 0),
(499, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:38:50', 0),
(500, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:38:50', 0),
(501, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:38:50', 0),
(502, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:38:50', 0),
(503, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:05', 0),
(504, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:06', 0),
(505, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:06', 0),
(506, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:09', 0),
(507, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:09', 0),
(508, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:24', 0),
(509, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:24', 0),
(510, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:24', 0),
(511, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:28', 0),
(512, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:28', 0),
(513, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:30', 0),
(514, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:30', 0),
(515, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:39:46', 0),
(516, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:40:05', 0),
(517, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:40:06', 0),
(518, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:40:06', 0),
(519, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:40:12', 0),
(520, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:40:12', 0),
(521, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:43:26', 0),
(522, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:43:41', 0),
(523, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:43:41', 0),
(524, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:43:41', 0),
(525, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:43:59', 0),
(526, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:43:59', 0),
(527, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:43:59', 0),
(528, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:44:03', 0),
(529, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:44:03', 0),
(530, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:46:13', 0),
(531, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:46:14', 0),
(532, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:46:14', 0),
(533, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:46:47', 0),
(534, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:46:48', 0),
(535, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:46:48', 0),
(536, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:46:50', 0),
(537, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:46:50', 0),
(538, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:48:42', 0),
(539, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:48:42', 0),
(540, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:48:43', 0),
(541, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:48:48', 0),
(542, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:48:49', 0),
(543, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:48:49', 0),
(544, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:48:51', 0),
(545, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:48:51', 0),
(546, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:12', 0),
(547, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:12', 0),
(548, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:12', 0),
(549, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:16', 0),
(550, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:16', 0),
(551, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:20', 0),
(552, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:20', 0),
(553, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:37', 0),
(554, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:37', 0),
(555, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:38', 0),
(556, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:38', 0),
(557, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:46', 0),
(558, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:47', 0),
(559, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:47', 0),
(560, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:49', 0),
(561, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:49', 0),
(562, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:57', 0),
(563, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:49:57', 0),
(564, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:50:05', 0),
(565, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:50:05', 0),
(566, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:50:07', 0),
(567, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:50:07', 0),
(568, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:50:15', 0),
(569, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:50:15', 0),
(570, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:50:22', 0),
(571, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:50:22', 0),
(572, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:51:46', 0),
(573, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:51:46', 0),
(574, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:57:57', 0),
(575, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 07:57:57', 0),
(576, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 08:32:27', 0),
(577, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 08:32:27', 0),
(578, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 08:32:27', 0),
(579, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 09:22:09', 0),
(580, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 09:22:10', 0),
(581, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 09:22:11', 0),
(582, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 09:22:11', 0),
(583, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 09:22:13', 0),
(584, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 10:36:43', 0),
(585, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 10:38:11', 0),
(586, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 11:38:46', 0),
(587, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 11:38:47', 0),
(588, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 11:38:47', 0),
(589, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 11:41:48', 0),
(590, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 11:41:49', 0),
(591, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 11:41:49', 0),
(592, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 11:41:52', 0),
(593, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-07 11:41:52', 0),
(594, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', 'access_token', '', NULL, '2026-11-11 12:08:09', 0),
(595, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', 'access_token', '', NULL, '2026-11-11 12:08:14', 0),
(596, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', 'access_token', '', NULL, '2026-11-11 12:08:14', 0),
(597, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', 'access_token', '', NULL, '2026-11-11 12:08:14', 0),
(598, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', 'access_token', '', NULL, '2026-11-11 12:08:19', 0),
(599, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', 'access_token', '', NULL, '2026-11-11 12:08:20', 0),
(600, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0', 'access_token', '', NULL, '2026-11-11 12:08:20', 0),
(601, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-14 17:53:41', 0),
(602, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:39:42', 0),
(603, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:40:21', 0),
(604, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:42:13', 0),
(605, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:42:14', 0),
(606, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:42:15', 0),
(607, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:42:15', 0),
(608, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:42:43', 0),
(609, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:42:43', 0),
(610, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:43:25', 0),
(611, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:43:25', 0),
(612, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:43:50', 0),
(613, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:43:51', 0),
(614, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:43:59', 0),
(615, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:43:59', 0),
(616, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:44:00', 0);
INSERT INTO `auth_token_logins` (`id`, `ip_address`, `user_agent`, `id_type`, `identifier`, `user_id`, `date`, `success`) VALUES
(617, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:44:00', 0),
(618, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:44:15', 0),
(619, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:44:15', 0),
(620, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:45:10', 0),
(621, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:45:10', 0),
(622, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:45:24', 0),
(623, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:45:24', 0),
(624, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:45:39', 0),
(625, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:45:39', 0),
(626, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:45:47', 0),
(627, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:45:47', 0),
(628, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:48:20', 0),
(629, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:48:20', 0),
(630, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:48:51', 0),
(631, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:48:51', 0),
(632, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:30', 0),
(633, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:30', 0),
(634, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:31', 0),
(635, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:31', 0),
(636, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:33', 0),
(637, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:33', 0),
(638, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:33', 0),
(639, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:33', 0),
(640, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:34', 0),
(641, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:34', 0),
(642, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:35', 0),
(643, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:35', 0),
(644, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:35', 0),
(645, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-23 10:54:36', 0),
(646, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-25 19:22:39', 0),
(647, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-25 19:22:59', 0),
(648, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-28 06:28:44', 0),
(649, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-28 06:32:24', 0),
(650, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-28 06:45:25', 0),
(651, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-28 06:52:57', 0),
(652, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-28 06:56:03', 0),
(653, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-28 07:00:26', 0),
(654, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'access_token', '', NULL, '2026-11-28 07:34:26', 0);

-- --------------------------------------------------------

--
-- Table structure for table `core_organizations`
--

CREATE TABLE `core_organizations` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `legal_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `organization_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `timezone` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Asia/Jakarta',
  `currency` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'IDR',
  `settings` json DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `core_organizations`
--

INSERT INTO `core_organizations` (`id`, `code`, `slug`, `name`, `legal_name`, `organization_type`, `status`, `timezone`, `currency`, `settings`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'M001', 'cakra_nata', 'Cakra Nata', 'ACN', 'foundation', 'active', 'Asia/Jakarta', 'IDR', NULL, NULL, NULL, NULL),
(2, 'CNA', 'cakra-nata-group', 'Cakra Nata Group', 'Cakra Nata Groups', 'government', 'active', 'Asia/Jakarta', 'IDR', NULL, '2026-11-07 05:57:48', '2026-11-07 06:16:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `core_organization_memberships`
--

CREATE TABLE `core_organization_memberships` (
  `id` bigint UNSIGNED NOT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `membership_role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'member',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `default_user_id` int UNSIGNED GENERATED ALWAYS AS (if((`is_default` = 1),`user_id`,NULL)) VIRTUAL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `core_organization_memberships`
--

INSERT INTO `core_organization_memberships` (`id`, `organization_id`, `user_id`, `unit_id`, `membership_role`, `status`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 'staff', 'active', 0, NULL, '2026-11-07 07:50:26'),
(2, 2, 1, 3, 'owner', 'active', 1, '2026-11-07 05:57:48', '2026-11-28 07:15:09');

-- --------------------------------------------------------

--
-- Table structure for table `core_organization_membership_units`
--

CREATE TABLE `core_organization_membership_units` (
  `id` bigint UNSIGNED NOT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `membership_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `default_membership_id` bigint UNSIGNED GENERATED ALWAYS AS (if((`is_default` = 1),`membership_id`,NULL)) VIRTUAL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_organization_membership_units`
--

INSERT INTO `core_organization_membership_units` (`id`, `organization_id`, `membership_id`, `organization_unit_id`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 1, '2026-11-23 12:24:56', '2026-11-23 12:24:56'),
(4, 2, 2, 3, 1, '2026-11-28 07:15:09', '2026-11-28 07:15:09');

-- --------------------------------------------------------

--
-- Table structure for table `core_organization_units`
--

CREATE TABLE `core_organization_units` (
  `id` bigint UNSIGNED NOT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'department',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `metadata` json DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `core_organization_units`
--

INSERT INTO `core_organization_units` (`id`, `organization_id`, `parent_id`, `code`, `name`, `unit_type`, `status`, `metadata`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, NULL, '001', 'Kepala', 'department', 'active', NULL, NULL, NULL, NULL),
(2, 1, NULL, 'HO', 'Manager', 'division', 'active', NULL, '2026-11-07 07:38:50', '2026-11-07 07:38:50', NULL),
(3, 2, NULL, 'CAB-MAJ', 'Kepala', 'branch', 'active', NULL, '2026-11-07 07:49:37', '2026-11-07 07:49:37', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `developer_recovery_audits`
--

CREATE TABLE `developer_recovery_audits` (
  `id` bigint UNSIGNED NOT NULL,
  `recovery_session_id` bigint UNSIGNED DEFAULT NULL,
  `actor_user_id` int UNSIGNED DEFAULT NULL,
  `event` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `outcome` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `user_agent_hash` char(64) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `metadata_json` text COLLATE utf8mb4_general_ci,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `developer_recovery_sessions`
--

CREATE TABLE `developer_recovery_sessions` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `status` varchar(16) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active',
  `verification_method` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `session_fingerprint` char(64) COLLATE utf8mb4_general_ci NOT NULL,
  `totp_counter` bigint UNSIGNED NOT NULL,
  `activated_at` datetime NOT NULL,
  `expires_at` datetime NOT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `developer_recovery_totp`
--

CREATE TABLE `developer_recovery_totp` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `secret_encrypted` text COLLATE utf8mb4_unicode_ci,
  `pending_secret_encrypted` text COLLATE utf8mb4_unicode_ci,
  `confirmed_at` datetime DEFAULT NULL,
  `last_counter` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` int UNSIGNED NOT NULL,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `slug` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '#',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent_id` int UNSIGNED DEFAULT '0',
  `position` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'sidebar',
  `section` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'backend',
  `sequence` int DEFAULT '0',
  `description` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_divider` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `title`, `slug`, `url`, `icon`, `parent_id`, `position`, `section`, `sequence`, `description`, `is_divider`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Dashboard', 'dashbord', 'dashboard', 'fas fa-tachometer-alt', 0, 'sidebar', 'backend', 3, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(2, 'Permissions', NULL, 'rbac/permissions', 'bi bi-shield-lock', 17, 'sidebar', 'backend', 4, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(3, 'Daftar User', NULL, 'rbac/users', 'fas fa-user-friends', 17, 'sidebar', 'backend', 1, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(4, 'Groups', NULL, 'rbac/groups', 'fas fa-shield-alt', 17, 'sidebar', 'backend', 2, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(5, 'Manajemen Sistem', NULL, '#', 'fas fa-boxes', 0, 'sidebar', 'backend', 4, NULL, 0, 1, NULL, '2026-11-18 02:12:34'),
(6, 'Pengaturan', NULL, 'backend/setting', 'fas fa-tags', 5, 'sidebar', 'backend', 2, NULL, 0, 1, NULL, '2026-11-18 02:12:52'),
(7, 'Stok Produk', NULL, 'divider', 'fas fa-warehouse', 0, 'sidebar', 'backend', 2, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(8, 'Homes2s', NULL, 'divider', 'fas fa-chart-line', 0, 'sidebar', 'backend', 1, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(9, 'Beranda Utama', NULL, 'home', 'fas fa-home', 0, 'topbar', 'backend', 1, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(10, 'Panduan Sistem', NULL, 'guide', 'fas fa-book', 9, 'topbar', 'backend', 2, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(11, 'Notifikasi', NULL, 'notifications', 'fas fa-bell', 0, 'topbar', 'backend', 2, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(12, 'Tentang Kami', NULL, 'page/about', 'fas fa-info-circle', 0, 'down', 'backend', 1, NULL, 0, 1, NULL, NULL),
(13, 'Kebijakan Privasi', NULL, 'page/privacy', 'fas fa-lock', 0, 'down', 'backend', 2, NULL, 0, 1, NULL, NULL),
(14, 'Syarat & Ketentuan', NULL, 'page/terms', 'fas fa-file-contract', 0, 'down', 'backend', 3, NULL, 0, 1, NULL, NULL),
(15, 'Hubungi Kami', NULL, 'page/contact', 'fas fa-envelope', 0, 'down', 'backend', 4, NULL, 0, 1, NULL, NULL),
(16, 'Menu', NULL, 'backend/navigation', 'bi bi-people', 5, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-10-11 23:31:47', '2026-11-18 02:12:46'),
(17, 'User Management', NULL, '#', 'bi-shield', 0, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-10-18 20:18:00', '2026-11-11 12:14:14'),
(18, 'Permission Groups', NULL, 'rbac/group-permissions', 'bi bi-grid-1x2', 17, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-10-18 20:19:53', '2026-11-11 12:14:14'),
(19, 'User Group', NULL, 'rbac/user-groups', 'bi bi-ui-checks-grid', 17, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-10-18 20:29:50', '2026-11-11 12:14:14'),
(20, 'Superadmin', NULL, 'backend/dashboard', 'bi bi-circle', 0, 'sidebar', 'backend', 6, NULL, 0, 1, '2026-10-18 20:33:47', '2026-11-11 12:14:14'),
(21, 'Route', NULL, 'route-registry', 'bi bi-circle', 20, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-10-18 20:33:47', '2026-11-11 12:14:14'),
(22, 'Email Templates', NULL, 'backend/email-templates', 'bi bi-circle', 20, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-10-22 14:08:19', '2026-11-11 12:14:14'),
(26, 'Settings', 'settings', 'backend/settings', 'fas fa-gear', 0, 'sidebar', 'backend', 9, NULL, 0, 1, '2026-10-23 05:27:40', '2026-11-11 12:14:14'),
(29, 'Backend', 'backend', 'backend', 'fas fa-link', 0, 'sidebar', 'backend', 10, NULL, 0, 1, '2026-10-23 05:39:26', '2026-11-11 12:14:14'),
(30, 'Memberships', 'organization-memberships', 'organization/master/organization-memberships', 'bi bi-circle', 20, 'sidebar', 'backend', 4, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-11 12:14:14'),
(31, 'Organization Units', 'organization-units', 'organization/master/organization-units', 'bi bi-circle', 20, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-11 12:14:14'),
(32, 'Workspace', 'organizations', 'organization/master/organizations', 'bi bi-circle', 20, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-11 12:14:14'),
(33, 'Dashboard', NULL, 'dashboard', 'ti ti-home', 9, 'topbar', 'backend', 1, NULL, 0, 1, '2026-11-02 03:54:02', '2026-11-02 04:34:03'),
(34, 'Login', NULL, 'login', 'bi bi-person', 0, 'quick_links', 'backend', 1, NULL, 0, 1, '2026-11-02 03:55:28', '2026-11-02 03:55:28'),
(35, 'Pharmacy', NULL, 'pharmacy/dashboard', 'bi bi-circle', 0, 'sidebar', 'backend', 7, NULL, 0, 1, '2026-11-06 17:17:36', '2026-11-11 12:14:14'),
(36, 'Master Data', NULL, '/pharmacy', 'ti ti-circle', 35, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-06 18:58:19', '2026-11-11 12:14:14'),
(37, 'Category', NULL, 'pharmacy/master/category', 'ti ti-circle', 36, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-06 18:59:12', '2026-11-11 12:14:14'),
(38, 'Unit', NULL, 'pharmacy/master/unit', 'ti ti-circle', 36, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-06 19:04:27', '2026-11-11 12:14:14'),
(39, 'Pengadaan', NULL, 'pharmacy/procurement-api', 'ti ti-circle', 35, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-11-06 19:05:06', '2026-11-18 02:06:22'),
(40, 'Customer', NULL, 'pharmacy/master/customer', '', 36, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-11-06 19:06:07', '2026-11-11 12:14:14'),
(41, 'Product', NULL, 'pharmacy/master/product', '', 36, 'sidebar', 'backend', 4, NULL, 0, 1, '2026-11-06 19:06:33', '2026-11-11 12:14:14'),
(42, 'Pesanan Pembelian', NULL, 'pharmacy/procurement/purchaseOrder', '', 39, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-06 19:09:07', '2026-11-11 12:14:14'),
(43, 'Penerimaan Barang', NULL, 'pharmacy/procurement/goodsReceipt', '', 39, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-06 19:41:48', '2026-11-11 12:14:14'),
(44, 'Persediaan', NULL, 'pharmacy/stock-overview', '', 35, 'sidebar', 'backend', 4, NULL, 0, 1, '2026-11-06 20:52:53', '2026-11-18 02:11:58'),
(45, 'Ringkasan Stok', NULL, 'pharmacy/inventory/stock-overview', '', 44, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-06 20:53:33', '2026-11-11 12:14:14'),
(46, 'Batch Produk', NULL, 'pharmacy/inventory/product-batch', '', 44, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-06 20:54:37', '2026-11-11 12:14:14'),
(47, 'Mutasi Stok', NULL, 'pharmacy/inventory/stock-movements', '', 44, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-11-06 20:55:04', '2026-11-11 12:14:14'),
(48, 'Stock Opname', NULL, 'pharmacy/inventory/stock-opname', '', 44, 'sidebar', 'backend', 4, NULL, 0, 1, '2026-11-06 21:49:41', '2026-11-11 12:14:14'),
(49, 'Master Data', NULL, 'pharmacy/master/master', 'ti ti-home', 35, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-06 22:11:40', '2026-11-14 21:53:21'),
(50, 'Supplier', NULL, 'pharmacy/supplier', '', 36, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-11-06 23:33:30', '2026-11-11 12:14:14'),
(51, 'Distribusi', NULL, 'pharmacy/distribution/distribution-order', '', 35, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-11-06 23:36:08', '2026-11-18 02:11:23'),
(52, 'Dokumen Pengiriman', NULL, 'pharmacy/distribution/delivery', '', 51, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-06 23:36:53', '2026-11-11 12:14:14'),
(53, 'Pesanan Distribusi', NULL, 'pharmacy/distribution/distribution-order', '', 51, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-06 23:37:44', '2026-11-11 12:14:14'),
(54, 'Keuangan', NULL, '#', 'ti ti-home', 35, 'sidebar', 'backend', 6, NULL, 0, 1, '2026-11-07 01:36:21', '2026-11-11 12:14:14'),
(55, 'Supplier Payment', NULL, 'pharmacy/finance/supplier-payment', '', 54, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-07 02:32:04', '2026-11-11 12:14:14'),
(56, 'Pelanggan', NULL, 'pharmacy/finance/customer-payment', '', 54, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-11-07 02:32:53', '2026-11-11 12:14:14'),
(57, 'Pengeluaran', NULL, 'pharmacy/finance/expense', '', 54, 'sidebar', 'backend', 4, NULL, 0, 1, '2026-11-07 02:35:54', '2026-11-11 12:14:14'),
(58, 'Transaksi Cash', NULL, 'pharmacy/finance/cash-transaction', '', 54, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-11-07 02:36:53', '2026-11-11 12:14:14'),
(59, 'Dashboard', NULL, 'pharmacy/finance/finance-dashboard', '', 54, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-07 02:39:45', '2026-11-11 12:14:14'),
(60, 'Laporan Stok', NULL, 'pharmacy/report/stock-summary', 'ti ti-circle', 61, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-07 02:58:33', '2026-11-11 12:14:14'),
(61, 'Laporan', NULL, '#', 'ti ti-home', 35, 'sidebar', 'backend', 7, NULL, 0, 1, '2026-11-07 02:58:58', '2026-11-11 12:14:14'),
(62, 'Kartu Stok', NULL, 'pharmacy/report/stock-card', '', 61, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-07 03:59:10', '2026-11-11 12:14:14'),
(63, 'Sales', NULL, '#', 'ti ti-home', 0, 'sidebar', 'backend', 8, NULL, 0, 1, '2026-11-08 19:03:13', '2026-11-11 12:14:14'),
(64, 'Cashier', NULL, 'sales/pos', '', 63, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-08 19:03:55', '2026-11-11 12:14:14'),
(65, 'POS Kasir', NULL, '/pharmacy/pos', 'ShoppingCart', 0, 'apps', 'backend', 1, 'Transaksi penjualan cepat', 0, 1, '2026-11-18 02:21:17', '2026-11-18 02:26:50'),
(66, 'Produk & Stok', NULL, '/master/products', 'Package', 0, 'apps', 'backend', 2, 'Master barang & batch\'', 0, 1, '2026-11-18 02:27:43', '2026-11-18 02:27:43'),
(67, 'Pelanggan & Mitra', NULL, '/master/customers', 'Users', 0, 'apps', 'backend', 3, 'Data member & supplier', 0, 1, '2026-11-18 02:31:45', '2026-11-18 02:31:45'),
(90, 'Dashboard', 'dashbord', 'dashboard', 'LayoutDashboard', 0, 'sidebar', 'frontend', 2, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(92, 'Permissions', NULL, 'rbac/permissions', 'ShieldCheck', 116, 'sidebar', 'frontend', 4, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(93, 'Daftar User', NULL, 'rbac/users', 'UsersRound', 116, 'sidebar', 'frontend', 1, '', 0, 1, NULL, '2026-11-18 03:52:44'),
(94, 'Groups', NULL, 'rbac/groups', 'Shield', 116, 'sidebar', 'frontend', 2, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(95, 'Manajemen Sistem', NULL, '#', 'Boxes', 0, 'sidebar', 'frontend', 4, NULL, 0, 1, NULL, '2026-11-18 02:12:34'),
(96, 'Pengaturan', NULL, 'backend/setting', 'Tags', 95, 'sidebar', 'frontend', 2, NULL, 0, 1, NULL, '2026-11-18 02:12:52'),
(97, 'Stok Produk', NULL, 'divider', 'Warehouse', 0, 'sidebar', 'frontend', 3, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(98, 'Homes2s', NULL, 'divider', 'LineChart', 0, 'sidebar', 'frontend', 1, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(99, 'Beranda Utama', NULL, 'home', 'Home', 0, 'topbar', 'frontend', 1, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(100, 'Panduan Sistem', NULL, 'guide', 'BookOpen', 0, 'topbar', 'frontend', 2, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(110, 'Notifikasi', NULL, 'notifications', 'Bell', 0, 'topbar', 'frontend', 2, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(111, 'Tentang Kami', NULL, 'page/about', 'Info', 0, 'down', 'frontend', 1, NULL, 0, 1, NULL, NULL),
(112, 'Kebijakan Privasi', NULL, 'page/privacy', 'Lock', 0, 'down', 'frontend', 2, NULL, 0, 1, NULL, NULL),
(113, 'Syarat & Ketentuan', NULL, 'page/terms', 'FileText', 0, 'down', 'frontend', 3, NULL, 0, 1, NULL, NULL),
(114, 'Hubungi Kami', NULL, 'page/contact', 'Mail', 0, 'down', 'frontend', 4, NULL, 0, 1, NULL, NULL),
(115, 'Menu', NULL, 'backend/navigation', 'UsersRound', 95, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-10-11 23:31:47', '2026-11-18 02:12:46'),
(116, 'User Management', NULL, '#', 'Shield', 0, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-10-18 20:18:00', '2026-11-11 12:14:14'),
(117, 'Permission Groups', NULL, 'rbac/group-permissions', 'LayoutGrid', 116, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-10-18 20:19:53', '2026-11-11 12:14:14'),
(118, 'User Group', NULL, 'rbac/user-groups', 'ListChecks', 116, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-10-18 20:29:50', '2026-11-11 12:14:14'),
(119, 'Superadmin', NULL, 'backend/dashboard', 'Crown', 0, 'sidebar', 'frontend', 6, NULL, 0, 1, '2026-10-18 20:33:47', '2026-11-11 12:14:14'),
(200, 'Route', NULL, 'route-registry', 'Route', 119, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-10-18 20:33:47', '2026-11-11 12:14:14'),
(201, 'Email Templates', NULL, 'backend/email-templates', 'Mail', 119, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-10-22 14:08:19', '2026-11-11 12:14:14'),
(202, 'Label', 'settings', 'templates/label-designer', 'Settings', 0, 'sidebar', 'frontend', 10, NULL, 0, 1, '2026-10-23 05:27:40', '2026-11-19 04:07:21'),
(203, 'Templates', 'backend', 'templates', 'Link', 0, 'sidebar', 'frontend', 11, NULL, 0, 1, '2026-10-23 05:39:26', '2026-11-19 03:58:30'),
(204, 'Memberships', 'organization-memberships', 'core/organization/organization-membership', 'UserPlus', 119, 'sidebar', 'frontend', 4, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-28 06:32:17'),
(205, 'Organization Units', 'organization-units', 'core/organization/organization-unit', 'Building2', 119, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-28 06:31:26'),
(206, 'Workspace', 'organizations', 'core/organization/organization-list', 'Briefcase', 119, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-28 06:27:36'),
(207, 'Dashboard', NULL, 'dashboard', 'LayoutDashboard', 0, 'topbar', 'frontend', 1, NULL, 0, 1, '2026-11-02 03:54:02', '2026-11-02 04:34:03'),
(208, 'Login', NULL, 'login', 'LogIn', 0, 'quick_links', 'frontend', 1, NULL, 0, 1, '2026-11-02 03:55:28', '2026-11-02 03:55:28'),
(209, 'Pharmacy', NULL, 'pharmacy/dashboard', 'Pill', 0, 'sidebar', 'frontend', 8, NULL, 0, 1, '2026-11-06 17:17:36', '2026-11-11 12:14:14'),
(210, 'Master Data', NULL, '/pharmacy', 'Database', 209, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-06 18:58:19', '2026-11-11 12:14:14'),
(211, 'Category', NULL, 'master/category', 'Tags', 223, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-06 18:59:12', '2026-11-23 04:37:01'),
(212, 'Unit', NULL, 'master/unit', 'Ruler', 223, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-06 19:04:27', '2026-11-23 04:37:10'),
(213, 'Pengadaan', NULL, 'pharmacy/procurement-api', 'ShoppingCart', 209, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-06 19:05:06', '2026-11-18 02:06:22'),
(214, 'Customer', NULL, 'master/customer', 'UserRound', 223, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-11-06 19:06:07', '2026-11-23 04:37:19'),
(215, 'Product', NULL, 'master/product', 'Package', 223, 'sidebar', 'frontend', 4, NULL, 0, 1, '2026-11-06 19:06:33', '2026-11-23 04:37:29'),
(216, 'Pesanan Pembelian', NULL, 'pharmacy/procurement/purchaseOrder', 'ClipboardList', 213, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-06 19:09:07', '2026-11-11 12:14:14'),
(217, 'Penerimaan Barang', NULL, 'pharmacy/procurement/goodsReceipt', 'PackageCheck', 213, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-06 19:41:48', '2026-11-11 12:14:14'),
(218, 'Persediaan', NULL, 'pharmacy/stock-overview', 'Warehouse', 209, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-11-06 20:52:53', '2026-11-18 02:11:58'),
(219, 'Ringkasan Stok', NULL, 'pharmacy/inventory/stock-overview', 'BarChart3', 218, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-06 20:53:33', '2026-11-11 12:14:14'),
(220, 'Batch Produk', NULL, 'pharmacy/inventory/product-batch', 'Layers', 218, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-06 20:54:37', '2026-11-11 12:14:14'),
(221, 'Mutasi Stok', NULL, 'pharmacy/inventory/stock-movements', 'ArrowLeftRight', 218, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-11-06 20:55:04', '2026-11-11 12:14:14'),
(222, 'Stock Opname', NULL, 'pharmacy/inventory/stock-opname', 'ClipboardCheck', 218, 'sidebar', 'frontend', 4, NULL, 0, 1, '2026-11-06 21:49:41', '2026-11-11 12:14:14'),
(223, 'Master Data', NULL, 'pharmacy/master/master', 'Database', 0, 'sidebar', 'frontend', 7, NULL, 0, 1, '2026-11-06 22:11:40', '2026-11-14 21:53:21'),
(224, 'Supplier', NULL, 'master/supplier', 'Truck', 223, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-11-06 23:33:30', '2026-11-23 04:37:50'),
(225, 'Distribusi', NULL, 'pharmacy/distribution/distribution-order', 'Truck', 209, 'sidebar', 'frontend', 4, NULL, 0, 1, '2026-11-06 23:36:08', '2026-11-18 02:11:23'),
(226, 'Dokumen Pengiriman', NULL, 'pharmacy/distribution/delivery', 'FileText', 225, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-06 23:36:53', '2026-11-11 12:14:14'),
(227, 'Pesanan Distribusi', NULL, 'pharmacy/distribution/distribution-order', 'ClipboardList', 225, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-06 23:37:44', '2026-11-11 12:14:14'),
(228, 'Keuangan', NULL, '#', 'Wallet', 209, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-11-07 01:36:21', '2026-11-11 12:14:14'),
(229, 'Supplier Payment', NULL, 'pharmacy/finance/supplier-payment', 'CreditCard', 228, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-07 02:32:04', '2026-11-11 12:14:14'),
(300, 'Pelanggan', NULL, 'pharmacy/finance/customer-payment', 'UserRound', 228, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-11-07 02:32:53', '2026-11-11 12:14:14'),
(301, 'Pengeluaran', NULL, 'pharmacy/finance/expense', 'Receipt', 228, 'sidebar', 'frontend', 4, NULL, 0, 1, '2026-11-07 02:35:54', '2026-11-11 12:14:14'),
(302, 'Transaksi Cash', NULL, 'pharmacy/finance/cash-transaction', 'Banknote', 228, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-11-07 02:36:53', '2026-11-11 12:14:14'),
(303, 'Dashboard', NULL, 'pharmacy/finance/finance-dashboard', 'PieChart', 228, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-07 02:39:45', '2026-11-11 12:14:14'),
(304, 'Laporan Stok', NULL, 'pharmacy/report/stock-summary', 'FileBarChart', 305, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-07 02:58:33', '2026-11-11 12:14:14'),
(305, 'Laporan', NULL, '#', 'FileText', 209, 'sidebar', 'frontend', 6, NULL, 0, 1, '2026-11-07 02:58:58', '2026-11-11 12:14:14'),
(306, 'Kartu Stok', NULL, 'pharmacy/report/stock-card', 'CreditCard', 305, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-07 03:59:10', '2026-11-11 12:14:14'),
(307, 'Sales', NULL, '#', 'ShoppingBag', 0, 'sidebar', 'frontend', 9, NULL, 0, 1, '2026-11-08 19:03:13', '2026-11-11 12:14:14'),
(308, 'Cashier', NULL, 'sales/pos', 'Calculator', 307, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-08 19:03:55', '2026-11-11 12:14:14'),
(309, 'POS Kasir', NULL, '/pharmacy/pos', 'ShoppingCart', 0, 'apps', 'frontend', 1, 'Transaksi penjualan cepat', 0, 1, '2026-11-18 02:21:17', '2026-11-18 02:26:50'),
(310, 'Produk & Stoks', NULL, '/master/products', 'Package', 0, 'apps', 'frontend', 2, 'Master barang & batch', 0, 1, '2026-11-18 02:27:43', '2026-11-18 02:27:43'),
(311, 'Pelanggan & Mitra', NULL, '/master/customers', 'Users', 0, 'apps', 'frontend', 3, 'Data member & supplier', 0, 1, '2026-11-18 02:31:45', '2026-11-18 02:31:45'),
(312, 'Laporan Keuangan', NULL, '/reports/sales', 'BarChart3', 0, 'apps', 'frontend', 4, 'Omzet, laba & arus kas', 0, 1, '2026-11-18 03:01:17', '2026-11-18 03:16:13'),
(313, 'Hak Akses & Role', NULL, '/system/roles', 'ShieldCheck', 0, 'apps', 'frontend', 5, 'Atur grup & izin menu', 0, 1, '2026-11-18 03:17:05', '2026-11-18 03:17:55'),
(314, 'Pengaturan Sistem', NULL, '/system/settings', 'Settings', 0, 'apps', 'frontend', 6, 'Profil toko & pajak', 0, 1, '2026-11-18 03:21:28', '2026-11-18 03:21:28'),
(315, 'Bentuk Sediaan', NULL, 'pharmacy/master/dosage-form', 'ti ti-circle', 36, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-06 18:59:12', '2026-11-11 12:14:14'),
(316, 'Bentuk Sediaan', NULL, 'master/dosage-form', 'House', 223, 'sidebar', 'frontend', 6, NULL, 0, 1, '2026-11-22 21:26:15', '2026-11-23 04:38:02'),
(317, 'Dokter', NULL, 'master/doctor', 'Doctor', 223, 'sidebar', 'frontend', 12, NULL, 0, 1, '2026-11-23 05:09:08', '2026-11-23 05:09:08');

-- --------------------------------------------------------

--
-- Table structure for table `menus_backup_20261118`
--

CREATE TABLE `menus_backup_20261118` (
  `id` int UNSIGNED NOT NULL DEFAULT '0',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `slug` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '#',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent_id` int UNSIGNED DEFAULT '0',
  `position` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'sidebar',
  `section` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'backend',
  `sequence` int DEFAULT '0',
  `description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_divider` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `menus_backup_20261118`
--

INSERT INTO `menus_backup_20261118` (`id`, `title`, `slug`, `url`, `icon`, `parent_id`, `position`, `section`, `sequence`, `description`, `is_divider`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Dashboard', 'dashbord', 'dashboard', 'fas fa-tachometer-alt', 0, 'sidebar', 'backend', 3, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(2, 'Permissions', NULL, 'rbac/permissions', 'bi bi-shield-lock', 17, 'sidebar', 'backend', 4, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(3, 'Daftar User', NULL, 'rbac/users', 'fas fa-user-friends', 17, 'sidebar', 'backend', 1, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(4, 'Groups', NULL, 'rbac/groups', 'fas fa-shield-alt', 17, 'sidebar', 'backend', 2, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(5, 'Manajemen Sistem', NULL, '#', 'fas fa-boxes', 0, 'sidebar', 'backend', 4, NULL, 0, 1, NULL, '2026-11-18 02:12:34'),
(6, 'Pengaturan', NULL, 'backend/setting', 'fas fa-tags', 5, 'sidebar', 'backend', 2, NULL, 0, 1, NULL, '2026-11-18 02:12:52'),
(7, 'Stok Produk', NULL, 'divider', 'fas fa-warehouse', 0, 'sidebar', 'backend', 2, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(8, 'Homes2s', NULL, 'divider', 'fas fa-chart-line', 0, 'sidebar', 'backend', 1, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(9, 'Beranda Utama', NULL, 'home', 'fas fa-home', 0, 'topbar', 'backend', 1, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(10, 'Panduan Sistem', NULL, 'guide', 'fas fa-book', 9, 'topbar', 'backend', 2, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(11, 'Notifikasi', NULL, 'notifications', 'fas fa-bell', 0, 'topbar', 'backend', 2, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(12, 'Tentang Kami', NULL, 'page/about', 'fas fa-info-circle', 0, 'down', 'backend', 1, NULL, 0, 1, NULL, NULL),
(13, 'Kebijakan Privasi', NULL, 'page/privacy', 'fas fa-lock', 0, 'down', 'backend', 2, NULL, 0, 1, NULL, NULL),
(14, 'Syarat & Ketentuan', NULL, 'page/terms', 'fas fa-file-contract', 0, 'down', 'backend', 3, NULL, 0, 1, NULL, NULL),
(15, 'Hubungi Kami', NULL, 'page/contact', 'fas fa-envelope', 0, 'down', 'backend', 4, NULL, 0, 1, NULL, NULL),
(16, 'Menu', NULL, 'backend/navigation', 'bi bi-people', 5, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-10-11 23:31:47', '2026-11-18 02:12:46'),
(17, 'User Management', NULL, '#', 'bi-shield', 0, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-10-18 20:18:00', '2026-11-11 12:14:14'),
(18, 'Permission Groups', NULL, 'rbac/group-permissions', 'bi bi-grid-1x2', 17, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-10-18 20:19:53', '2026-11-11 12:14:14'),
(19, 'User Group', NULL, 'rbac/user-groups', 'bi bi-ui-checks-grid', 17, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-10-18 20:29:50', '2026-11-11 12:14:14'),
(20, 'Superadmin', NULL, 'backend/dashboard', 'bi bi-circle', 0, 'sidebar', 'backend', 6, NULL, 0, 1, '2026-10-18 20:33:47', '2026-11-11 12:14:14'),
(21, 'Route', NULL, 'route-registry', 'bi bi-circle', 20, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-10-18 20:33:47', '2026-11-11 12:14:14'),
(22, 'Email Templates', NULL, 'backend/email-templates', 'bi bi-circle', 20, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-10-22 14:08:19', '2026-11-11 12:14:14'),
(26, 'Settings', 'settings', 'backend/settings', 'fas fa-gear', 0, 'sidebar', 'backend', 9, NULL, 0, 1, '2026-10-23 05:27:40', '2026-11-11 12:14:14'),
(29, 'Backend', 'backend', 'backend', 'fas fa-link', 0, 'sidebar', 'backend', 10, NULL, 0, 1, '2026-10-23 05:39:26', '2026-11-11 12:14:14'),
(30, 'Memberships', 'organization-memberships', 'organization/master/organization-memberships', 'bi bi-circle', 20, 'sidebar', 'backend', 4, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-11 12:14:14'),
(31, 'Organization Units', 'organization-units', 'organization/master/organization-units', 'bi bi-circle', 20, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-11 12:14:14'),
(32, 'Workspace', 'organizations', 'organization/master/organizations', 'bi bi-circle', 20, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-11 12:14:14'),
(33, 'Dashboard', NULL, 'dashboard', 'ti ti-home', 9, 'topbar', 'backend', 1, NULL, 0, 1, '2026-11-02 03:54:02', '2026-11-02 04:34:03'),
(34, 'Login', NULL, 'login', 'bi bi-person', 0, 'quick_links', 'backend', 1, NULL, 0, 1, '2026-11-02 03:55:28', '2026-11-02 03:55:28'),
(35, 'Pharmacy', NULL, 'pharmacy/dashboard', 'bi bi-circle', 0, 'sidebar', 'backend', 7, NULL, 0, 1, '2026-11-06 17:17:36', '2026-11-11 12:14:14'),
(36, 'Master Data', NULL, '/pharmacy', 'ti ti-circle', 35, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-06 18:58:19', '2026-11-11 12:14:14'),
(37, 'Category', NULL, 'pharmacy/master/category', 'ti ti-circle', 36, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-06 18:59:12', '2026-11-11 12:14:14'),
(38, 'Unit', NULL, 'pharmacy/master/unit', 'ti ti-circle', 36, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-06 19:04:27', '2026-11-11 12:14:14'),
(39, 'Pengadaan', NULL, 'pharmacy/procurement-api', 'ti ti-circle', 35, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-11-06 19:05:06', '2026-11-18 02:06:22'),
(40, 'Customer', NULL, 'pharmacy/master/customer', '', 36, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-11-06 19:06:07', '2026-11-11 12:14:14'),
(41, 'Product', NULL, 'pharmacy/master/product', '', 36, 'sidebar', 'backend', 4, NULL, 0, 1, '2026-11-06 19:06:33', '2026-11-11 12:14:14'),
(42, 'Pesanan Pembelian', NULL, 'pharmacy/procurement/purchaseOrder', '', 39, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-06 19:09:07', '2026-11-11 12:14:14'),
(43, 'Penerimaan Barang', NULL, 'pharmacy/procurement/goodsReceipt', '', 39, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-06 19:41:48', '2026-11-11 12:14:14'),
(44, 'Persediaan', NULL, 'pharmacy/stock-overview', '', 35, 'sidebar', 'backend', 4, NULL, 0, 1, '2026-11-06 20:52:53', '2026-11-18 02:11:58'),
(45, 'Ringkasan Stok', NULL, 'pharmacy/inventory/stock-overview', '', 44, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-06 20:53:33', '2026-11-11 12:14:14'),
(46, 'Batch Produk', NULL, 'pharmacy/inventory/product-batch', '', 44, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-06 20:54:37', '2026-11-11 12:14:14'),
(47, 'Mutasi Stok', NULL, 'pharmacy/inventory/stock-movements', '', 44, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-11-06 20:55:04', '2026-11-11 12:14:14'),
(48, 'Stock Opname', NULL, 'pharmacy/inventory/stock-opname', '', 44, 'sidebar', 'backend', 4, NULL, 0, 1, '2026-11-06 21:49:41', '2026-11-11 12:14:14'),
(49, 'Master Data', NULL, 'pharmacy/master/master', 'ti ti-home', 35, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-06 22:11:40', '2026-11-14 21:53:21'),
(50, 'Supplier', NULL, 'pharmacy/supplier', '', 36, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-11-06 23:33:30', '2026-11-11 12:14:14'),
(51, 'Distribusi', NULL, 'pharmacy/distribution/distribution-order', '', 35, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-11-06 23:36:08', '2026-11-18 02:11:23'),
(52, 'Dokumen Pengiriman', NULL, 'pharmacy/distribution/delivery', '', 51, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-06 23:36:53', '2026-11-11 12:14:14'),
(53, 'Pesanan Distribusi', NULL, 'pharmacy/distribution/distribution-order', '', 51, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-06 23:37:44', '2026-11-11 12:14:14'),
(54, 'Keuangan', NULL, '#', 'ti ti-home', 35, 'sidebar', 'backend', 6, NULL, 0, 1, '2026-11-07 01:36:21', '2026-11-11 12:14:14'),
(55, 'Supplier Payment', NULL, 'pharmacy/finance/supplier-payment', '', 54, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-07 02:32:04', '2026-11-11 12:14:14'),
(56, 'Pelanggan', NULL, 'pharmacy/finance/customer-payment', '', 54, 'sidebar', 'backend', 3, NULL, 0, 1, '2026-11-07 02:32:53', '2026-11-11 12:14:14'),
(57, 'Pengeluaran', NULL, 'pharmacy/finance/expense', '', 54, 'sidebar', 'backend', 4, NULL, 0, 1, '2026-11-07 02:35:54', '2026-11-11 12:14:14'),
(58, 'Transaksi Cash', NULL, 'pharmacy/finance/cash-transaction', '', 54, 'sidebar', 'backend', 5, NULL, 0, 1, '2026-11-07 02:36:53', '2026-11-11 12:14:14'),
(59, 'Dashboard', NULL, 'pharmacy/finance/finance-dashboard', '', 54, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-07 02:39:45', '2026-11-11 12:14:14'),
(60, 'Laporan Stok', NULL, 'pharmacy/report/stock-summary', 'ti ti-circle', 61, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-07 02:58:33', '2026-11-11 12:14:14'),
(61, 'Laporan', NULL, '#', 'ti ti-home', 35, 'sidebar', 'backend', 7, NULL, 0, 1, '2026-11-07 02:58:58', '2026-11-11 12:14:14'),
(62, 'Kartu Stok', NULL, 'pharmacy/report/stock-card', '', 61, 'sidebar', 'backend', 2, NULL, 0, 1, '2026-11-07 03:59:10', '2026-11-11 12:14:14'),
(63, 'Sales', NULL, '#', 'ti ti-home', 0, 'sidebar', 'backend', 8, NULL, 0, 1, '2026-11-08 19:03:13', '2026-11-11 12:14:14'),
(64, 'Cashier', NULL, 'sales/pos', '', 63, 'sidebar', 'backend', 1, NULL, 0, 1, '2026-11-08 19:03:55', '2026-11-11 12:14:14'),
(65, 'POS Kasir', NULL, '/pharmacy/pos', 'ShoppingCart', 0, 'apps', 'backend', 1, 'Transaksi penjualan cepat', 0, 1, '2026-11-18 02:21:17', '2026-11-18 02:26:50'),
(66, 'Produk & Stok', NULL, '/master/products', 'Package', 0, 'apps', 'backend', 2, 'Master barang & batch\'', 0, 1, '2026-11-18 02:27:43', '2026-11-18 02:27:43'),
(67, 'Pelanggan & Mitra', NULL, '/master/customers', 'Users', 0, 'apps', 'backend', 3, 'Data member & supplier', 0, 1, '2026-11-18 02:31:45', '2026-11-18 02:31:45'),
(90, 'Dashboard', 'dashbord', 'dashboard', 'fas fa-tachometer-alt', 0, 'sidebar', 'frontend', 3, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(92, 'Permissions', NULL, 'rbac/permissions', 'bi bi-shield-lock', 17, 'sidebar', 'frontend', 4, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(93, 'Daftar User', NULL, 'rbac/users', 'fas fa-user-friends', 17, 'sidebar', 'frontend', 1, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(94, 'Groups', NULL, 'rbac/groups', 'fas fa-shield-alt', 17, 'sidebar', 'frontend', 2, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(95, 'Manajemen Sistem', NULL, '#', 'fas fa-boxes', 0, 'sidebar', 'frontend', 4, NULL, 0, 1, NULL, '2026-11-18 02:12:34'),
(96, 'Pengaturan', NULL, 'backend/setting', 'fas fa-tags', 5, 'sidebar', 'frontend', 2, NULL, 0, 1, NULL, '2026-11-18 02:12:52'),
(97, 'Stok Produk', NULL, 'divider', 'fas fa-warehouse', 0, 'sidebar', 'frontend', 2, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(98, 'Homes2s', NULL, 'divider', 'fas fa-chart-line', 0, 'sidebar', 'frontend', 1, NULL, 0, 1, NULL, '2026-11-11 12:14:14'),
(99, 'Beranda Utama', NULL, 'home', 'fas fa-home', 0, 'topbar', 'frontend', 1, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(100, 'Panduan Sistem', NULL, 'guide', 'fas fa-book', 9, 'topbar', 'frontend', 2, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(110, 'Notifikasi', NULL, 'notifications', 'fas fa-bell', 0, 'topbar', 'frontend', 2, NULL, 0, 1, NULL, '2026-11-02 04:34:03'),
(111, 'Tentang Kami', NULL, 'page/about', 'fas fa-info-circle', 0, 'down', 'frontend', 1, NULL, 0, 1, NULL, NULL),
(112, 'Kebijakan Privasi', NULL, 'page/privacy', 'fas fa-lock', 0, 'down', 'frontend', 2, NULL, 0, 1, NULL, NULL),
(113, 'Syarat & Ketentuan', NULL, 'page/terms', 'fas fa-file-contract', 0, 'down', 'frontend', 3, NULL, 0, 1, NULL, NULL),
(114, 'Hubungi Kami', NULL, 'page/contact', 'fas fa-envelope', 0, 'down', 'frontend', 4, NULL, 0, 1, NULL, NULL),
(115, 'Menu', NULL, 'backend/navigation', 'bi bi-people', 5, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-10-11 23:31:47', '2026-11-18 02:12:46'),
(116, 'User Management', NULL, '#', 'bi-shield', 0, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-10-18 20:18:00', '2026-11-11 12:14:14'),
(117, 'Permission Groups', NULL, 'rbac/group-permissions', 'bi bi-grid-1x2', 17, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-10-18 20:19:53', '2026-11-11 12:14:14'),
(118, 'User Group', NULL, 'rbac/user-groups', 'bi bi-ui-checks-grid', 17, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-10-18 20:29:50', '2026-11-11 12:14:14'),
(119, 'Superadmin', NULL, 'backend/dashboard', 'bi bi-circle', 0, 'sidebar', 'frontend', 6, NULL, 0, 1, '2026-10-18 20:33:47', '2026-11-11 12:14:14'),
(200, 'Route', NULL, 'route-registry', 'bi bi-circle', 20, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-10-18 20:33:47', '2026-11-11 12:14:14'),
(201, 'Email Templates', NULL, 'backend/email-templates', 'bi bi-circle', 20, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-10-22 14:08:19', '2026-11-11 12:14:14'),
(202, 'Settings', 'settings', 'backend/settings', 'fas fa-gear', 0, 'sidebar', 'frontend', 9, NULL, 0, 1, '2026-10-23 05:27:40', '2026-11-11 12:14:14'),
(203, 'backend', 'backend', 'backend', 'fas fa-link', 0, 'sidebar', 'frontend', 10, NULL, 0, 1, '2026-10-23 05:39:26', '2026-11-11 12:14:14'),
(204, 'Memberships', 'organization-memberships', 'organization/master/organization-memberships', 'bi bi-circle', 20, 'sidebar', 'frontend', 4, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-11 12:14:14'),
(205, 'Organization Units', 'organization-units', 'organization/master/organization-units', 'bi bi-circle', 20, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-11 12:14:14'),
(206, 'Workspace', 'organizations', 'organization/master/organizations', 'bi bi-circle', 20, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-10-27 01:12:43', '2026-11-11 12:14:14'),
(207, 'Dashboard', NULL, 'dashboard', 'ti ti-home', 9, 'topbar', 'frontend', 1, NULL, 0, 1, '2026-11-02 03:54:02', '2026-11-02 04:34:03'),
(208, 'Login', NULL, 'login', 'bi bi-person', 0, 'quick_links', 'frontend', 1, NULL, 0, 1, '2026-11-02 03:55:28', '2026-11-02 03:55:28'),
(209, 'Pharmacy', NULL, 'pharmacy/dashboard', 'bi bi-circle', 0, 'sidebar', 'frontend', 7, NULL, 0, 1, '2026-11-06 17:17:36', '2026-11-11 12:14:14'),
(210, 'Master Data', NULL, '/pharmacy', 'ti ti-circle', 35, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-06 18:58:19', '2026-11-11 12:14:14'),
(211, 'Category', NULL, 'pharmacy/master/category', 'ti ti-circle', 36, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-06 18:59:12', '2026-11-11 12:14:14'),
(212, 'Unit', NULL, 'pharmacy/master/unit', 'ti ti-circle', 36, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-06 19:04:27', '2026-11-11 12:14:14'),
(213, 'Pengadaan', NULL, 'pharmacy/procurement-api', 'ti ti-circle', 35, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-11-06 19:05:06', '2026-11-18 02:06:22'),
(214, 'Customer', NULL, 'pharmacy/master/customer', '', 36, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-11-06 19:06:07', '2026-11-11 12:14:14'),
(215, 'Product', NULL, 'pharmacy/master/product', '', 36, 'sidebar', 'frontend', 4, NULL, 0, 1, '2026-11-06 19:06:33', '2026-11-11 12:14:14'),
(216, 'Pesanan Pembelian', NULL, 'pharmacy/procurement/purchaseOrder', '', 39, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-06 19:09:07', '2026-11-11 12:14:14'),
(217, 'Penerimaan Barang', NULL, 'pharmacy/procurement/goodsReceipt', '', 39, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-06 19:41:48', '2026-11-11 12:14:14'),
(218, 'Persediaan', NULL, 'pharmacy/stock-overview', '', 35, 'sidebar', 'frontend', 4, NULL, 0, 1, '2026-11-06 20:52:53', '2026-11-18 02:11:58'),
(219, 'Ringkasan Stok', NULL, 'pharmacy/inventory/stock-overview', '', 44, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-06 20:53:33', '2026-11-11 12:14:14'),
(220, 'Batch Produk', NULL, 'pharmacy/inventory/product-batch', '', 44, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-06 20:54:37', '2026-11-11 12:14:14'),
(221, 'Mutasi Stok', NULL, 'pharmacy/inventory/stock-movements', '', 44, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-11-06 20:55:04', '2026-11-11 12:14:14'),
(222, 'Stock Opname', NULL, 'pharmacy/inventory/stock-opname', '', 44, 'sidebar', 'frontend', 4, NULL, 0, 1, '2026-11-06 21:49:41', '2026-11-11 12:14:14'),
(223, 'Master Data', NULL, 'pharmacy/master/master', 'ti ti-home', 35, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-06 22:11:40', '2026-11-14 21:53:21'),
(224, 'Supplier', NULL, 'pharmacy/supplier', '', 36, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-11-06 23:33:30', '2026-11-11 12:14:14'),
(225, 'Distribusi', NULL, 'pharmacy/distribution/distribution-order', '', 35, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-11-06 23:36:08', '2026-11-18 02:11:23'),
(226, 'Dokumen Pengiriman', NULL, 'pharmacy/distribution/delivery', '', 51, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-06 23:36:53', '2026-11-11 12:14:14'),
(227, 'Pesanan Distribusi', NULL, 'pharmacy/distribution/distribution-order', '', 51, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-06 23:37:44', '2026-11-11 12:14:14'),
(228, 'Keuangan', NULL, '#', 'ti ti-home', 35, 'sidebar', 'frontend', 6, NULL, 0, 1, '2026-11-07 01:36:21', '2026-11-11 12:14:14'),
(229, 'Supplier Payment', NULL, 'pharmacy/finance/supplier-payment', '', 54, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-07 02:32:04', '2026-11-11 12:14:14'),
(300, 'Pelanggan', NULL, 'pharmacy/finance/customer-payment', '', 54, 'sidebar', 'frontend', 3, NULL, 0, 1, '2026-11-07 02:32:53', '2026-11-11 12:14:14'),
(301, 'Pengeluaran', NULL, 'pharmacy/finance/expense', '', 54, 'sidebar', 'frontend', 4, NULL, 0, 1, '2026-11-07 02:35:54', '2026-11-11 12:14:14'),
(302, 'Transaksi Cash', NULL, 'pharmacy/finance/cash-transaction', '', 54, 'sidebar', 'frontend', 5, NULL, 0, 1, '2026-11-07 02:36:53', '2026-11-11 12:14:14'),
(303, 'Dashboard', NULL, 'pharmacy/finance/finance-dashboard', '', 54, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-07 02:39:45', '2026-11-11 12:14:14'),
(304, 'Laporan Stok', NULL, 'pharmacy/report/stock-summary', 'ti ti-circle', 61, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-07 02:58:33', '2026-11-11 12:14:14'),
(305, 'Laporan', NULL, '#', 'ti ti-home', 35, 'sidebar', 'frontend', 7, NULL, 0, 1, '2026-11-07 02:58:58', '2026-11-11 12:14:14'),
(306, 'Kartu Stok', NULL, 'pharmacy/report/stock-card', '', 61, 'sidebar', 'frontend', 2, NULL, 0, 1, '2026-11-07 03:59:10', '2026-11-11 12:14:14'),
(307, 'Sales', NULL, '#', 'ti ti-home', 0, 'sidebar', 'frontend', 8, NULL, 0, 1, '2026-11-08 19:03:13', '2026-11-11 12:14:14'),
(308, 'Cashier', NULL, 'sales/pos', '', 63, 'sidebar', 'frontend', 1, NULL, 0, 1, '2026-11-08 19:03:55', '2026-11-11 12:14:14'),
(309, 'POS Kasir', NULL, '/pharmacy/pos', 'ShoppingCart', 0, 'apps', 'frontend', 1, 'Transaksi penjualan cepat', 0, 1, '2026-11-18 02:21:17', '2026-11-18 02:26:50'),
(310, 'Produk & Stoks', NULL, '/master/products', 'Package', 0, 'apps', 'frontend', 2, 'Master barang & batch', 0, 1, '2026-11-18 02:27:43', '2026-11-18 02:27:43'),
(311, 'Pelanggan & Mitra', NULL, '/master/customers', 'Users', 0, 'apps', 'frontend', 3, 'Data member & supplier', 0, 1, '2026-11-18 02:31:45', '2026-11-18 02:31:45'),
(312, 'Laporan Keuangan', NULL, '/reports/sales', 'BarChart3', 0, 'apps', 'frontend', 4, 'Omzet, laba & arus kas', 0, 1, '2026-11-18 03:01:17', '2026-11-18 03:16:13'),
(313, 'Hak Akses & Role', NULL, '/system/roles', 'ShieldCheck', 0, 'apps', 'frontend', 5, 'Atur grup & izin menu', 0, 1, '2026-11-18 03:17:05', '2026-11-18 03:17:55'),
(314, 'Pengaturan Sistem', NULL, '/system/settings', 'Settings', 0, 'apps', 'frontend', 6, 'Profil toko & pajak', 0, 1, '2026-11-18 03:21:28', '2026-11-18 03:21:28');

-- --------------------------------------------------------

--
-- Table structure for table `menu_groups`
--

CREATE TABLE `menu_groups` (
  `menu_id` int UNSIGNED NOT NULL,
  `group_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_groups`
--

INSERT INTO `menu_groups` (`menu_id`, `group_name`) VALUES
(1, 'admin'),
(1, 'staff'),
(2, 'admin'),
(2, 'superadmin'),
(3, 'admin'),
(3, 'superadmin'),
(4, 'admin'),
(4, 'superadmin'),
(5, 'admin'),
(5, 'superadmin'),
(6, 'admin'),
(6, 'superadmin'),
(7, 'admin'),
(8, 'admin'),
(8, 'developer'),
(8, 'superadmin'),
(8, 'user'),
(9, 'admin'),
(9, 'backend'),
(9, 'frontend'),
(9, 'user'),
(10, 'admin'),
(10, 'superadmin'),
(10, 'user'),
(11, 'admin'),
(11, 'backend'),
(11, 'frontend'),
(11, 'user'),
(12, 'admin'),
(12, 'backend'),
(12, 'frontend'),
(12, 'user'),
(13, 'admin'),
(13, 'backend'),
(13, 'frontend'),
(13, 'user'),
(14, 'admin'),
(14, 'backend'),
(14, 'frontend'),
(14, 'user'),
(15, 'admin'),
(15, 'backend'),
(15, 'frontend'),
(15, 'user'),
(16, 'admin'),
(16, 'superadmin'),
(17, 'admin'),
(17, 'superadmin'),
(18, 'admin'),
(18, 'superadmin'),
(19, 'admin'),
(19, 'superadmin'),
(20, 'admin'),
(20, 'superadmin'),
(22, 'admin'),
(22, 'superadmin'),
(26, 'admin'),
(26, 'superadmin'),
(29, 'admin'),
(29, 'superadmin'),
(30, 'admin'),
(30, 'superadmin'),
(31, 'admin'),
(31, 'superadmin'),
(32, 'admin'),
(32, 'superadmin'),
(33, 'admin'),
(33, 'superadmin'),
(34, 'admin'),
(34, 'developer'),
(34, 'superadmin'),
(34, 'user'),
(35, 'admin'),
(35, 'superadmin'),
(36, 'admin'),
(36, 'developer'),
(36, 'superadmin'),
(36, 'user'),
(37, 'admin'),
(37, 'developer'),
(37, 'superadmin'),
(37, 'user'),
(38, 'admin'),
(38, 'developer'),
(38, 'superadmin'),
(38, 'user'),
(39, 'admin'),
(39, 'developer'),
(39, 'superadmin'),
(39, 'user'),
(40, 'admin'),
(40, 'developer'),
(40, 'superadmin'),
(40, 'user'),
(41, 'admin'),
(41, 'developer'),
(41, 'superadmin'),
(41, 'user'),
(42, 'admin'),
(42, 'developer'),
(42, 'superadmin'),
(42, 'user'),
(43, 'admin'),
(43, 'developer'),
(43, 'superadmin'),
(43, 'user'),
(44, 'admin'),
(44, 'superadmin'),
(44, 'user'),
(45, 'admin'),
(45, 'developer'),
(45, 'superadmin'),
(45, 'user'),
(46, 'admin'),
(46, 'developer'),
(46, 'superadmin'),
(46, 'user'),
(47, 'admin'),
(47, 'developer'),
(47, 'superadmin'),
(47, 'user'),
(48, 'admin'),
(48, 'developer'),
(48, 'superadmin'),
(48, 'user'),
(49, 'admin'),
(49, 'developer'),
(49, 'superadmin'),
(49, 'user'),
(50, 'admin'),
(50, 'developer'),
(50, 'superadmin'),
(50, 'user'),
(51, 'admin'),
(51, 'superadmin'),
(52, 'admin'),
(52, 'developer'),
(52, 'superadmin'),
(52, 'user'),
(53, 'admin'),
(53, 'developer'),
(53, 'superadmin'),
(53, 'user'),
(54, 'admin'),
(54, 'developer'),
(54, 'superadmin'),
(54, 'user'),
(55, 'admin'),
(55, 'developer'),
(55, 'superadmin'),
(55, 'user'),
(56, 'admin'),
(56, 'developer'),
(56, 'superadmin'),
(56, 'user'),
(57, 'admin'),
(57, 'developer'),
(57, 'superadmin'),
(57, 'user'),
(58, 'admin'),
(58, 'developer'),
(58, 'superadmin'),
(58, 'user'),
(59, 'admin'),
(59, 'developer'),
(59, 'superadmin'),
(59, 'user'),
(60, 'admin'),
(60, 'developer'),
(60, 'superadmin'),
(60, 'user'),
(61, 'admin'),
(61, 'developer'),
(61, 'superadmin'),
(61, 'user'),
(62, 'admin'),
(62, 'developer'),
(62, 'superadmin'),
(62, 'user'),
(63, 'admin'),
(63, 'developer'),
(63, 'superadmin'),
(63, 'user'),
(64, 'admin'),
(64, 'developer'),
(64, 'superadmin'),
(64, 'user'),
(65, 'admin'),
(65, 'superadmin'),
(66, 'admin'),
(66, 'superadmin'),
(67, 'admin'),
(67, 'superadmin'),
(90, 'admin'),
(90, 'staff'),
(92, 'admin'),
(92, 'superadmin'),
(93, 'admin'),
(93, 'superadmin'),
(94, 'admin'),
(94, 'superadmin'),
(95, 'admin'),
(95, 'superadmin'),
(96, 'admin'),
(96, 'superadmin'),
(97, 'admin'),
(98, 'admin'),
(99, 'developer'),
(99, 'superadmin'),
(99, 'user'),
(100, 'admin'),
(100, 'superadmin'),
(100, 'user'),
(110, 'admin'),
(110, 'superadmin'),
(110, 'user'),
(111, 'admin'),
(111, 'superadmin'),
(111, 'user'),
(112, 'admin'),
(112, 'superadmin'),
(112, 'user'),
(113, 'admin'),
(113, 'superadmin'),
(113, 'user'),
(114, 'admin'),
(114, 'superadmin'),
(114, 'user'),
(115, 'admin'),
(115, 'superadmin'),
(116, 'admin'),
(116, 'superadmin'),
(117, 'admin'),
(117, 'superadmin'),
(118, 'admin'),
(118, 'superadmin'),
(119, 'admin'),
(119, 'superadmin'),
(201, 'admin'),
(201, 'superadmin'),
(202, 'admin'),
(202, 'superadmin'),
(203, 'admin'),
(203, 'superadmin'),
(204, 'admin'),
(204, 'superadmin'),
(205, 'admin'),
(205, 'superadmin'),
(206, 'admin'),
(206, 'superadmin'),
(207, 'admin'),
(207, 'superadmin'),
(208, 'admin'),
(208, 'developer'),
(208, 'superadmin'),
(208, 'user'),
(209, 'admin'),
(209, 'superadmin'),
(210, 'admin'),
(210, 'developer'),
(210, 'superadmin'),
(210, 'user'),
(211, 'admin'),
(211, 'developer'),
(211, 'superadmin'),
(211, 'user'),
(212, 'admin'),
(212, 'developer'),
(212, 'superadmin'),
(212, 'user'),
(213, 'admin'),
(213, 'developer'),
(213, 'superadmin'),
(213, 'user'),
(214, 'admin'),
(214, 'developer'),
(214, 'superadmin'),
(214, 'user'),
(215, 'admin'),
(215, 'developer'),
(215, 'superadmin'),
(215, 'user'),
(216, 'admin'),
(216, 'developer'),
(216, 'superadmin'),
(216, 'user'),
(217, 'admin'),
(217, 'developer'),
(217, 'superadmin'),
(217, 'user'),
(218, 'admin'),
(218, 'superadmin'),
(218, 'user'),
(219, 'admin'),
(219, 'developer'),
(219, 'superadmin'),
(219, 'user'),
(220, 'admin'),
(220, 'developer'),
(220, 'superadmin'),
(220, 'user'),
(221, 'admin'),
(221, 'developer'),
(221, 'superadmin'),
(221, 'user'),
(222, 'admin'),
(222, 'developer'),
(222, 'superadmin'),
(222, 'user'),
(223, 'admin'),
(223, 'developer'),
(223, 'superadmin'),
(223, 'user'),
(224, 'admin'),
(224, 'developer'),
(224, 'superadmin'),
(224, 'user'),
(225, 'admin'),
(225, 'superadmin'),
(226, 'admin'),
(226, 'developer'),
(226, 'superadmin'),
(226, 'user'),
(227, 'admin'),
(227, 'developer'),
(227, 'superadmin'),
(227, 'user'),
(228, 'admin'),
(228, 'developer'),
(228, 'superadmin'),
(228, 'user'),
(229, 'admin'),
(229, 'developer'),
(229, 'superadmin'),
(229, 'user'),
(300, 'admin'),
(300, 'developer'),
(300, 'superadmin'),
(300, 'user'),
(301, 'admin'),
(301, 'developer'),
(301, 'superadmin'),
(301, 'user'),
(302, 'admin'),
(302, 'developer'),
(302, 'superadmin'),
(302, 'user'),
(303, 'admin'),
(303, 'developer'),
(303, 'superadmin'),
(303, 'user'),
(304, 'admin'),
(304, 'developer'),
(304, 'superadmin'),
(304, 'user'),
(305, 'admin'),
(305, 'developer'),
(305, 'superadmin'),
(305, 'user'),
(306, 'admin'),
(306, 'developer'),
(306, 'superadmin'),
(306, 'user'),
(307, 'admin'),
(307, 'developer'),
(307, 'superadmin'),
(307, 'user'),
(308, 'admin'),
(308, 'developer'),
(308, 'superadmin'),
(308, 'user'),
(309, 'admin'),
(309, 'superadmin'),
(310, 'admin'),
(310, 'superadmin'),
(311, 'admin'),
(311, 'superadmin'),
(312, 'admin'),
(312, 'developer'),
(312, 'superadmin'),
(312, 'user'),
(313, 'admin'),
(313, 'superadmin'),
(314, 'admin'),
(314, 'superadmin'),
(316, 'admin'),
(316, 'superadmin'),
(317, 'admin'),
(317, 'superadmin');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint UNSIGNED NOT NULL,
  `version` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `class` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `group` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `namespace` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `time` int NOT NULL,
  `batch` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(1, '2020-12-28-223112', 'CodeIgniter\\Shield\\Database\\Migrations\\CreateAuthTables', 'default', 'CodeIgniter\\Shield', 1792415391, 1),
(2, '2021-07-04-041948', 'CodeIgniter\\Settings\\Database\\Migrations\\CreateSettingsTable', 'default', 'CodeIgniter\\Settings', 1792415391, 1),
(3, '2021-11-14-143905', 'CodeIgniter\\Settings\\Database\\Migrations\\AddContextColumn', 'default', 'CodeIgniter\\Settings', 1792415391, 1),
(4, '2026-07-20-181246', 'CodeIgniter\\Settings\\Database\\Migrations\\ConvertSqlsrvValueColumn', 'default', 'CodeIgniter\\Settings', 1792415391, 1),
(5, '2026-10-27-000001', 'Modules\\Core\\Database\\Migrations\\CreateStorageFiles', 'default', 'App', 1793047006, 2),
(6, '2026-10-27-000002', 'Modules\\Core\\Database\\Migrations\\CreateStorageFileRelations', 'default', 'App', 1793047006, 2),
(7, '2026-10-26-214929', 'App\\Database\\Migrations\\CreateUserProfilePhotos', 'default', 'App', 1793051656, 3),
(8, '2026-10-27-100000', 'App\\Database\\Migrations\\CreateDeveloperRecoveryTables', 'default', 'App', 1793073267, 4),
(9, '2026-11-05-000001', 'Modules\\Pharmacy\\Database\\Migrations\\CreatePharmacyMasterTables', 'pharmacy', 'Modules\\Pharmacy', 1793866630, 5),
(10, '2026-11-05-000002', 'Modules\\Pharmacy\\Database\\Migrations\\CreatePharmacyProcurementTables', 'pharmacy', 'Modules\\Pharmacy', 1793866630, 5),
(11, '2026-11-05-000003', 'Modules\\Pharmacy\\Database\\Migrations\\CreatePharmacyInventoryTables', 'pharmacy', 'Modules\\Pharmacy', 1793866630, 5),
(12, '2026-11-05-000004', 'Modules\\Pharmacy\\Database\\Migrations\\CreatePharmacyDistributionTables', 'pharmacy', 'Modules\\Pharmacy', 1793866630, 5),
(13, '2026-11-05-000005', 'Modules\\Pharmacy\\Database\\Migrations\\CreatePharmacyFinanceTables', 'pharmacy', 'Modules\\Pharmacy', 1793866630, 5),
(14, '2026-11-05-000006', 'Modules\\Pharmacy\\Database\\Migrations\\CreatePharmacyReturnTables', 'pharmacy', 'Modules\\Pharmacy', 1793866631, 5),
(15, '2026-11-05-000001', 'Modules\\Pharmacy\\Database\\Migrations\\CreatePharmacyDirectSalesTables', 'default', 'Modules\\Pharmacy', 1794030159, 6),
(16, '2026-11-05-000007', 'Modules\\Pharmacy\\Database\\Migrations\\CreatePharmacyDirectSalesTables', 'default', 'Modules\\Pharmacy', 1794030279, 7),
(17, '2026-11-05-000008', 'Modules\\Pharmacy\\Database\\Migrations\\AddPharmacyTransactionModes', 'default', 'Modules\\Pharmacy', 1794030280, 7);

-- --------------------------------------------------------

--
-- Table structure for table `route_registry`
--

CREATE TABLE `route_registry` (
  `id` bigint UNSIGNED NOT NULL,
  `module` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `controller` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `endpoint` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url_route` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `namespace` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_discovered` tinyint(1) NOT NULL DEFAULT '1',
  `is_routable` tinyint(1) NOT NULL DEFAULT '0',
  `is_allowed` tinyint(1) NOT NULL DEFAULT '0',
  `scan_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'new',
  `last_scanned_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `route_registry`
--

INSERT INTO `route_registry` (`id`, `module`, `controller`, `method`, `endpoint`, `url_route`, `namespace`, `is_discovered`, `is_routable`, `is_allowed`, `scan_status`, `last_scanned_at`, `created_at`, `updated_at`) VALUES
(1, 'RouteRegistry', 'RouteRegistryController', 'index', 'RouteRegistryController::index', 'route-registry', NULL, 0, 0, 0, 'missing', '2026-10-25 13:32:08', '2026-10-25 03:39:53', '2026-11-28 03:56:13'),
(2, 'RouteRegistry', 'RouteRegistryController', 'scan', 'RouteRegistryController::scan', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-11-28 03:56:13'),
(3, 'RouteRegistry', 'RouteRegistryController', 'registered', 'RouteRegistryController::registered', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-11-28 03:56:13'),
(4, 'RouteRegistry', 'RouteRegistryController', 'apply', 'RouteRegistryController::apply', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-11-28 03:56:13'),
(5, 'RouteRegistry', 'RouteRegistryController', 'getVerbs', 'RouteRegistryController::getVerbs', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-11-28 03:56:13'),
(6, 'RouteRegistry', 'RouteRegistryController', 'saveVerbs', 'RouteRegistryController::saveVerbs', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-11-28 03:56:13'),
(7, 'RouteRegistry', 'RouteRegistryController', 'updateStatus', 'RouteRegistryController::updateStatus', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-11-28 03:56:13'),
(8, 'RouteRegistry', 'RouteRegistryController', 'syncPermissions', 'RouteRegistryController::syncPermissions', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-11-28 03:56:13'),
(9, 'RouteRegistry', 'RouteRegistryController', 'syncAuthPermissions', 'RouteRegistryController::syncAuthPermissions', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 13:32:08', '2026-10-25 06:12:14', '2026-11-28 03:56:13'),
(10, 'RouteRegistry', 'RouteRegistryController', 'syncNavigation', 'RouteRegistryController::syncNavigation', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 13:32:08', '2026-10-25 06:12:14', '2026-11-28 03:56:13'),
(12, 'Backend', 'SettingsController', 'index', 'SettingsController::index', 'backend/settings', NULL, 1, 1, 1, 'scanned', '2026-10-25 13:32:08', '2026-10-25 09:21:12', '2026-10-25 13:32:08'),
(13, 'Backend', 'NavigationController', 'index', 'NavigationController::index', 'backend/navigation', NULL, 1, 1, 1, 'scanned', '2026-10-25 13:32:08', '2026-10-25 09:22:14', '2026-10-25 13:32:08'),
(14, 'RouteRegistry', 'RouteRegistryController', 'syncShieldPermissions', 'RouteRegistryController::syncShieldPermissions', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 15:38:44', '2026-10-25 15:38:44', '2026-11-28 03:56:13'),
(15, 'Backend', 'EmailTemplatesController', 'preview', 'EmailTemplatesController::preview', 'backend/email-templates', NULL, 1, 1, 1, 'new', '2026-10-25 15:50:16', '2026-10-25 15:50:16', '2026-10-27 00:30:23'),
(16, 'RouteRegistry', 'RouteRegistryController', 'previewShieldPermissions', 'RouteRegistryController::previewShieldPermissions', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 15:52:11', '2026-10-25 15:52:11', '2026-11-28 03:56:13'),
(17, 'Rbac', 'PermissionsController', 'create', 'PermissionsController::create', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 16:28:02', '2026-10-25 16:28:02', '2026-11-28 03:56:13'),
(18, 'Rbac', 'PermissionsController', 'delete', 'PermissionsController::delete', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 16:28:02', '2026-10-25 16:28:02', '2026-11-28 03:56:13'),
(19, 'Rbac', 'PermissionsController', 'getIndex', 'PermissionsController::getIndex', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 16:28:02', '2026-10-25 16:28:02', '2026-11-28 03:56:13'),
(20, 'Rbac', 'PermissionsController', 'show', 'PermissionsController::show', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 16:28:02', '2026-10-25 16:28:02', '2026-11-28 03:56:13'),
(21, 'Rbac', 'PermissionsController', 'update', 'PermissionsController::update', NULL, NULL, 0, 0, 0, 'missing', '2026-10-25 16:28:02', '2026-10-25 16:28:02', '2026-11-28 03:56:13'),
(22, 'Rbac', 'PermissionsController', 'index', 'PermissionsController::index', 'rbac/permissions', NULL, 0, 0, 0, 'missing', '2026-10-25 16:28:02', '2026-10-25 16:28:02', '2026-11-28 03:56:13'),
(23, 'Rbac', 'GroupPermissionsController', 'synchronize', 'GroupPermissionsController::synchronize', 'auth/login', NULL, 1, 1, 1, 'new', '2026-10-25 16:28:02', '2026-10-25 16:28:02', '2026-10-26 16:56:32'),
(24, 'Rbac', 'GroupPermissionsController', 'index', 'GroupPermissionsController::index', '', NULL, 1, 1, 1, 'new', '2026-10-25 16:28:02', '2026-10-25 16:28:02', '2026-10-26 15:36:27'),
(25, 'Rbac', 'GroupPermissionsController', 'save', 'GroupPermissionsController::save', '', NULL, 1, 1, 1, 'new', '2026-10-25 16:28:02', '2026-10-25 16:28:02', '2026-10-26 16:56:32'),
(26, 'Rbac', 'UserGroupsController', 'getIndex', 'UserGroupsController::getIndex', NULL, NULL, 0, 0, 0, 'missing', '2026-10-26 17:58:00', '2026-10-26 17:58:00', '2026-11-28 03:56:13'),
(27, 'Rbac', 'UserGroupsController', 'index', 'UserGroupsController::index', 'rbac/user-groups', NULL, 0, 0, 0, 'missing', '2026-10-26 17:58:00', '2026-10-26 17:58:00', '2026-11-28 03:56:13'),
(28, 'Rbac', 'UserGroupsController', 'save', 'UserGroupsController::save', NULL, NULL, 0, 0, 0, 'missing', '2026-10-26 17:58:00', '2026-10-26 17:58:00', '2026-11-28 03:56:13'),
(29, 'Rbac', 'UserGroupsController', 'update', 'UserGroupsController::update', NULL, NULL, 0, 0, 0, 'missing', '2026-10-26 17:58:00', '2026-10-26 17:58:00', '2026-11-28 03:56:13'),
(30, 'Rbac', 'UserPermissionsController', 'index', 'UserPermissionsController::index', 'rbac/user-permissions', NULL, 1, 1, 1, 'new', '2026-10-26 18:36:44', '2026-10-26 18:36:44', '2026-10-26 18:36:58'),
(31, 'Rbac', 'UserPermissionsController', 'save', 'UserPermissionsController::save', NULL, NULL, 1, 1, 1, 'new', '2026-10-26 18:36:44', '2026-10-26 18:36:44', '2026-10-26 18:36:55'),
(32, 'Rbac', 'GroupsController', 'create', 'GroupsController::create', 'rbac/groups', NULL, 1, 1, 1, 'new', '2026-10-26 18:49:07', '2026-10-26 18:49:07', '2026-10-26 18:50:50'),
(33, 'Rbac', 'GroupsController', 'delete', 'GroupsController::delete', NULL, NULL, 1, 0, 0, 'new', '2026-10-26 18:49:07', '2026-10-26 18:49:07', '2026-10-26 18:49:07'),
(34, 'Rbac', 'GroupsController', 'edit', 'GroupsController::edit', 'rbac/groups', NULL, 1, 1, 1, 'new', '2026-10-26 18:49:07', '2026-10-26 18:49:07', '2026-10-26 18:50:33'),
(35, 'Rbac', 'GroupsController', 'index', 'GroupsController::index', 'rbac/groups', NULL, 1, 1, 1, 'new', '2026-10-26 18:49:07', '2026-10-26 18:49:07', '2026-10-26 18:50:27'),
(36, 'Rbac', 'GroupsController', 'store', 'GroupsController::store', NULL, NULL, 1, 1, 1, 'new', '2026-10-26 18:49:07', '2026-10-26 18:49:07', '2026-10-26 18:50:24'),
(37, 'Rbac', 'GroupsController', 'update', 'GroupsController::update', NULL, NULL, 1, 1, 1, 'new', '2026-10-26 18:49:07', '2026-10-26 18:49:07', '2026-10-26 18:50:21'),
(38, 'Rbac', 'UsersController', 'index', 'UsersController::index', 'rbac/users', NULL, 1, 1, 1, 'new', '2026-10-26 18:49:07', '2026-10-26 18:49:07', '2026-10-26 18:50:14'),
(39, 'Rbac', 'UsersController', 'edit', 'UsersController::edit', 'rbac/users', NULL, 1, 1, 1, 'new', '2026-10-26 19:02:59', '2026-10-26 19:02:59', '2026-10-26 19:03:16'),
(40, 'Rbac', 'UsersController', 'update', 'UsersController::update', NULL, NULL, 1, 1, 1, 'new', '2026-10-26 19:06:24', '2026-10-26 19:06:24', '2026-10-26 19:06:59'),
(41, 'Core', 'OrganizationMembershipsController', 'delete', 'OrganizationMembershipsController::delete', NULL, NULL, 1, 1, 1, 'new', '2026-10-26 19:40:30', '2026-10-26 19:40:30', '2026-10-26 20:44:09'),
(42, 'Core', 'OrganizationMembershipsController', 'index', 'OrganizationMembershipsController::index', 'core/organization-membership', NULL, 1, 1, 1, 'new', '2026-10-26 19:40:30', '2026-10-26 19:40:30', '2026-10-26 20:44:12'),
(43, 'Core', 'OrganizationMembershipsController', 'save', 'OrganizationMembershipsController::save', NULL, NULL, 1, 1, 1, 'missing', '2026-10-26 19:40:30', '2026-10-26 19:40:30', '2026-11-28 07:02:49'),
(44, 'Core', 'CoreController', 'index', 'CoreController::index', NULL, NULL, 0, 0, 0, 'missing', '2026-10-26 19:56:17', '2026-10-26 19:56:17', '2026-11-28 03:56:13'),
(45, 'Core', 'OrganizationsController', 'create', 'OrganizationsController::create', 'core/organization', NULL, 0, 0, 0, 'missing', '2026-10-26 19:56:17', '2026-10-26 19:56:17', '2026-11-28 03:56:13'),
(46, 'Core', 'OrganizationsController', 'deactivate', 'OrganizationsController::deactivate', NULL, NULL, 0, 0, 0, 'missing', '2026-10-26 19:56:17', '2026-10-26 19:56:17', '2026-11-28 03:56:13'),
(47, 'Core', 'OrganizationsController', 'edit', 'OrganizationsController::edit', 'core/organization', NULL, 0, 0, 0, 'missing', '2026-10-26 19:56:17', '2026-10-26 19:56:17', '2026-11-28 03:56:13'),
(48, 'Core', 'OrganizationsController', 'index', 'OrganizationsController::index', 'core/organization', NULL, 1, 1, 1, 'new', '2026-10-26 19:56:17', '2026-10-26 19:56:17', '2026-10-26 19:59:41'),
(49, 'Core', 'OrganizationsController', 'store', 'OrganizationsController::store', NULL, NULL, 0, 0, 0, 'missing', '2026-10-26 19:56:17', '2026-10-26 19:56:17', '2026-11-28 03:56:13'),
(50, 'Core', 'OrganizationsController', 'update', 'OrganizationsController::update', NULL, NULL, 0, 0, 0, 'missing', '2026-10-26 19:56:17', '2026-10-26 19:56:17', '2026-11-28 03:56:13'),
(51, 'Core', 'OrganizationUnitsController', 'create', 'OrganizationUnitsController::create', 'core/organization-units', NULL, 0, 0, 0, 'missing', '2026-10-26 20:09:20', '2026-10-26 20:09:20', '2026-11-28 03:56:13'),
(52, 'Core', 'OrganizationUnitsController', 'deactivate', 'OrganizationUnitsController::deactivate', NULL, NULL, 0, 0, 0, 'missing', '2026-10-26 20:09:20', '2026-10-26 20:09:20', '2026-11-28 03:56:13'),
(53, 'Core', 'OrganizationUnitsController', 'edit', 'OrganizationUnitsController::edit', 'core/organization-units', NULL, 0, 0, 0, 'missing', '2026-10-26 20:09:20', '2026-10-26 20:09:20', '2026-11-28 03:56:13'),
(54, 'Core', 'OrganizationUnitsController', 'index', 'OrganizationUnitsController::index', 'core/organization-units', NULL, 1, 1, 1, 'new', '2026-10-26 20:09:20', '2026-10-26 20:09:20', '2026-10-26 20:09:34'),
(55, 'Core', 'OrganizationUnitsController', 'parentOptions', 'OrganizationUnitsController::parentOptions', NULL, NULL, 0, 0, 0, 'missing', '2026-10-26 20:09:20', '2026-10-26 20:09:20', '2026-11-28 03:56:13'),
(56, 'Core', 'OrganizationUnitsController', 'store', 'OrganizationUnitsController::store', NULL, NULL, 0, 0, 0, 'missing', '2026-10-26 20:09:20', '2026-10-26 20:09:20', '2026-11-28 03:56:13'),
(57, 'Core', 'OrganizationUnitsController', 'update', 'OrganizationUnitsController::update', NULL, NULL, 0, 0, 0, 'missing', '2026-10-26 20:09:20', '2026-10-26 20:09:20', '2026-11-28 03:56:13'),
(58, 'Core', 'OrganizationMembershipsController', 'unitOptions', 'OrganizationMembershipsController::unitOptions', NULL, NULL, 1, 1, 1, 'missing', '2026-10-26 19:40:30', '2026-10-26 19:40:30', '2026-11-28 07:02:56'),
(59, 'Core', 'OrganizationMembershipsController', 'userOptions', 'OrganizationMembershipsController::userOptions', NULL, NULL, 1, 1, 1, 'missing', '2026-10-26 19:40:30', '2026-10-26 19:40:30', '2026-11-28 07:03:00'),
(60, 'Core', 'OrganizationMembershipsController', 'create', 'OrganizationMembershipsController::create', NULL, NULL, 1, 1, 1, 'new', '2026-10-26 19:40:30', '2026-10-26 19:40:30', '2026-10-26 20:43:31'),
(61, 'Core', 'OrganizationMembershipsController', 'edit', 'OrganizationMembershipsController::edit', NULL, NULL, 1, 1, 1, 'missing', '2026-10-26 19:40:30', '2026-10-26 19:40:30', '2026-11-28 07:03:05'),
(62, 'Core', 'OrganizationMembershipsController', 'update', 'OrganizationMembershipsController::update', NULL, NULL, 1, 1, 1, 'new', '2026-10-26 19:40:30', '2026-10-26 19:40:30', '2026-10-26 20:43:31'),
(63, 'Backend', 'NavigationController', 'save', 'NavigationController::save', NULL, NULL, 1, 1, 1, 'new', '2026-10-26 21:46:10', '2026-10-26 21:46:10', '2026-10-26 23:15:48'),
(64, 'RouteRegistry', 'RouteRegistryController', 'updateEndpointIdentity', 'RouteRegistryController::updateEndpointIdentity', NULL, NULL, 0, 0, 0, 'missing', '2026-10-27 00:26:24', '2026-10-27 00:26:24', '2026-11-28 03:56:13'),
(65, 'Backend', 'NavigationController', 'syncMenuPreview', 'NavigationController::syncMenuPreview', NULL, NULL, 1, 1, 1, 'new', '2026-10-27 00:47:45', '2026-10-27 00:47:45', '2026-10-27 00:48:11'),
(66, 'Backend', 'NavigationController', 'syncMenuSave', 'NavigationController::syncMenuSave', NULL, NULL, 1, 1, 1, 'new', '2026-10-27 00:47:45', '2026-10-27 00:47:45', '2026-10-27 00:48:09'),
(67, 'RouteRegistry', 'RouteRegistryController', 'syncMenuPreview', 'RouteRegistryController::syncMenuPreview', NULL, NULL, 0, 0, 0, 'missing', '2026-10-27 01:06:53', '2026-10-27 01:06:53', '2026-11-28 03:56:13'),
(68, 'RouteRegistry', 'RouteRegistryController', 'syncMenus', 'RouteRegistryController::syncMenus', NULL, NULL, 0, 0, 0, 'missing', '2026-10-27 01:06:53', '2026-10-27 01:06:53', '2026-11-28 03:56:13'),
(69, 'Backend', 'NavigationController', 'delete', 'NavigationController::delete', NULL, NULL, 1, 1, 1, 'new', '2026-10-27 01:14:07', '2026-10-27 01:14:07', '2026-10-28 21:56:53'),
(70, 'Backend', 'NavigationController', 'edit', 'NavigationController::edit', NULL, NULL, 1, 1, 1, 'new', '2026-10-27 01:14:07', '2026-10-27 01:14:07', '2026-10-27 02:51:37'),
(71, 'Backend', 'NavigationController', 'update', 'NavigationController::update', NULL, NULL, 1, 1, 1, 'new', '2026-10-27 01:14:07', '2026-10-27 01:14:07', '2026-10-27 02:51:43'),
(72, 'Backend', 'NavigationController', 'updateOrder', 'NavigationController::updateOrder', NULL, NULL, 1, 1, 1, 'new', '2026-10-27 01:14:07', '2026-10-27 01:14:07', '2026-10-27 01:14:25'),
(73, 'RouteRegistry', 'RouteRegistryController', 'previewNavigation', 'RouteRegistryController::previewNavigation', NULL, NULL, 0, 0, 0, 'missing', '2026-10-27 01:14:07', '2026-10-27 01:14:07', '2026-11-28 03:56:13'),
(74, 'Backend', 'BackendController', 'index', 'BackendController::index', 'backend', NULL, 1, 1, 1, 'new', '2026-10-27 05:59:36', '2026-10-27 05:59:36', '2026-10-28 20:54:23'),
(75, 'Auth', 'AuthController', 'login', 'AuthController::login', '', NULL, 1, 1, 1, 'new', '2026-10-27 05:59:36', '2026-10-27 05:59:36', '2026-10-29 15:50:47'),
(76, 'Auth', 'RestrictController', 'index', 'RestrictController::index', NULL, NULL, 1, 1, 1, 'new', '2026-10-29 17:40:54', '2026-10-29 17:40:54', '2026-10-29 17:41:10'),
(77, 'Auth', 'RestrictController', 'login', 'RestrictController::login', NULL, NULL, 1, 1, 1, 'new', '2026-10-29 17:40:54', '2026-10-29 17:40:54', '2026-10-29 17:41:11'),
(78, 'Auth', 'AuthTokenController', 'changePassword', 'AuthTokenController::changePassword', NULL, NULL, 1, 0, 0, 'new', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(79, 'Auth', 'AuthTokenController', 'deleteAvatar', 'AuthTokenController::deleteAvatar', NULL, NULL, 1, 0, 0, 'new', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(80, 'Auth', 'AuthTokenController', 'devices', 'AuthTokenController::devices', NULL, NULL, 1, 0, 0, 'new', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(81, 'Auth', 'AuthTokenController', 'generateToken', 'AuthTokenController::generateToken', NULL, NULL, 1, 1, 1, 'new', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-10-30 02:34:08'),
(82, 'Auth', 'AuthTokenController', 'login', 'AuthTokenController::login', NULL, NULL, 1, 1, 1, 'new', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-10-29 23:07:06'),
(83, 'Auth', 'AuthTokenController', 'logout', 'AuthTokenController::logout', NULL, NULL, 1, 0, 0, 'new', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-11-12 03:15:28'),
(84, 'Auth', 'AuthTokenController', 'logoutAllDevices', 'AuthTokenController::logoutAllDevices', NULL, NULL, 1, 0, 0, 'new', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(85, 'Auth', 'AuthTokenController', 'me', 'AuthTokenController::me', NULL, NULL, 0, 0, 0, 'missing', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-11-28 03:56:13'),
(86, 'Auth', 'AuthTokenController', 'register', 'AuthTokenController::register', NULL, NULL, 1, 0, 0, 'new', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(87, 'Auth', 'AuthTokenController', 'revokeDeviceById', 'AuthTokenController::revokeDeviceById', NULL, NULL, 1, 0, 0, 'new', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(88, 'Backend', 'SettingsController', 'getIndex', 'SettingsController::getIndex', NULL, 'Modules\\Backend\\Controllers\\Api\\V1\\SettingsController', 0, 0, 0, 'missing', '2026-10-30 15:29:09', '2026-10-30 15:29:09', '2026-11-28 03:56:13'),
(89, 'Backend', 'SettingsController', 'addClass', 'SettingsController::addClass', NULL, 'Modules\\Backend\\Controllers\\SettingsController', 1, 1, 1, 'new', '2026-10-30 16:08:59', '2026-10-30 16:08:59', '2026-10-30 16:10:16'),
(90, 'Backend', 'SettingsController', 'bulkSave', 'SettingsController::bulkSave', NULL, 'Modules\\Backend\\Controllers\\SettingsController', 1, 1, 1, 'new', '2026-10-30 16:08:59', '2026-10-30 16:08:59', '2026-10-30 16:09:28'),
(91, 'Backend', 'SettingsController', 'delete', 'SettingsController::delete', NULL, 'Modules\\Backend\\Controllers\\SettingsController', 1, 1, 1, 'new', '2026-10-30 16:08:59', '2026-10-30 16:08:59', '2026-10-30 16:10:14'),
(92, 'Backend', 'SettingsController', 'getDelete', 'SettingsController::getDelete', NULL, 'Modules\\Backend\\Controllers\\Api\\V1\\SettingsController', 0, 0, 0, 'missing', '2026-10-30 16:08:59', '2026-10-30 16:08:59', '2026-11-28 03:56:13'),
(93, 'Auth', 'AuthController', 'me', 'AuthController::me', NULL, NULL, 1, 1, 1, 'new', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-10-30 02:09:20'),
(94, 'Auth', 'RestrictController', 'me', 'RestrictController::me', NULL, 'Modules\\Auth\\Controllers\\Api\\V1\\RestrictController', 0, 0, 0, 'missing', '2026-10-29 17:40:54', '2026-10-29 17:40:54', '2026-11-28 03:56:13'),
(95, 'Backend', 'NavigationApiController', 'index', 'NavigationApiController::index', NULL, NULL, 1, 1, 1, 'new', '2026-10-27 01:14:07', '2026-10-27 01:14:07', '2026-11-02 02:11:15'),
(100, 'Backend', 'NavigationApiController', 'getDelete', 'NavigationApiController::getDelete', NULL, 'Modules\\Api\\Controllers\\V1\\NavigationApiController', 0, 0, 0, 'missing', '2026-11-02 01:06:07', '2026-11-02 01:06:07', '2026-11-28 03:56:13'),
(101, 'Backend', 'NavigationApiController', 'getEdit', 'NavigationApiController::getEdit', NULL, 'Modules\\Api\\Controllers\\V1\\NavigationApiController', 0, 0, 0, 'missing', '2026-11-02 01:06:07', '2026-11-02 01:06:07', '2026-11-28 03:56:13'),
(102, 'Backend', 'NavigationApiController', 'getIndex', 'NavigationApiController::getIndex', NULL, 'Modules\\Api\\Controllers\\V1\\NavigationApiController', 1, 1, 1, 'missing', '2026-11-02 01:06:07', '2026-11-02 01:06:07', '2026-11-28 05:42:15'),
(103, 'Backend', 'NavigationApiController', 'getUpdate', 'NavigationApiController::getUpdate', NULL, 'Modules\\Api\\Controllers\\V1\\NavigationApiController', 0, 0, 0, 'missing', '2026-11-02 01:06:07', '2026-11-02 01:06:07', '2026-11-28 03:56:13'),
(104, 'Backend', 'NavigationApiController', 'create', 'NavigationApiController::create', NULL, 'Modules\\Api\\Controllers\\V1\\NavigationApiController', 1, 1, 1, 'new', '2026-11-02 01:06:07', '2026-11-02 01:06:07', '2026-11-02 03:53:58'),
(105, 'Backend', 'NavigationApiController', 'syncMenuPreview', 'NavigationApiController::syncMenuPreview', NULL, 'Modules\\Api\\Controllers\\V1\\NavigationApiController', 1, 1, 1, 'new', '2026-11-02 01:06:07', '2026-11-02 01:06:07', '2026-11-02 02:09:21'),
(106, 'Api', 'NavigationApiController', 'syncMenuSave', 'NavigationApiController::syncMenuSave', NULL, 'Modules\\Api\\Controllers\\V1\\NavigationApiController', 1, 1, 1, 'new', '2026-11-02 01:06:07', '2026-11-02 01:06:07', '2026-11-12 04:13:42'),
(107, 'Backend', 'NavigationApiController', 'updateOrder', 'NavigationApiController::updateOrder', NULL, 'Modules\\Api\\Controllers\\V1\\NavigationApiController', 1, 1, 1, 'new', '2026-11-02 01:06:07', '2026-11-02 01:06:07', '2026-11-02 02:45:28'),
(108, 'Api', 'SettingApiController', 'addClass', 'SettingApiController::addClass', NULL, 'Modules\\Api\\Controllers\\V1\\SettingApiController', 1, 1, 1, 'new', '2026-11-02 01:06:07', '2026-11-02 01:06:07', '2026-11-02 01:06:07'),
(109, 'Backend', 'SettingApiController', 'bulkSave', 'SettingApiController::bulkSave', NULL, 'Modules\\Api\\Controllers\\V1\\SettingApiController', 1, 1, 1, 'new', '2026-11-02 01:06:24', '2026-11-02 01:06:24', '2026-11-02 02:05:28'),
(110, 'Api', 'SettingApiController', 'getDelete', 'SettingApiController::getDelete', NULL, 'Modules\\Api\\Controllers\\V1\\SettingApiController', 1, 1, 1, 'new', '2026-11-02 01:06:24', '2026-11-02 01:06:24', '2026-11-02 01:06:24'),
(111, 'Backend', 'SettingApiController', 'index', 'SettingApiController::index', NULL, 'Modules\\Api\\Controllers\\V1\\SettingApiController', 1, 1, 1, 'new', '2026-11-02 01:06:24', '2026-11-02 01:06:24', '2026-11-02 02:03:05'),
(112, 'Auth', 'AuthController', 'logout', 'AuthController::logout', NULL, 'Modules\\Auth\\Controllers\\API\\V1\\AuthController', 1, 1, 1, 'new', '2026-11-02 05:01:22', '2026-11-02 05:01:22', '2026-11-02 05:01:22'),
(113, 'Auth', 'LoginController', 'action', 'AuthController::action', NULL, NULL, 1, 1, 1, 'new', '2026-10-29 23:04:00', '2026-10-29 23:04:00', '2026-10-30 02:09:20'),
(114, 'Core', 'OrganizationContextController::indexAvailable', 'indexAvailable', 'OrganizationContextController::indexAvailable', '', NULL, 1, 1, 1, 'new', '2026-10-26 20:09:20', '2026-10-26 20:09:20', '2026-11-28 05:53:42'),
(115, 'Core', 'OrganizationContextController::indexContext', 'indexContext', 'OrganizationContextController::indexContext', '', NULL, 1, 1, 1, 'new', '2026-10-26 20:09:20', '2026-10-26 20:09:20', '2026-11-28 05:53:44'),
(116, 'RouteRegistry', 'RouteRegistryApiController', 'index', 'RouteRegistryApiController::index', 'route-registry', NULL, 0, 0, 0, 'missing', '2026-10-25 13:32:08', '2026-10-25 03:39:53', '2026-11-28 03:56:13'),
(117, 'RouteRegistry', 'RouteRegistryApiController', 'registered', 'RouteRegistryApiController::registered', NULL, NULL, 1, 1, 1, 'scanned', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-10-25 13:32:08'),
(118, 'RouteRegistry', 'RouteRegistryApiController', 'scan', 'RouteRegistryApiController::scan', NULL, NULL, 1, 1, 1, 'scanned', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-10-25 13:32:08'),
(119, 'RouteRegistry', 'RouteRegistryApiController', 'apply', 'RouteRegistryApiController::apply', NULL, NULL, 1, 1, 1, 'scanned', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-10-25 13:32:08'),
(120, 'RouteRegistry', 'RouteRegistryApiController', 'getVerbs', 'RouteRegistryApiController::getVerbs', NULL, NULL, 1, 1, 1, 'scanned', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-10-25 13:32:08'),
(121, 'RouteRegistry', 'RouteRegistryApiController', 'saveVerbs', 'RouteRegistryApiController::saveVerbs', NULL, NULL, 1, 1, 1, 'scanned', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-10-25 13:32:08'),
(122, 'RouteRegistry', 'RouteRegistryApiController', 'updateStatus', 'RouteRegistryApiController::updateStatus', NULL, NULL, 1, 1, 1, 'scanned', '2026-10-25 13:32:08', '2026-10-25 03:40:18', '2026-10-25 13:32:08'),
(123, 'Pharmacy', 'SalesApiController', 'cancel', 'SalesApiController::cancel', NULL, 'Modules\\Pharmacy\\Controllers\\API\\V1\\SalesApiController', 0, 0, 0, 'missing', '2026-11-14 16:36:24', '2026-11-14 16:36:24', '2026-11-28 03:56:13'),
(124, 'Pharmacy', 'SalesApiController', 'checkout', 'SalesApiController::checkout', NULL, 'Modules\\Pharmacy\\Controllers\\API\\V1\\SalesApiController', 0, 0, 0, 'missing', '2026-11-14 16:36:24', '2026-11-14 16:36:24', '2026-11-28 03:56:13'),
(125, 'Pharmacy', 'SalesApiController', 'create', 'SalesApiController::create', NULL, 'Modules\\Pharmacy\\Controllers\\API\\V1\\SalesApiController', 0, 0, 0, 'missing', '2026-11-14 16:36:24', '2026-11-14 16:36:24', '2026-11-28 03:56:13'),
(126, 'Pharmacy', 'SalesApiController', 'hold', 'SalesApiController::hold', NULL, 'Modules\\Pharmacy\\Controllers\\API\\V1\\SalesApiController', 0, 0, 0, 'missing', '2026-11-14 16:36:24', '2026-11-14 16:36:24', '2026-11-28 03:56:13'),
(127, 'Pharmacy', 'SalesApiController', 'index', 'SalesApiController::index', NULL, 'Modules\\Pharmacy\\Controllers\\API\\V1\\SalesApiController', 0, 0, 0, 'missing', '2026-11-14 16:36:24', '2026-11-14 16:36:24', '2026-11-28 03:56:13'),
(128, 'Pharmacy', 'SalesApiController', 'post', 'SalesApiController::post', NULL, 'Modules\\Pharmacy\\Controllers\\API\\V1\\SalesApiController', 0, 0, 0, 'missing', '2026-11-14 16:36:24', '2026-11-14 16:36:24', '2026-11-28 03:56:13'),
(129, 'Pharmacy', 'SalesApiController', 'resume', 'SalesApiController::resume', NULL, 'Modules\\Pharmacy\\Controllers\\API\\V1\\SalesApiController', 0, 0, 0, 'missing', '2026-11-14 16:36:24', '2026-11-14 16:36:24', '2026-11-28 03:56:13'),
(130, 'Pharmacy', 'SalesApiController', 'show', 'SalesApiController::show', NULL, 'Modules\\Pharmacy\\Controllers\\API\\V1\\SalesApiController', 0, 0, 0, 'missing', '2026-11-14 16:36:24', '2026-11-14 16:36:24', '2026-11-28 03:56:13'),
(131, 'RouteRegistry', 'RouteRegistryApiController', 'previewNavigation', 'RouteRegistryApiController::previewNavigation', NULL, 'Modules\\RouteRegistry\\Controllers\\API\\V1\\RouteRegistryApiController', 1, 1, 1, 'new', '2026-11-18 02:02:22', '2026-11-18 02:02:22', '2026-11-18 02:02:22'),
(132, 'RouteRegistry', 'RouteRegistryApiController', 'previewShieldPermissions', 'RouteRegistryApiController::previewShieldPermissions', NULL, 'Modules\\RouteRegistry\\Controllers\\API\\V1\\RouteRegistryApiController', 1, 1, 1, 'new', '2026-11-18 02:02:22', '2026-11-18 02:02:22', '2026-11-18 02:02:22'),
(133, 'RouteRegistry', 'RouteRegistryApiController', 'registeredNoPaginate', 'RouteRegistryApiController::registeredNoPaginate', NULL, 'Modules\\RouteRegistry\\Controllers\\API\\V1\\RouteRegistryApiController', 1, 1, 1, 'new', '2026-11-18 02:02:22', '2026-11-18 02:02:22', '2026-11-18 02:02:22'),
(134, 'RouteRegistry', 'RouteRegistryApiController', 'syncAuthPermissions', 'RouteRegistryApiController::syncAuthPermissions', NULL, 'Modules\\RouteRegistry\\Controllers\\API\\V1\\RouteRegistryApiController', 1, 1, 1, 'new', '2026-11-18 02:02:22', '2026-11-18 02:02:22', '2026-11-18 02:02:22'),
(135, 'RouteRegistry', 'RouteRegistryApiController', 'syncMenuPreview', 'RouteRegistryApiController::syncMenuPreview', NULL, 'Modules\\RouteRegistry\\Controllers\\API\\V1\\RouteRegistryApiController', 1, 1, 1, 'new', '2026-11-18 02:02:22', '2026-11-18 02:02:22', '2026-11-18 02:02:22'),
(136, 'RouteRegistry', 'RouteRegistryApiController', 'syncMenus', 'RouteRegistryApiController::syncMenus', NULL, 'Modules\\RouteRegistry\\Controllers\\API\\V1\\RouteRegistryApiController', 1, 1, 1, 'new', '2026-11-18 02:02:32', '2026-11-18 02:02:32', '2026-11-18 02:02:32'),
(137, 'RouteRegistry', 'RouteRegistryApiController', 'syncNavigation', 'RouteRegistryApiController::syncNavigation', NULL, 'Modules\\RouteRegistry\\Controllers\\API\\V1\\RouteRegistryApiController', 1, 1, 1, 'new', '2026-11-18 02:02:32', '2026-11-18 02:02:32', '2026-11-18 02:02:32'),
(138, 'RouteRegistry', 'RouteRegistryApiController', 'syncPermissions', 'RouteRegistryApiController::syncPermissions', NULL, 'Modules\\RouteRegistry\\Controllers\\API\\V1\\RouteRegistryApiController', 1, 1, 1, 'new', '2026-11-18 02:02:32', '2026-11-18 02:02:32', '2026-11-18 02:02:32'),
(139, 'RouteRegistry', 'RouteRegistryApiController', 'syncShieldPermissions', 'RouteRegistryApiController::syncShieldPermissions', NULL, 'Modules\\RouteRegistry\\Controllers\\API\\V1\\RouteRegistryApiController', 1, 1, 1, 'new', '2026-11-18 02:02:32', '2026-11-18 02:02:32', '2026-11-18 02:02:32'),
(140, 'RouteRegistry', 'RouteRegistryApiController', 'updateEndpointIdentity', 'RouteRegistryApiController::updateEndpointIdentity', NULL, 'Modules\\RouteRegistry\\Controllers\\API\\V1\\RouteRegistryApiController', 1, 1, 1, 'new', '2026-11-18 02:02:32', '2026-11-18 02:02:32', '2026-11-18 02:02:32'),
(141, 'RouteRegistry', 'RouteRegistryController', 'registeredNoPaginate', 'RouteRegistryController::registeredNoPaginate', NULL, 'Modules\\RouteRegistry\\Controllers\\API\\V1\\RouteRegistryController', 0, 0, 0, 'missing', '2026-11-18 02:02:43', '2026-11-18 02:02:43', '2026-11-28 03:56:13'),
(142, 'Auth', 'ActionController', 'handle', 'ActionController::handle', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(143, 'Auth', 'ActionController', 'show', 'ActionController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(144, 'Auth', 'ActionController', 'verify', 'ActionController::verify', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(145, 'Auth', 'DeveloperRecoveryController', 'activate', 'DeveloperRecoveryController::activate', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(146, 'Auth', 'DeveloperRecoveryController', 'deactivate', 'DeveloperRecoveryController::deactivate', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(147, 'Auth', 'DeveloperRecoveryController', 'index', 'DeveloperRecoveryController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(148, 'Auth', 'DeveloperRecoveryController', 'setupOtp', 'DeveloperRecoveryController::setupOtp', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(149, 'Auth', 'DeveloperRecoveryController', 'verifyOtpSetup', 'DeveloperRecoveryController::verifyOtpSetup', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(150, 'Auth', 'LoginController', 'action', 'LoginController::action', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(151, 'Auth', 'LoginController', 'index', 'LoginController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(152, 'Auth', 'LoginController', 'loginEmail', 'LoginController::loginEmail', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(153, 'Auth', 'LoginController', 'logout', 'LoginController::logout', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(154, 'Auth', 'MagicController', 'loginAction', 'MagicController::loginAction', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(155, 'Auth', 'MagicController', 'loginView', 'MagicController::loginView', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(156, 'Auth', 'MagicController', 'verify', 'MagicController::verify', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(157, 'Auth', 'RegisterController', 'action', 'RegisterController::action', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(158, 'Auth', 'RegisterController', 'index', 'RegisterController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(159, 'Auth', 'AuthTokenController', 'meA', 'AuthTokenController::meA', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(160, 'Auth', 'AuthTokenController', 'updateProfile', 'AuthTokenController::updateProfile', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(161, 'Auth', 'RestrictController', 'logout', 'RestrictController::logout', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(162, 'Auth', 'RestrictController', 'meX', 'RestrictController::meX', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(163, 'Backend', 'BackendController', 'dashboard', 'BackendController::dashboard', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(164, 'Backend', 'BackendensController', 'dashboard', 'BackendensController::dashboard', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(165, 'Backend', 'BackendensController', 'index', 'BackendensController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(166, 'Backend', 'EmailTemplatesController', 'create', 'EmailTemplatesController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(167, 'Backend', 'EmailTemplatesController', 'delete', 'EmailTemplatesController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(168, 'Backend', 'EmailTemplatesController', 'edit', 'EmailTemplatesController::edit', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(169, 'Backend', 'EmailTemplatesController', 'index', 'EmailTemplatesController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(170, 'Backend', 'EmailTemplatesController', 'new', 'EmailTemplatesController::new', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(171, 'Backend', 'EmailTemplatesController', 'toggleActive', 'EmailTemplatesController::toggleActive', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(172, 'Backend', 'EmailTemplatesController', 'update', 'EmailTemplatesController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(173, 'Backend', 'PermissionHealthCheckController', 'index', 'PermissionHealthCheckController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(174, 'Backend', 'SettingController', 'create', 'SettingController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(175, 'Backend', 'SettingController', 'index', 'SettingController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(176, 'Backend', 'SettingController', 'save', 'SettingController::save', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(177, 'Backend', 'SettingController', 'store', 'SettingController::store', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(178, 'Backend', 'SettingController', 'upload', 'SettingController::upload', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(179, 'Backend', 'NavigationApiController', 'destroy', 'NavigationApiController::destroy', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(180, 'Backend', 'NavigationApiController', 'sidebar', 'NavigationApiController::sidebar', NULL, NULL, 1, 1, 1, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 05:42:31'),
(181, 'Backend', 'SettingApiController', 'deleteAction', 'SettingApiController::deleteAction', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(182, 'Core', 'OrganizationController', 'index', 'OrganizationController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(183, 'Core', 'OrganizationContextController', 'clearContext', 'OrganizationContextController::clearContext', NULL, NULL, 1, 1, 1, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 05:46:45'),
(184, 'Core', 'OrganizationContextController', 'index', 'OrganizationContextController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 05:50:45'),
(185, 'Core', 'OrganizationContextController', 'switchOrganization', 'OrganizationContextController::switchOrganization', NULL, NULL, 1, 1, 1, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 05:46:30'),
(186, 'Core', 'OrganizationMembershipsController', 'indexUsers', 'OrganizationMembershipsController::indexUsers', NULL, NULL, 1, 1, 1, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 07:02:43'),
(187, 'Core', 'OrganizationMembershipsController', 'show', 'OrganizationMembershipsController::show', NULL, NULL, 1, 1, 1, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 07:02:52'),
(188, 'Core', 'OrganizationUnitsController', 'createUnits', 'OrganizationUnitsController::createUnits', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(189, 'Core', 'OrganizationUnitsController', 'deleteUnits', 'OrganizationUnitsController::deleteUnits', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(190, 'Core', 'OrganizationUnitsController', 'showUnits', 'OrganizationUnitsController::showUnits', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(191, 'Core', 'OrganizationUnitsController', 'updateUnits', 'OrganizationUnitsController::updateUnits', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(192, 'Core', 'OrganizationsController', 'createOrganization', 'OrganizationsController::createOrganization', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(193, 'Core', 'OrganizationsController', 'createUnits', 'OrganizationsController::createUnits', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(194, 'Core', 'OrganizationsController', 'deleteOrganization', 'OrganizationsController::deleteOrganization', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(195, 'Core', 'OrganizationsController', 'deleteUnits', 'OrganizationsController::deleteUnits', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(196, 'Core', 'OrganizationsController', 'indexUnits', 'OrganizationsController::indexUnits', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(197, 'Core', 'OrganizationsController', 'showOrganization', 'OrganizationsController::showOrganization', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(198, 'Core', 'OrganizationsController', 'showUnits', 'OrganizationsController::showUnits', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(199, 'Core', 'OrganizationsController', 'updateOrganization', 'OrganizationsController::updateOrganization', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(200, 'Core', 'OrganizationsController', 'updateUnits', 'OrganizationsController::updateUnits', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(201, 'Distribution', 'DistributionApiController', 'create', 'DistributionApiController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(202, 'Distribution', 'DistributionApiController', 'index', 'DistributionApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(203, 'Distribution', 'DistributionApiController', 'show', 'DistributionApiController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(204, 'Finance', 'FinanceApiController', 'cashTransactions', 'FinanceApiController::cashTransactions', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(205, 'Finance', 'FinanceApiController', 'createCustomerPayments', 'FinanceApiController::createCustomerPayments', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(206, 'Finance', 'FinanceApiController', 'createExpenses', 'FinanceApiController::createExpenses', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(207, 'Finance', 'FinanceApiController', 'createSupplierPayments', 'FinanceApiController::createSupplierPayments', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(208, 'Finance', 'FinanceApiController', 'customerPayments', 'FinanceApiController::customerPayments', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(209, 'Finance', 'FinanceApiController', 'expenses', 'FinanceApiController::expenses', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(210, 'Finance', 'FinanceApiController', 'outstandings', 'FinanceApiController::outstandings', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(211, 'Finance', 'FinanceApiController', 'supplierPayments', 'FinanceApiController::supplierPayments', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(212, 'Inventory', 'InventoryApiController', 'applyProductRecall', 'InventoryApiController::applyProductRecall', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(213, 'Inventory', 'InventoryApiController', 'batch', 'InventoryApiController::batch', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(214, 'Inventory', 'InventoryApiController', 'batches', 'InventoryApiController::batches', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(215, 'Inventory', 'InventoryApiController', 'closeProductRecall', 'InventoryApiController::closeProductRecall', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(216, 'Inventory', 'InventoryApiController', 'createProductRecall', 'InventoryApiController::createProductRecall', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(217, 'Inventory', 'InventoryApiController', 'createStockOpname', 'InventoryApiController::createStockOpname', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(218, 'Inventory', 'InventoryApiController', 'fefo', 'InventoryApiController::fefo', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(219, 'Inventory', 'InventoryApiController', 'movements', 'InventoryApiController::movements', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(220, 'Inventory', 'InventoryApiController', 'opname', 'InventoryApiController::opname', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(221, 'Inventory', 'InventoryApiController', 'postGoodsReceipt', 'InventoryApiController::postGoodsReceipt', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(222, 'Inventory', 'InventoryApiController', 'postStockOpname', 'InventoryApiController::postStockOpname', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(223, 'Inventory', 'InventoryApiController', 'productRecall', 'InventoryApiController::productRecall', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(224, 'Inventory', 'InventoryApiController', 'productRecalls', 'InventoryApiController::productRecalls', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(225, 'Inventory', 'InventoryApiController', 'saveStockOpname', 'InventoryApiController::saveStockOpname', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(226, 'Inventory', 'InventoryApiController', 'stockOpnames', 'InventoryApiController::stockOpnames', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(227, 'Inventory', 'InventoryApiController', 'stockOverview', 'InventoryApiController::stockOverview', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(228, 'Logistic', 'DeliveryApiController', 'create', 'DeliveryApiController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(229, 'Logistic', 'DeliveryApiController', 'index', 'DeliveryApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(230, 'Logistic', 'DeliveryApiController', 'post', 'DeliveryApiController::post', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(231, 'Logistic', 'DeliveryApiController', 'show', 'DeliveryApiController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(232, 'Master', 'MasterController', 'index', 'MasterController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(233, 'Master', 'CategoryApiController', 'create', 'CategoryApiController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(234, 'Master', 'CategoryApiController', 'delete', 'CategoryApiController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(235, 'Master', 'CategoryApiController', 'edit', 'CategoryApiController::edit', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(236, 'Master', 'CategoryApiController', 'index', 'CategoryApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(237, 'Master', 'CategoryApiController', 'show', 'CategoryApiController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(242, 'Master', 'CategoryApiController', 'update', 'CategoryApiController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(243, 'Master', 'CategoryTypeApiController', 'index', 'CategoryTypeApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(244, 'Master', 'CustomerApiController', 'create', 'CustomerApiController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(245, 'Master', 'CustomerApiController', 'delete', 'CustomerApiController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(246, 'Master', 'CustomerApiController', 'index', 'CustomerApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(247, 'Master', 'CustomerApiController', 'show', 'CustomerApiController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(248, 'Master', 'CustomerApiController', 'update', 'CustomerApiController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(249, 'Master', 'CustomerApiPosController', 'index', 'CustomerApiPosController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(250, 'Master', 'CustomerApiPosController', 'show', 'CustomerApiPosController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(251, 'Master', 'DashboardApiController', 'cashFlow', 'DashboardApiController::cashFlow', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(252, 'Master', 'DashboardApiController', 'distribution', 'DashboardApiController::distribution', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(253, 'Master', 'DashboardApiController', 'expiringBatches', 'DashboardApiController::expiringBatches', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(254, 'Master', 'DashboardApiController', 'finance', 'DashboardApiController::finance', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(255, 'Master', 'DashboardApiController', 'index', 'DashboardApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(256, 'Master', 'DashboardApiController', 'outstanding', 'DashboardApiController::outstanding', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(257, 'Master', 'DashboardApiController', 'procurement', 'DashboardApiController::procurement', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(258, 'Master', 'DashboardApiController', 'returns', 'DashboardApiController::returns', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(259, 'Master', 'DashboardApiController', 'stock', 'DashboardApiController::stock', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(260, 'Master', 'DashboardApiController', 'topSelling', 'DashboardApiController::topSelling', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(261, 'Master', 'DoctorApiController', 'create', 'DoctorApiController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(262, 'Master', 'DoctorApiController', 'delete', 'DoctorApiController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(263, 'Master', 'DoctorApiController', 'index', 'DoctorApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(264, 'Master', 'DoctorApiController', 'show', 'DoctorApiController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(265, 'Master', 'DoctorApiController', 'update', 'DoctorApiController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(266, 'Master', 'DosageFormApiController', 'create', 'DosageFormApiController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(267, 'Master', 'DosageFormApiController', 'delete', 'DosageFormApiController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(268, 'Master', 'DosageFormApiController', 'edit', 'DosageFormApiController::edit', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(269, 'Master', 'DosageFormApiController', 'index', 'DosageFormApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(270, 'Master', 'DosageFormApiController', 'show', 'DosageFormApiController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(271, 'Master', 'DosageFormApiController', 'update', 'DosageFormApiController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13');
INSERT INTO `route_registry` (`id`, `module`, `controller`, `method`, `endpoint`, `url_route`, `namespace`, `is_discovered`, `is_routable`, `is_allowed`, `scan_status`, `last_scanned_at`, `created_at`, `updated_at`) VALUES
(272, 'Master', 'HomesController', 'create', 'HomesController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(273, 'Master', 'HomesController', 'delete', 'HomesController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(274, 'Master', 'HomesController', 'index', 'HomesController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(275, 'Master', 'HomesController', 'show', 'HomesController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(276, 'Master', 'HomesController', 'update', 'HomesController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(277, 'Master', 'PrintTemplatesController', 'create', 'PrintTemplatesController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(278, 'Master', 'PrintTemplatesController', 'delete', 'PrintTemplatesController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(279, 'Master', 'PrintTemplatesController', 'index', 'PrintTemplatesController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(280, 'Master', 'PrintTemplatesController', 'renderPdf', 'PrintTemplatesController::renderPdf', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(281, 'Master', 'PrintTemplatesController', 'show', 'PrintTemplatesController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(282, 'Master', 'PrintTemplatesController', 'update', 'PrintTemplatesController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(283, 'Master', 'ProductApiController', 'attributes', 'ProductApiController::attributes', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(284, 'Master', 'ProductApiController', 'create', 'ProductApiController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(285, 'Master', 'ProductApiController', 'delete', 'ProductApiController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(286, 'Master', 'ProductApiController', 'deleteImage', 'ProductApiController::deleteImage', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(287, 'Master', 'ProductApiController', 'generateSku', 'ProductApiController::generateSku', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(288, 'Master', 'ProductApiController', 'index', 'ProductApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(289, 'Master', 'ProductApiController', 'prices', 'ProductApiController::prices', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(290, 'Master', 'ProductApiController', 'purchaseUnits', 'ProductApiController::purchaseUnits', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(291, 'Master', 'ProductApiController', 'show', 'ProductApiController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(292, 'Master', 'ProductApiController', 'update', 'ProductApiController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(293, 'Master', 'ProductApiController', 'uploadImage', 'ProductApiController::uploadImage', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(294, 'Master', 'ProductApiPosController', 'index', 'ProductApiPosController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(295, 'Master', 'ProductApiPosController', 'productImage', 'ProductApiPosController::productImage', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(296, 'Master', 'ProductDetailApiController', 'create', 'ProductDetailApiController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(297, 'Master', 'ProductDetailApiController', 'delete', 'ProductDetailApiController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(298, 'Master', 'ProductDetailApiController', 'show', 'ProductDetailApiController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(299, 'Master', 'ProductDetailApiController', 'update', 'ProductDetailApiController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(300, 'Master', 'ProductOptionApiController', 'index', 'ProductOptionApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(301, 'Master', 'SupplierApiController', 'create', 'SupplierApiController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(302, 'Master', 'SupplierApiController', 'delete', 'SupplierApiController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(303, 'Master', 'SupplierApiController', 'index', 'SupplierApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(304, 'Master', 'SupplierApiController', 'show', 'SupplierApiController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(305, 'Master', 'SupplierApiController', 'update', 'SupplierApiController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(306, 'Master', 'UnitApiController', 'create', 'UnitApiController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(307, 'Master', 'UnitApiController', 'delete', 'UnitApiController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(308, 'Master', 'UnitApiController', 'index', 'UnitApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(309, 'Master', 'UnitApiController', 'show', 'UnitApiController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(310, 'Master', 'UnitApiController', 'update', 'UnitApiController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(311, 'Pharmacy', 'PharmacyController', 'index', 'PharmacyController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(312, 'Pharmacy', 'PharmacyApiController', 'cashFlow', 'PharmacyApiController::cashFlow', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(313, 'Pharmacy', 'PharmacyApiController', 'distribution', 'PharmacyApiController::distribution', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(314, 'Pharmacy', 'PharmacyApiController', 'expiringBatches', 'PharmacyApiController::expiringBatches', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(315, 'Pharmacy', 'PharmacyApiController', 'finance', 'PharmacyApiController::finance', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(316, 'Pharmacy', 'PharmacyApiController', 'index', 'PharmacyApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(317, 'Pharmacy', 'PharmacyApiController', 'outstanding', 'PharmacyApiController::outstanding', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(318, 'Pharmacy', 'PharmacyApiController', 'procurement', 'PharmacyApiController::procurement', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(319, 'Pharmacy', 'PharmacyApiController', 'returns', 'PharmacyApiController::returns', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(320, 'Pharmacy', 'PharmacyApiController', 'stock', 'PharmacyApiController::stock', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(321, 'Pharmacy', 'PharmacyApiController', 'topSelling', 'PharmacyApiController::topSelling', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(322, 'Pharmacy', 'ReportApiController', 'batchExpiry', 'ReportApiController::batchExpiry', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(323, 'Pharmacy', 'ReportApiController', 'stockCard', 'ReportApiController::stockCard', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(324, 'Pharmacy', 'ReportApiController', 'stockCardCsv', 'ReportApiController::stockCardCsv', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(325, 'Pharmacy', 'ReportApiController', 'stockCardExcel', 'ReportApiController::stockCardExcel', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(326, 'Pharmacy', 'ReportApiController', 'stockCardPdf', 'ReportApiController::stockCardPdf', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(327, 'Pharmacy', 'ReportApiController', 'stockSummary', 'ReportApiController::stockSummary', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(328, 'Pharmacy', 'ReportApiController', 'stockSummaryCsv', 'ReportApiController::stockSummaryCsv', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(329, 'Pharmacy', 'ReportApiController', 'stockSummaryExcel', 'ReportApiController::stockSummaryExcel', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(330, 'Pharmacy', 'ReportApiController', 'stockSummaryPdf', 'ReportApiController::stockSummaryPdf', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(331, 'Procurement', 'GoodsReceiptApiController', 'createGoodsReceipt', 'GoodsReceiptApiController::createGoodsReceipt', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(342, 'Procurement', 'GoodsReceiptApiController', 'index', 'GoodsReceiptApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(343, 'Procurement', 'GoodsReceiptApiController', 'postGoodsReceipt', 'GoodsReceiptApiController::postGoodsReceipt', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(344, 'Procurement', 'GoodsReceiptApiController', 'show', 'GoodsReceiptApiController::show', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(345, 'Procurement', 'PurchaseApiController', 'create', 'PurchaseApiController::create', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(346, 'Procurement', 'PurchaseApiController', 'delete', 'PurchaseApiController::delete', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(347, 'Procurement', 'PurchaseApiController', 'detail', 'PurchaseApiController::detail', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(348, 'Procurement', 'PurchaseApiController', 'index', 'PurchaseApiController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(349, 'Procurement', 'PurchaseApiController', 'update', 'PurchaseApiController::update', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(350, 'Rbac', 'PermissionSyncController', 'index', 'PermissionSyncController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(351, 'Rbac', 'PermissionSyncController', 'synchronize', 'PermissionSyncController::synchronize', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(352, 'Rbac', 'RbacController', 'index', 'RbacController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(353, 'Return', 'ReturnApiController', 'createPurchase', 'ReturnApiController::createPurchase', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(354, 'Return', 'ReturnApiController', 'createSales', 'ReturnApiController::createSales', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(355, 'Return', 'ReturnApiController', 'listPurchase', 'ReturnApiController::listPurchase', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(356, 'Return', 'ReturnApiController', 'listSales', 'ReturnApiController::listSales', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(357, 'Return', 'ReturnApiController', 'postPurchase', 'ReturnApiController::postPurchase', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(358, 'Return', 'ReturnApiController', 'postSales', 'ReturnApiController::postSales', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(359, 'Return', 'ReturnApiController', 'showPurchase', 'ReturnApiController::showPurchase', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(360, 'Return', 'ReturnApiController', 'showSales', 'ReturnApiController::showSales', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(361, 'Sales', 'SalesApiController', 'checkoutOld', 'SalesApiController::checkoutOld', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(362, 'Test', 'CobaController', 'index', 'CobaController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13'),
(363, 'Test', 'TestController', 'index', 'TestController::index', NULL, NULL, 1, 0, 0, 'new', NULL, '2026-11-28 03:56:13', '2026-11-28 03:56:13');

-- --------------------------------------------------------

--
-- Table structure for table `route_registry_menus`
--

CREATE TABLE `route_registry_menus` (
  `id` bigint UNSIGNED NOT NULL,
  `route_id` bigint UNSIGNED NOT NULL,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `route_registry_menus`
--

INSERT INTO `route_registry_menus` (`id`, `route_id`, `title`, `url`, `created_at`, `updated_at`) VALUES
(1, 15, 'preview', 'backend/email-templates', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(2, 13, 'Navigation', 'backend/navigation', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(3, 12, 'Settings', 'backend/settings', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(4, 42, 'Organization Memberships', 'core/organization-memberships', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(5, 48, 'Organizations', 'core/organizations', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(6, 54, 'Organization Units', 'core/organization-units', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(7, 34, 'edit', 'rbac/groups', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(8, 35, 'Groups', 'rbac/groups', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(9, 22, 'Permissions', 'rbac/permissions', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(10, 27, 'User Groups', 'rbac/user-groups', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(11, 30, 'User Permissions', 'rbac/user-permissions', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(12, 38, 'Users', 'rbac/users', '2026-10-27 01:10:49', '2026-10-27 01:10:49'),
(13, 1, 'Route Registry', 'route-registry', '2026-10-27 01:10:49', '2026-10-27 01:10:49');

-- --------------------------------------------------------

--
-- Table structure for table `route_registry_permissions`
--

CREATE TABLE `route_registry_permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `route_id` bigint UNSIGNED NOT NULL,
  `permission` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `route_registry_permissions`
--

INSERT INTO `route_registry_permissions` (`id`, `route_id`, `permission`, `created_at`, `updated_at`) VALUES
(13, 13, 'backend.navigation.view', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(14, 12, 'backend.settings.view', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(15, 4, 'routeregistry.apply', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(16, 5, 'routeregistry.getverbs', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(17, 1, 'routeregistry.view', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(18, 3, 'routeregistry.registered', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(19, 6, 'routeregistry.update', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(20, 2, 'routeregistry.scan', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(21, 9, 'routeregistry.syncauthpermissions', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(22, 10, 'routeregistry.syncnavigation', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(23, 8, 'routeregistry.syncpermissions', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(24, 7, 'routeregistry.update', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(25, 14, 'routeregistry.syncshieldpermissions', '2026-10-25 15:38:44', '2026-10-25 15:38:44'),
(26, 15, 'backend.emailtemplates.preview', '2026-10-25 15:50:16', '2026-10-25 15:50:16'),
(27, 16, 'routeregistry.previewshieldpermissions', '2026-10-25 15:52:11', '2026-10-25 15:52:11'),
(28, 17, 'rbac.permissions.create', '2026-10-25 16:28:02', '2026-10-25 16:28:02'),
(29, 18, 'rbac.permissions.delete', '2026-10-25 16:28:02', '2026-10-25 16:28:02'),
(30, 19, 'rbac.permissions.view', '2026-10-25 16:28:02', '2026-10-25 16:28:02'),
(31, 20, 'rbac.permissions.view', '2026-10-25 16:28:02', '2026-10-25 16:28:02'),
(32, 21, 'rbac.permissions.update', '2026-10-25 16:28:02', '2026-10-25 16:28:02'),
(33, 22, 'rbac.permissionspage.view', '2026-10-25 16:28:02', '2026-10-25 16:28:02'),
(34, 26, 'rbac.usergroups.view', '2026-10-26 17:58:00', '2026-10-26 17:58:00'),
(35, 27, 'rbac.usergroups.view', '2026-10-26 17:58:00', '2026-10-26 17:58:00'),
(36, 28, 'rbac.usergroups.update', '2026-10-26 17:58:00', '2026-10-26 17:58:00'),
(37, 29, 'rbac.usergroups.update', '2026-10-26 17:58:00', '2026-10-26 17:58:00'),
(38, 30, 'rbac.userpermissions.view', '2026-10-26 18:36:44', '2026-10-26 18:36:44'),
(39, 31, 'rbac.userpermissions.update', '2026-10-26 18:36:44', '2026-10-26 18:36:44'),
(40, 32, 'rbac.groups.create', '2026-10-26 18:49:07', '2026-10-26 18:49:07'),
(41, 33, 'rbac.groups.delete', '2026-10-26 18:49:07', '2026-10-26 18:49:07'),
(42, 34, 'rbac.groups.view', '2026-10-26 18:49:07', '2026-10-26 18:49:07'),
(43, 35, 'rbac.groups.view', '2026-10-26 18:49:07', '2026-10-26 18:49:07'),
(44, 36, 'rbac.groups.create', '2026-10-26 18:49:07', '2026-10-26 18:49:07'),
(45, 37, 'rbac.groups.update', '2026-10-26 18:49:07', '2026-10-26 18:49:07'),
(46, 38, 'rbac.users.view', '2026-10-26 18:49:07', '2026-10-26 18:49:07'),
(47, 39, 'rbac.users.view', '2026-10-26 19:02:59', '2026-10-26 19:02:59'),
(48, 40, 'rbac.users.update', '2026-10-26 19:06:24', '2026-10-26 19:06:24'),
(49, 41, 'core.organizationmembership.delete', '2026-10-26 19:40:30', '2026-10-26 19:40:30'),
(50, 42, 'core.organizationmembership.view', '2026-10-26 19:40:30', '2026-10-26 19:40:30'),
(51, 43, 'core.organizationmembership.update', '2026-10-26 19:40:30', '2026-10-26 19:40:30'),
(52, 44, 'core.view', '2026-10-26 19:56:17', '2026-10-26 19:56:17'),
(53, 45, 'core.organization.create', '2026-10-26 19:56:17', '2026-10-26 19:56:17'),
(54, 46, 'core.organization.deactivate', '2026-10-26 19:56:17', '2026-10-26 19:56:17'),
(55, 47, 'core.organization.view', '2026-10-26 19:56:17', '2026-10-26 19:56:17'),
(56, 48, 'core.organization.view', '2026-10-26 19:56:17', '2026-10-26 19:56:17'),
(57, 49, 'core.organization.create', '2026-10-26 19:56:17', '2026-10-26 19:56:17'),
(58, 50, 'core.organization.update', '2026-10-26 19:56:17', '2026-10-26 19:56:17'),
(59, 51, 'core.organizationunits.create', '2026-10-26 20:09:20', '2026-10-26 20:09:20'),
(60, 52, 'core.organizationunits.deactivate', '2026-10-26 20:09:20', '2026-10-26 20:09:20'),
(61, 53, 'core.organizationunits.view', '2026-10-26 20:09:20', '2026-10-26 20:09:20'),
(62, 54, 'core.organizationunits.view', '2026-10-26 20:09:20', '2026-10-26 20:09:20'),
(63, 55, 'core.organizationunits.parentoptions', '2026-10-26 20:09:20', '2026-10-26 20:09:20'),
(64, 56, 'core.organizationunits.create', '2026-10-26 20:09:20', '2026-10-26 20:09:20'),
(65, 57, 'core.organizationunits.update', '2026-10-26 20:09:20', '2026-10-26 20:09:20'),
(66, 63, 'backend.navigation.update', '2026-10-26 21:46:10', '2026-10-26 21:46:10'),
(67, 64, 'routeregistry.update', '2026-10-27 00:26:24', '2026-10-27 00:26:24'),
(68, 60, 'core.organizationmemberships.create', '2026-10-27 00:44:15', '2026-10-27 00:44:15'),
(69, 61, 'core.organizationmemberships.edit', '2026-10-27 00:44:24', '2026-10-27 00:44:24'),
(70, 58, 'core.organizationmemberships.unitoptions', '2026-10-27 00:44:40', '2026-10-27 00:44:40'),
(71, 62, 'core.organizationmemberships.update', '2026-10-27 00:44:51', '2026-10-27 00:44:51'),
(72, 59, 'core.organizationmemberships.useroptions', '2026-10-27 00:44:59', '2026-10-27 00:44:59'),
(73, 65, 'backend.navigation.syncmenupreview', '2026-10-27 00:47:45', '2026-10-27 00:47:45'),
(74, 66, 'backend.navigation.update', '2026-10-27 00:47:45', '2026-10-27 00:47:45'),
(75, 67, 'routeregistry.syncmenupreview', '2026-10-27 01:06:53', '2026-10-27 01:06:53'),
(76, 68, 'routeregistry.syncmenus', '2026-10-27 01:06:53', '2026-10-27 01:06:53'),
(77, 69, 'backend.navigation.delete', '2026-10-27 01:14:07', '2026-10-27 01:14:07'),
(78, 70, 'backend.navigation.view', '2026-10-27 01:14:07', '2026-10-27 01:14:07'),
(79, 71, 'backend.navigation.update', '2026-10-27 01:14:07', '2026-10-27 01:14:07'),
(80, 72, 'backend.navigation.update', '2026-10-27 01:14:07', '2026-10-27 01:14:07'),
(81, 73, 'routeregistry.previewnavigation', '2026-10-27 01:14:07', '2026-10-27 01:14:07'),
(82, 74, 'backend.view', '2026-10-27 05:59:36', '2026-10-27 05:59:36'),
(83, 76, 'auth.restrict.view', '2026-10-29 17:40:54', '2026-10-29 17:40:54'),
(84, 77, 'auth.restrict.login', '2026-10-29 17:40:54', '2026-10-29 17:40:54'),
(85, 78, 'auth.authtoken.changepassword', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(86, 79, 'auth.authtoken.delete', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(87, 80, 'auth.authtoken.devices', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(88, 81, 'auth.authtoken.generatetoken', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(89, 82, 'auth.authtoken.login', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(90, 83, 'auth.authtoken.logout', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(91, 84, 'auth.authtoken.logoutalldevices', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(92, 85, 'auth.authtoken.me', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(93, 86, 'auth.authtoken.register', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(94, 87, 'auth.authtoken.revokedevicebyid', '2026-10-29 23:04:00', '2026-10-29 23:04:00'),
(95, 88, 'backend.settings.view', '2026-10-30 15:29:09', '2026-10-30 15:29:09'),
(96, 89, 'backend.settings.addclass', '2026-10-30 16:08:59', '2026-10-30 16:08:59'),
(97, 90, 'backend.settings.update', '2026-10-30 16:08:59', '2026-10-30 16:08:59'),
(98, 91, 'backend.settings.delete', '2026-10-30 16:08:59', '2026-10-30 16:08:59'),
(99, 92, 'backend.settings.delete', '2026-10-30 16:08:59', '2026-10-30 16:08:59'),
(100, 75, 'auth.login', '2026-10-29 17:40:54', '2026-10-29 17:40:54'),
(101, 94, 'restrict.view', '2026-10-25 13:32:08', '2026-10-25 13:32:08'),
(106, 100, 'api.navigationapi.delete', '2026-11-02 01:06:07', '2026-11-02 01:06:07'),
(107, 101, 'api.navigationapi.view', '2026-11-02 01:06:07', '2026-11-02 01:06:07'),
(108, 102, 'api.navigationapi.view', '2026-11-02 01:06:07', '2026-11-02 01:06:07'),
(109, 103, 'api.navigationapi.update', '2026-11-02 01:06:07', '2026-11-02 01:06:07'),
(110, 104, 'api.navigationapi.update', '2026-11-02 01:06:07', '2026-11-02 01:06:07'),
(111, 105, 'api.navigationapi.syncmenupreview', '2026-11-02 01:06:07', '2026-11-02 01:06:07'),
(112, 106, 'api.navigationapi.update', '2026-11-02 01:06:07', '2026-11-02 01:06:07'),
(113, 107, 'api.navigationapi.update', '2026-11-02 01:06:07', '2026-11-02 01:06:07'),
(114, 108, 'api.settingapi.addclass', '2026-11-02 01:06:07', '2026-11-02 01:06:07'),
(115, 109, 'api.settingapi.update', '2026-11-02 01:06:24', '2026-11-02 01:06:24'),
(116, 110, 'api.settingapi.delete', '2026-11-02 01:06:24', '2026-11-02 01:06:24'),
(117, 111, 'api.settingapi.view', '2026-11-02 01:06:24', '2026-11-02 01:06:24'),
(118, 109, 'backend.settingapi.bulksave', '2026-11-02 02:05:28', '2026-11-02 02:05:28'),
(119, 104, 'backend.navigationapi.create', '2026-11-02 03:53:58', '2026-11-02 03:53:58'),
(120, 112, 'auth.logout', '2026-11-02 05:01:22', '2026-11-02 05:01:22'),
(121, 123, 'pharmacy.salesapi.cancel', '2026-11-14 16:36:24', '2026-11-14 16:36:24'),
(122, 124, 'pharmacy.salesapi.checkout', '2026-11-14 16:36:24', '2026-11-14 16:36:24'),
(123, 125, 'pharmacy.salesapi.create', '2026-11-14 16:36:24', '2026-11-14 16:36:24'),
(124, 126, 'pharmacy.salesapi.hold', '2026-11-14 16:36:24', '2026-11-14 16:36:24'),
(125, 127, 'pharmacy.salesapi.view', '2026-11-14 16:36:24', '2026-11-14 16:36:24'),
(126, 128, 'pharmacy.salesapi.post', '2026-11-14 16:36:24', '2026-11-14 16:36:24'),
(127, 129, 'pharmacy.salesapi.resume', '2026-11-14 16:36:24', '2026-11-14 16:36:24'),
(128, 130, 'pharmacy.salesapi.view', '2026-11-14 16:36:24', '2026-11-14 16:36:24'),
(129, 131, 'routeregistry.routeregistryapi.previewnavigation', '2026-11-18 02:02:22', '2026-11-18 02:02:22'),
(130, 132, 'routeregistry.routeregistryapi.previewshieldpermissions', '2026-11-18 02:02:22', '2026-11-18 02:02:22'),
(131, 133, 'routeregistry.routeregistryapi.registerednopaginate', '2026-11-18 02:02:22', '2026-11-18 02:02:22'),
(132, 134, 'routeregistry.routeregistryapi.syncauthpermissions', '2026-11-18 02:02:22', '2026-11-18 02:02:22'),
(133, 135, 'routeregistry.routeregistryapi.syncmenupreview', '2026-11-18 02:02:22', '2026-11-18 02:02:22'),
(134, 136, 'routeregistry.routeregistryapi.syncmenus', '2026-11-18 02:02:32', '2026-11-18 02:02:32'),
(135, 137, 'routeregistry.routeregistryapi.syncnavigation', '2026-11-18 02:02:32', '2026-11-18 02:02:32'),
(136, 138, 'routeregistry.routeregistryapi.syncpermissions', '2026-11-18 02:02:32', '2026-11-18 02:02:32'),
(137, 139, 'routeregistry.routeregistryapi.syncshieldpermissions', '2026-11-18 02:02:32', '2026-11-18 02:02:32'),
(138, 140, 'routeregistry.routeregistryapi.update', '2026-11-18 02:02:32', '2026-11-18 02:02:32'),
(139, 141, 'routeregistry.registerednopaginate', '2026-11-18 02:02:43', '2026-11-18 02:02:43');

-- --------------------------------------------------------

--
-- Table structure for table `route_registry_verbs`
--

CREATE TABLE `route_registry_verbs` (
  `id` bigint UNSIGNED NOT NULL,
  `route_id` bigint UNSIGNED NOT NULL,
  `http_verb` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `route_registry_verbs`
--

INSERT INTO `route_registry_verbs` (`id`, `route_id`, `http_verb`, `created_at`, `updated_at`) VALUES
(2, 2, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(3, 2, 'POST', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(4, 3, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(5, 3, 'POST', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(8, 6, 'POST', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(9, 8, 'POST', '2026-10-25 04:01:51', '2026-10-25 04:01:51'),
(12, 1, 'GET', '2026-10-25 04:04:33', '2026-10-25 04:04:33'),
(13, 1, 'POST', '2026-10-25 04:04:33', '2026-10-25 04:04:33'),
(17, 7, 'PATCH', '2026-10-25 04:26:27', '2026-10-25 04:26:27'),
(18, 4, 'GET', '2026-10-25 08:34:29', '2026-10-25 08:34:29'),
(19, 4, 'POST', '2026-10-25 08:34:29', '2026-10-25 08:34:29'),
(20, 5, 'GET', '2026-10-25 08:35:54', '2026-10-25 08:35:54'),
(21, 13, 'GET', '2026-10-25 09:22:30', '2026-10-25 09:22:30'),
(22, 12, 'GET', '2026-10-25 09:22:38', '2026-10-25 09:22:38'),
(23, 14, 'POST', '2026-10-25 15:39:03', '2026-10-25 15:39:03'),
(26, 16, 'GET', '2026-10-25 15:52:32', '2026-10-25 15:52:32'),
(27, 23, 'GET', '2026-10-25 15:52:32', '2026-10-25 15:52:32'),
(29, 22, 'GET', '2026-10-25 16:47:15', '2026-10-25 16:47:15'),
(30, 19, 'GET', '2026-10-25 16:56:58', '2026-10-25 16:56:58'),
(31, 19, 'POST', '2026-10-25 16:56:58', '2026-10-25 16:56:58'),
(32, 17, 'POST', '2026-10-25 16:57:21', '2026-10-25 16:57:21'),
(33, 20, 'GET', '2026-10-25 16:57:35', '2026-10-25 16:57:35'),
(34, 21, 'PUT', '2026-10-25 16:57:47', '2026-10-25 16:57:47'),
(35, 18, 'DELETE', '2026-10-25 18:21:10', '2026-10-25 18:21:10'),
(36, 24, 'GET', '2026-10-25 16:56:58', '2026-10-25 16:56:58'),
(37, 25, 'POST', '2026-10-25 16:57:21', '2026-10-25 16:57:21'),
(38, 26, 'GET', '2026-10-26 17:59:02', '2026-10-26 17:59:02'),
(39, 27, 'GET', '2026-10-26 17:59:15', '2026-10-26 17:59:15'),
(40, 28, 'POST', '2026-10-26 18:21:48', '2026-10-26 18:21:48'),
(41, 30, 'GET', '2026-10-26 18:37:05', '2026-10-26 18:37:05'),
(42, 31, 'POST', '2026-10-26 18:37:13', '2026-10-26 18:37:13'),
(44, 34, 'GET', '2026-10-26 18:49:32', '2026-10-26 18:49:32'),
(45, 35, 'GET', '2026-10-26 18:49:39', '2026-10-26 18:49:39'),
(46, 37, 'POST', '2026-10-26 18:49:52', '2026-10-26 18:49:52'),
(47, 36, 'POST', '2026-10-26 18:50:03', '2026-10-26 18:50:03'),
(48, 38, 'GET', '2026-10-26 18:50:09', '2026-10-26 18:50:09'),
(49, 33, 'POST', '2026-10-26 18:50:38', '2026-10-26 18:50:38'),
(50, 33, 'DELETE', '2026-10-26 18:50:38', '2026-10-26 18:50:38'),
(51, 32, 'POST', '2026-10-26 18:50:58', '2026-10-26 18:50:58'),
(52, 39, 'GET', '2026-10-26 19:03:11', '2026-10-26 19:03:11'),
(54, 40, 'GET', '2026-10-26 19:07:39', '2026-10-26 19:07:39'),
(55, 40, 'POST', '2026-10-26 19:07:39', '2026-10-26 19:07:39'),
(56, 42, 'GET', '2026-10-26 19:41:03', '2026-10-26 19:41:03'),
(57, 41, 'POST', '2026-10-26 19:41:11', '2026-10-26 19:41:11'),
(58, 43, 'POST', '2026-10-26 19:41:19', '2026-10-26 19:41:19'),
(59, 45, 'GET', '2026-10-26 19:57:29', '2026-10-26 19:57:29'),
(60, 46, 'POST', '2026-10-26 19:57:46', '2026-10-26 19:57:46'),
(61, 47, 'GET', '2026-10-26 19:57:54', '2026-10-26 19:57:54'),
(62, 48, 'GET', '2026-10-26 19:58:01', '2026-10-26 19:58:01'),
(63, 49, 'POST', '2026-10-26 19:58:11', '2026-10-26 19:58:11'),
(64, 50, 'POST', '2026-10-26 19:58:21', '2026-10-26 19:58:21'),
(66, 52, 'POST', '2026-10-26 20:10:00', '2026-10-26 20:10:00'),
(67, 53, 'GET', '2026-10-26 20:10:06', '2026-10-26 20:10:06'),
(68, 54, 'GET', '2026-10-26 20:10:15', '2026-10-26 20:10:15'),
(69, 55, 'GET', '2026-10-26 20:10:22', '2026-10-26 20:10:22'),
(70, 55, 'POST', '2026-10-26 20:10:22', '2026-10-26 20:10:22'),
(71, 56, 'POST', '2026-10-26 20:10:28', '2026-10-26 20:10:28'),
(72, 57, 'POST', '2026-10-26 20:10:41', '2026-10-26 20:10:41'),
(73, 51, 'GET', '2026-10-26 20:11:17', '2026-10-26 20:11:17'),
(74, 51, 'POST', '2026-10-26 20:11:17', '2026-10-26 20:11:17'),
(75, 58, 'GET', '2026-10-26 20:45:08', '2026-10-26 20:45:08'),
(76, 59, 'GET', '2026-10-26 20:45:19', '2026-10-26 20:45:19'),
(77, 60, 'GET', '2026-10-26 20:52:13', '2026-10-26 20:52:13'),
(78, 60, 'POST', '2026-10-26 20:52:13', '2026-10-26 20:52:13'),
(79, 61, 'GET', '2026-10-26 20:52:13', '2026-10-26 20:52:13'),
(80, 62, 'POST', '2026-10-26 20:52:13', '2026-10-26 20:52:13'),
(81, 63, 'POST', '2026-10-26 21:46:27', '2026-10-26 21:46:27'),
(97, 15, 'GET', '2026-10-26 23:24:47', '2026-10-26 23:24:47'),
(98, 15, 'POST', '2026-10-26 23:24:47', '2026-10-26 23:24:47'),
(99, 44, 'GET', '2026-10-26 23:24:58', '2026-10-26 23:24:58'),
(100, 64, 'POST', '2026-10-25 16:57:35', '2026-10-25 16:57:35'),
(101, 65, 'POST', '2026-10-27 00:48:04', '2026-10-27 00:48:04'),
(102, 66, 'POST', '2026-10-27 00:48:06', '2026-10-27 00:48:06'),
(103, 67, 'GET', '2026-10-25 03:41:28', '2026-10-27 01:09:34'),
(104, 68, 'POST', '2026-10-25 16:57:21', '2026-10-25 16:57:21'),
(105, 72, 'POST', '2026-10-27 01:14:27', '2026-10-27 01:14:27'),
(107, 70, 'GET', '2026-10-27 02:51:34', '2026-10-27 02:51:34'),
(108, 71, 'POST', '2026-10-27 02:51:46', '2026-10-27 02:51:46'),
(110, 6, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(112, 74, 'GET', '2026-10-28 22:07:01', '2026-10-28 22:07:01'),
(113, 74, 'POST', '2026-10-28 22:07:01', '2026-10-28 22:07:01'),
(116, 69, 'POST', '2026-10-28 22:48:35', '2026-10-28 22:48:35'),
(117, 75, 'POST', '2026-10-25 16:57:21', '2026-10-25 16:57:21'),
(118, 75, 'GET', '2026-10-25 16:57:21', '2026-10-25 16:57:21'),
(119, 76, 'GET', '2026-10-29 17:41:14', '2026-10-29 17:41:14'),
(120, 77, 'POST', '2026-10-29 18:52:12', '2026-10-29 18:52:12'),
(121, 82, 'POST', '2026-10-29 23:07:17', '2026-10-29 23:07:17'),
(122, 85, 'GET', '2026-10-30 02:09:25', '2026-10-30 02:09:25'),
(123, 81, 'GET', '2026-10-30 02:34:28', '2026-10-30 02:34:28'),
(124, 88, 'GET', '2026-10-30 15:30:21', '2026-10-30 15:30:21'),
(128, 90, 'PUT', '2026-10-30 16:10:30', '2026-10-30 16:10:30'),
(129, 93, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(130, 77, 'GET', '2026-10-25 08:34:29', '2026-10-25 08:34:29'),
(131, 94, 'GET', '2026-10-25 08:34:29', '2026-10-25 08:34:29'),
(133, 95, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(134, 102, 'GET', '2026-11-02 01:07:07', '2026-11-02 01:07:07'),
(135, 107, 'POST', '2026-11-02 01:07:13', '2026-11-02 01:07:13'),
(137, 109, 'PUT', '2026-11-02 02:07:17', '2026-11-02 02:07:17'),
(140, 105, 'GET', '2026-11-02 03:46:16', '2026-11-02 03:46:16'),
(141, 105, 'POST', '2026-11-02 03:46:16', '2026-11-02 03:46:16'),
(142, 104, 'POST', '2026-11-02 03:53:41', '2026-11-02 03:53:41'),
(144, 112, 'POST', '2026-11-02 05:01:29', '2026-11-02 05:01:29'),
(145, 113, 'POST', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(146, 114, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(147, 115, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(148, 117, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(149, 118, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(150, 118, 'POST', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(151, 119, 'GET', '2026-10-25 03:41:28', '2026-11-12 03:02:58'),
(152, 120, 'GET', '2026-10-25 03:41:28', '2026-11-12 03:02:58'),
(153, 121, 'POST', '2026-10-25 03:41:28', '2026-11-12 03:02:58'),
(154, 122, 'PATCH', '2026-10-25 03:41:28', '2026-11-12 03:04:35'),
(155, 93, 'POST', '2026-10-26 23:24:47', '2026-10-26 23:24:47'),
(157, 127, 'GET', '2026-11-14 16:36:45', '2026-11-14 16:36:45'),
(158, 126, 'GET', '2026-11-14 16:38:26', '2026-11-14 16:38:26'),
(159, 116, 'GET', '2026-11-18 01:59:34', '2026-11-18 01:59:34'),
(160, 111, 'GET', '2026-11-27 17:38:13', '2026-11-27 17:38:13'),
(161, 111, 'POST', '2026-11-27 17:38:13', '2026-11-27 17:38:13'),
(162, 180, 'GET', '2026-10-25 04:04:33', '2026-10-25 04:04:33'),
(163, 183, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(164, 185, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(166, 185, 'POST', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(167, 186, 'GET', '2026-10-25 03:41:28', '2026-10-25 03:41:28'),
(168, 62, 'PUT', '2026-10-26 20:52:13', '2026-11-28 07:07:15'),
(169, 62, 'PATCH', '2026-10-26 20:52:13', '2026-11-28 07:07:15');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `timestamp` int UNSIGNED NOT NULL DEFAULT '0',
  `data` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `ip_address`, `timestamp`, `data`) VALUES
('ci_session:016e1989165b51d2ec555809f5a6f74f', '127.0.0.1', 4294967295, 0x5f5f63695f6c6173745f726567656e65726174657c693a313739363136353034343b637372665f746f6b656e5f6e616d657c733a33323a223536363061323962306332393964653633326131363933333661633862636363223b5f63695f70726576696f75735f75726c7c733a32393a2268747470733a2f2f63616b72612e746573742f617574682f6c6f67696e223b),
('ci_session:0434c5d2aadf4d0197d69afc42e88707', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223837373532396563646136323061326566363961616435653431633731313231223b5f5f63695f6c6173745f726567656e65726174657c693a313739363139353530333b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:08dc3b149b5448022554c6b660214c92', '127.0.0.1', 4294967295, 0x5f5f63695f6c6173745f726567656e65726174657c693a313739363136353034333b637372665f746f6b656e5f6e616d657c733a33323a223832323863653430346630313237313930623965383832396237393166333432223b6265666f72654c6f67696e55726c7c733a37363a2268747470733a2f2f63616b72612e746573742f75706c6f6164732f70726f64756374732f74656d702f313739363136353034335f65323337656563383939663561636334386461622e6a7067223b5f5f63695f766172737c613a313a7b733a31343a226265666f72654c6f67696e55726c223b693a313739363136353334333b7d),
('ci_session:2e918e851ab5452582820e64f7aed079', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223935666331376333323030613363646563343231356334333639323861306132223b5f5f63695f6c6173745f726567656e65726174657c693a313739363032343537373b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:371b828e0039808878a0fbb89be93470', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223963343836316535623930313531633363663766313933633762346238383530223b),
('ci_session:3a65d9462a0b6b4b1b9aff67f32a762c', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226138623464343363353964303065613434316232356133323236336335306362223b5f5f63695f6c6173745f726567656e65726174657c693a313739353937343533333b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:3d429c36fdfc6f13998f08d6b65ad51d', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226436373230616433613539613933616665353865356537633439393936366136223b),
('ci_session:425d5932aaff7ed3ebc605da96e076b5', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223034323338306434366339653364383235663431643936303838343732616431223b5f5f63695f6c6173745f726567656e65726174657c693a313739363039363635363b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:42c3c23e771e2e5e71981d9d9f29771c', '127.0.0.1', 4294967295, 0x5f5f63695f6c6173745f726567656e65726174657c693a313739363136353031323b637372665f746f6b656e5f6e616d657c733a33323a223063656562303538313331363834303666353265366239633464626463646331223b6265666f72654c6f67696e55726c7c733a37363a2268747470733a2f2f63616b72612e746573742f75706c6f6164732f70726f64756374732f74656d702f313739363136353031325f32353331663932613433623134613538646461332e6a7067223b5f5f63695f766172737c613a313a7b733a31343a226265666f72654c6f67696e55726c223b693a313739363136353331323b7d),
('ci_session:445d6f934bb05f523c74f191d39e22ea', '127.0.0.1', 4294967295, 0x5f5f63695f6c6173745f726567656e65726174657c693a313739363032343133393b637372665f746f6b656e5f6e616d657c733a33323a223131643563656334336630343938366237346636326362646464326230646364223b5f63695f70726576696f75735f75726c7c733a31393a2268747470733a2f2f63616b72612e746573742f223b),
('ci_session:49cc78f0f3eff4dba6c8e21be0c269f5', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226235633938636361643034653530653864393764663461663337343132613233223b5f5f63695f6c6173745f726567656e65726174657c693a313739363131323939383b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:6339e76128ca6e6dc7603d7b1e749cce', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226337356234353039346464666638326664303264356138643562373264623235223b5f5f63695f6c6173745f726567656e65726174657c693a313739363231373837313b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:64c11b62d5113aa05d52d3f0db48b6ab', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223034323338306434366339653364383235663431643936303838343732616431223b5f5f63695f6c6173745f726567656e65726174657c693a313739363039363635363b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:6573c1545f1cd6a29dfbedc96686d53e', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223734306164303136383631353062336639323464363832343831613965656138223b),
('ci_session:782c2609bb829cbfe5ece835b5dcfd7b', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223766623436616535376536616238313830333637396430623836633264356230223b),
('ci_session:7a787f1d451aa5f736e9dd83c807ab99', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226537616536633562616438613762386662396565636230666638343663333562223b5f5f63695f6c6173745f726567656e65726174657c693a313739353934313735363b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:8291037e2bfdbae9a6edad41170ad967', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223138346430646633313634616536653837656363343536663539636463396163223b),
('ci_session:881b5bafa28897f252205f432d33d69c', '127.0.0.1', 4294967295, 0x5f5f63695f6c6173745f726567656e65726174657c693a313739363135363536333b637372665f746f6b656e5f6e616d657c733a33323a223361656339306331356632376239386134616536383765646435383838623738223b5f63695f70726576696f75735f75726c7c733a31393a2268747470733a2f2f63616b72612e746573742f223b),
('ci_session:9b32f7f851f457d80eefd82b1bef4626', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226138623464343363353964303065613434316232356133323236336335306362223b5f5f63695f6c6173745f726567656e65726174657c693a313739353936373636373b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:a2ffdd8d74ba189c589f0d30466261b5', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226133393133363931646162613730373763373732353466346539366661666332223b),
('ci_session:a5aa83fe4e611acd04767c75ce65a2fd', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226230326537306439346630616231323339336266366535383262396238646335223b5f5f63695f6c6173745f726567656e65726174657c693a313739363135363036393b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:a8ae7d1b0f896539518a8a8c499ee1fe', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223566373763623036613136633335376138323331323633336639623962643433223b5f5f63695f6c6173745f726567656e65726174657c693a313739353932353837353b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:b7ea083cec90d58de7b12a8bd731ba09', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226138623464343363353964303065613434316232356133323236336335306362223b5f5f63695f6c6173745f726567656e65726174657c693a313739353937343533333b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:cbabd722c4023127061bfdbebee1e264', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223763393931653761363965646531656665313432393931663066313633363838223b),
('ci_session:d12c62bb42d2c81356192f49f9f2076c', '127.0.0.1', 4294967295, 0x5f5f63695f6c6173745f726567656e65726174657c693a313739363136353031333b637372665f746f6b656e5f6e616d657c733a33323a226434383661396166613163636132613164306333353533616234353937646334223b5f63695f70726576696f75735f75726c7c733a32393a2268747470733a2f2f63616b72612e746573742f617574682f6c6f67696e223b),
('ci_session:ddbbcedb124c47109257b3236aa8a6c6', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223837373532396563646136323061326566363961616435653431633731313231223b5f5f63695f6c6173745f726567656e65726174657c693a313739363139353530333b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:e791e348f55af87887d819179f20ded5', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226235633938636361643034653530653864393764663461663337343132613233223b5f5f63695f6c6173745f726567656e65726174657c693a313739363131323939383b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:ec282f083b375ba17c33cf8b5f535f92', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226434643039656232353465623764313032633266636663303839356532323438223b),
('ci_session:ec83772ccd28ac3da3d229acaa28f62d', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223134396563363130396566343536316661313766343030393937363665613738223b5f5f63695f6c6173745f726567656e65726174657c693a313739363132373132343b757365727c613a313a7b733a323a226964223b693a313b7d6f7267616e697a6174696f6e5f636f6e746578747c613a343a7b733a373a22757365725f6964223b693a313b733a31353a226f7267616e697a6174696f6e5f6964223b693a323b733a31333a226d656d626572736869705f6964223b693a323b733a373a22756e69745f6964223b693a333b7d),
('ci_session:fd1ccc4fc88536eab6b4657a5e1fc832', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a226266663036373432363163363334366436663931386637373334313933666662223b),
('ci_session:fd21cb62ddf50c71e91b2f404f9b46a2', '127.0.0.1', 4294967295, 0x637372665f746f6b656e5f6e616d657c733a33323a223734663633303935633435623564396263643836646162326565643065333261223b);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int NOT NULL,
  `class` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `type` varchar(31) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'string',
  `context` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `class`, `key`, `value`, `type`, `context`, `created_at`, `updated_at`) VALUES
(1, 'Config\\App', 'siteName', 'Setting', 'string', NULL, '2026-10-22 17:09:21', '2026-11-27 01:08:52'),
(2, 'Site', 'siteName', 'Cakra', 'string', NULL, '2026-10-22 17:50:56', '2026-11-27 01:08:52'),
(3, 'Site', 'title', '1', 'boolean', NULL, '2026-10-22 18:18:23', '2026-11-19 01:54:28'),
(4, 'Site', 'SubTilte', '1', 'boolean', NULL, '2026-10-22 19:01:30', '2026-11-19 01:54:28'),
(5, 'Config\\App', 'siteApp', 'Hello Worlds 28991', 'string', NULL, '2026-10-22 19:11:27', '2026-11-19 01:31:25'),
(6, 'Company', 'name', 'Cakra Nata', 'string', NULL, '2026-10-22 19:30:32', '2026-10-22 19:30:32'),
(7, 'Site', 'label', 'ya ya ya ya 989777', 'string', NULL, '2026-10-22 19:30:58', '2026-11-19 01:54:28'),
(8, 'Core', 'httpVerbs', '0', 'boolean', NULL, '2026-10-22 19:42:58', '2026-11-28 07:37:06'),
(9, 'Core', 'checkAccess', '0', 'boolean', NULL, '2026-10-22 19:43:13', '2026-11-28 07:37:06'),
(10, 'Config\\App', 'siteNameX', 'Cakra Admin', 'string', NULL, '2026-10-22 19:46:13', '2026-11-19 01:31:25'),
(11, 'Theme', 'layout', 'horizontal', 'string', NULL, '2026-10-23 22:08:01', '2026-10-23 22:08:01'),
(12, 'Theme', 'sidebar', 'full', 'string', NULL, '2026-10-23 22:08:01', '2026-10-23 22:08:01'),
(13, 'Theme', 'boxed', '0', 'boolean', NULL, '2026-10-23 22:08:01', '2026-10-23 22:08:01'),
(14, 'Theme', 'color', 'Blue_Theme', 'string', NULL, '2026-10-23 22:08:01', '2026-10-23 22:08:01'),
(15, 'Theme', 'cardBorder', '1', 'boolean', NULL, '2026-10-23 22:08:01', '2026-10-23 22:08:01'),
(16, 'Config\\App', 'httpVerb', 'GET,POST,PUT,PATCH,DELETE', 'string', NULL, '2026-10-22 17:09:21', '2026-11-19 01:31:25'),
(17, 'Config\\App', 'cacheTheme', '1', 'boolean', NULL, '2026-10-22 19:11:27', '2026-11-19 01:31:25'),
(18, 'Config\\App', 'cacheRouter', '1', 'boolean', NULL, '2026-10-22 19:11:27', '2026-11-19 01:31:25'),
(19, 'Integration', 'googleClientId', '', 'string', NULL, '2026-10-22 19:11:27', '2026-11-05 12:00:56'),
(20, 'Integration', 'googleClientSecret', '', 'string', NULL, '2026-11-05 12:00:24', '2026-11-05 12:00:56'),
(21, 'Integration', 'googleApiKey', '', 'string', NULL, '2026-11-05 12:00:56', '2026-11-05 12:00:56'),
(22, 'Integration', 'facebookAppId', '', 'string', NULL, '2026-11-05 12:00:56', '2026-11-05 12:00:56'),
(23, 'Integration', 'facebookAppSecret', '', 'string', NULL, '2026-11-05 12:00:56', '2026-11-05 12:00:56'),
(24, 'Config\\App', 'prealoader', '', 'string', NULL, '2026-11-05 12:02:02', '2026-11-19 01:31:25'),
(25, 'Config\\App', 'favicon', '', 'string', NULL, '2026-11-05 12:03:52', '2026-11-19 01:31:25'),
(26, 'Config\\App', 'logo', '', 'string', NULL, '2026-11-05 12:14:29', '2026-11-19 01:31:25'),
(27, 'Config\\Email', 'from', '', 'string', NULL, '2026-11-05 12:14:29', '2026-11-05 12:14:29'),
(28, 'Config\\Email', 'name', '', 'string', NULL, '2026-11-05 12:42:49', '2026-11-05 12:49:01'),
(29, 'Config\\Email', 'protocol', '', 'string', NULL, '2026-11-05 12:43:03', '2026-11-05 12:49:01'),
(30, 'Config\\Email', 'host', '', 'string', NULL, '2026-11-05 12:49:01', '2026-11-05 12:49:01'),
(31, 'Config\\Email', 'user', '', 'string', NULL, '2026-11-05 12:49:01', '2026-11-05 12:49:01'),
(32, 'Config\\Email', 'pass', '', 'string', NULL, '2026-11-05 12:49:01', '2026-11-05 12:49:01'),
(33, 'Config\\Email', 'port', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(34, 'Config\\Email', 'SmtpCrypto', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(35, 'Config\\Email', 'type', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(36, 'Config\\Email', 'charset', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(37, 'Config\\Email', 'timeout', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(38, 'Config\\Email', 'SmptKeepAlive', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(39, 'Config\\Email', 'userAgent', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(40, 'Config\\Email', 'mailPath', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(41, 'Config\\Email', 'smtpHost', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(42, 'Config\\Email', 'smtpUser', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(43, 'Config\\Email', 'smtpPass', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(44, 'Config\\Email', 'smtpPort', '', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(45, 'Config\\Setting', 'Finance', 'Cash-', 'string', NULL, '2026-11-05 12:53:44', '2026-11-05 12:53:44'),
(46, 'Site', 'siteNameShort', 'CN', 'string', NULL, '2026-11-19 01:53:37', '2026-11-19 01:54:28'),
(47, 'Site', 'siteNameSub', 'ACN Enterprise', 'string', NULL, '2026-11-19 01:54:14', '2026-11-19 01:54:28'),
(48, 'Setting', 'Finance', '', 'string', NULL, '2026-11-19 01:59:18', '2026-11-19 02:00:10'),
(49, 'Setting', 'Chat', '0', 'boolean', NULL, '2026-11-19 01:59:18', '2026-11-19 02:00:10');

-- --------------------------------------------------------

--
-- Table structure for table `storage_files`
--

CREATE TABLE `storage_files` (
  `id` bigint UNSIGNED NOT NULL,
  `disk` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `storage_key` varchar(512) COLLATE utf8mb4_general_ci NOT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `mime_type` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `extension` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `size` bigint UNSIGNED NOT NULL,
  `checksum` char(64) COLLATE utf8mb4_general_ci NOT NULL,
  `organization_id` bigint UNSIGNED DEFAULT NULL,
  `uploaded_by` int UNSIGNED DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `storage_file_relations`
--

CREATE TABLE `storage_file_relations` (
  `id` bigint UNSIGNED NOT NULL,
  `file_id` bigint UNSIGNED NOT NULL,
  `module` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `entity_type` varchar(80) COLLATE utf8mb4_general_ci NOT NULL,
  `entity_id` varchar(191) COLLATE utf8mb4_general_ci NOT NULL,
  `purpose` varchar(50) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'attachment',
  `created_by` int UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `is_active` tinyint GENERATED ALWAYS AS (if((`deleted_at` is null),1,NULL)) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_email_templates`
--

CREATE TABLE `tbl_email_templates` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'system',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'email',
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `body_html` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `body_text` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `variables` json DEFAULT NULL,
  `from_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `from_email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply_to` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version` int UNSIGNED NOT NULL DEFAULT '1',
  `is_system` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tbl_email_templates`
--

INSERT INTO `tbl_email_templates` (`id`, `code`, `name`, `category`, `description`, `channel`, `subject`, `body_html`, `body_text`, `variables`, `from_name`, `from_email`, `reply_to`, `version`, `is_system`, `is_active`, `created_at`, `updated_at`, `created_by`, `updated_by`) VALUES
(1, 'test_email', 'Pengujian Email ACN ERPs', 'system', 'Template untuk menguji pengiriman email SMTP.', 'email', 'Pengujian Email ACN ERP', '<!DOCTYPE html>\r\n<html lang=\"id\">\r\n<head>\r\n    <meta charset=\"UTF-8\">\r\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\r\n    <title>Pengujian Email ACN ERP</title>\r\n</head>\r\n<body style=\"margin:0;padding:24px;background-color:#f4f6f9;font-family:Arial,sans-serif;color:#333;\">\r\n    <div style=\"max-width:600px;margin:0 auto;background:#ffffff;border:1px solid #e5e7eb;border-radius:8px;overflow:hidden;\">\r\n        <div style=\"padding:24px;background:#17365d;color:#ffffff;\">\r\n            <h2 style=\"margin:0;font-size:22px;\">ACN ERP</h2>\r\n            <p style=\"margin:8px 0 0;\">Pengujian Sistem Email</p>\r\n        </div>\r\n        <div style=\"padding:24px;line-height:1.7;\">\r\n            <p>Halo {{recipient_name}},</p>\r\n            <p>Ini adalah email pengujian dari sistem <strong>ACN ERP</strong>.</p>\r\n            <p>Jika Anda menerima pesan ini, konfigurasi SMTP dan proses pengiriman email berhasil.</p>\r\n            <p><strong>Waktu pengiriman:</strong> {{sent_at}}</p>\r\n            <p>Pesan ini dikirim secara otomatis untuk keperluan pengujian. Anda tidak perlu membalas email ini.</p>\r\n        </div>\r\n        <div style=\"padding:16px 24px;background:#f8fafc;border-top:1px solid #e5e7eb;font-size:12px;color:#64748b;\">\r\n            &copy; ACN ERP — Integrated Commodity Ecosystem\r\n        </div>\r\n    </div>\r\n</body>\r\n</html>', 'Halo {{recipient_name}},\r\n\r\nIni adalah email pengujian dari sistem ACN ERP.\r\n\r\nJika Anda menerima pesan ini, konfigurasi SMTP dan proses pengiriman email berhasil.\r\n\r\nWaktu pengiriman: {{sent_at}}\r\n\r\nPesan ini dikirim secara otomatis untuk keperluan pengujian. Anda tidak perlu membalas email ini.\r\n\r\nACN ERP - Integrated Commodity Ecosystem', '[\"recipient_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, '2026-10-19 03:49:08', '2026-10-19 04:10:32', NULL, 1),
(2, 'account_activation', 'Aktivasi Akun', 'auth', 'Instruksi aktivasi akun pengguna baru.', 'email', 'Aktivasi akun {{app_name}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Aktivasi Akun</h2><p>Halo {{recipient_name}},</p><p>Akun Anda telah disiapkan. Silakan aktifkan akun untuk mulai menggunakan {{app_name}}.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{action_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">{{action_label}}</a></p><p>Tautan berlaku sampai {{expires_at}}.</p><p>Jika Anda tidak meminta akun ini, abaikan email ini.</p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">Email otomatis dari {{app_name}}.<br>{{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, akun {{app_name}} Anda telah disiapkan. Aktifkan akun melalui: {{action_url}}. Tautan berlaku sampai {{expires_at}}. Jika Anda tidak meminta akun ini, abaikan email ini. {{sent_at}}', '[\"recipient_name\", \"app_name\", \"action_url\", \"action_label\", \"expires_at\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(3, 'password_reset', 'Reset Password', 'auth', 'Tautan untuk mengatur ulang kata sandi.', 'email', 'Permintaan reset password {{app_name}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Reset Password</h2><p>Halo {{recipient_name}},</p><p>Kami menerima permintaan untuk mengatur ulang password akun Anda.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{action_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Atur Ulang Password</a></p><p>Tautan berlaku sampai {{expires_at}} dan hanya dapat digunakan sesuai ketentuan sistem.</p><p>Jika Anda tidak meminta reset password, abaikan email ini dan pastikan akun Anda tetap aman.</p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, gunakan tautan berikut untuk reset password: {{action_url}}. Tautan berlaku sampai {{expires_at}}. Jika bukan Anda yang meminta, abaikan email ini. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"app_name\", \"action_url\", \"expires_at\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(4, 'password_changed', 'Konfirmasi Perubahan Password', 'auth', 'Konfirmasi bahwa password telah diubah.', 'email', 'Password akun {{app_name}} telah diubah', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Password Berhasil Diubah</h2><p>Halo {{recipient_name}},</p><p>Password akun Anda telah diubah pada {{changed_at}}.</p><p>Jika perubahan ini bukan dilakukan oleh Anda, segera amankan akun dan hubungi administrator.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{security_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Periksa Keamanan Akun</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, password akun Anda diubah pada {{changed_at}}. Jika bukan Anda yang melakukannya, segera amankan akun: {{security_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"changed_at\", \"security_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(5, 'login_notification', 'Notifikasi Login', 'auth', 'Informasi login ke akun pengguna.', 'email', 'Notifikasi login akun {{app_name}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Aktivitas Login</h2><p>Halo {{recipient_name}},</p><p>Akun Anda digunakan untuk login pada {{login_at}}.</p><p>Perangkat: {{device_name}}<br>Alamat IP: {{ip_address}}</p><p>Jika aktivitas ini tidak Anda kenali, segera periksa keamanan akun.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{security_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Periksa Akun</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, login terdeteksi pada {{login_at}}. Perangkat: {{device_name}}. IP: {{ip_address}}. Jika bukan Anda, periksa {{security_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"login_at\", \"device_name\", \"ip_address\", \"security_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(6, 'new_device_login', 'Login Perangkat Baru', 'auth', 'Peringatan login dari perangkat baru.', 'email', 'Login dari perangkat baru — {{app_name}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Perangkat Baru Terdeteksi</h2><p>Halo {{recipient_name}},</p><p>Login terdeteksi dari perangkat yang belum dikenali.</p><p>Perangkat: {{device_name}}<br>Waktu: {{login_at}}<br>Lokasi perkiraan: {{location}}</p><p>Jika bukan Anda, segera tinjau sesi akun dan hubungi administrator bila diperlukan.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{security_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Tinjau Keamanan</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, login dari perangkat baru terdeteksi. Perangkat: {{device_name}}. Waktu: {{login_at}}. Lokasi perkiraan: {{location}}. Tinjau akun: {{security_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"device_name\", \"login_at\", \"location\", \"security_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(7, 'email_verification', 'Verifikasi Alamat Email', 'auth', 'Verifikasi alamat email pengguna.', 'email', 'Verifikasi email Anda — {{app_name}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Verifikasi Email</h2><p>Halo {{recipient_name}},</p><p>Konfirmasikan bahwa alamat email ini milik Anda dengan menekan tombol berikut.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{verification_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Verifikasi Email</a></p><p>Tautan berlaku sampai {{expires_at}}. Jika Anda tidak melakukan permintaan ini, abaikan email ini.</p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, verifikasi alamat email Anda melalui {{verification_url}}. Tautan berlaku sampai {{expires_at}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"verification_url\", \"expires_at\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(8, 'welcome_user', 'Sambutan Pengguna Baru', 'users', 'Email sambutan untuk pengguna baru.', 'email', 'Selamat datang di {{app_name}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Selamat Datang</h2><p>Halo {{recipient_name}},</p><p>Selamat bergabung dengan {{app_name}}. Akun Anda siap digunakan sesuai hak akses yang diberikan.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{login_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Masuk ke Aplikasi</a></p><p>Jika membutuhkan bantuan, hubungi {{support_email}}.</p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, selamat datang di {{app_name}}. Masuk melalui {{login_url}}. Bantuan: {{support_email}}. {{sent_at}}', '[\"recipient_name\", \"app_name\", \"login_url\", \"support_email\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(9, 'account_created', 'Akun Dibuat Administrator', 'users', 'Pemberitahuan pembuatan akun oleh administrator.', 'email', 'Akun {{app_name}} Anda telah dibuat', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Akun Telah Dibuat</h2><p>Halo {{recipient_name}},</p><p>Akun Anda telah dibuat oleh administrator dengan username {{username}}.</p><p>Status akun: {{account_status}}.</p><p>Untuk melanjutkan, ikuti instruksi yang diberikan administrator atau gunakan tautan berikut.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{action_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">{{action_label}}</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, akun Anda dibuat oleh administrator. Username: {{username}}. Status: {{account_status}}. Lanjutkan melalui {{action_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"username\", \"account_status\", \"action_url\", \"action_label\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(10, 'role_assigned', 'Perubahan Peran Pengguna', 'users', 'Pemberitahuan peran atau grup yang diberikan.', 'email', 'Perubahan peran akun {{app_name}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Perubahan Peran</h2><p>Halo {{recipient_name}},</p><p>Peran atau grup akses akun Anda telah diperbarui.</p><p>Peran sebelumnya: {{old_role}}<br>Peran sekarang: {{new_role}}<br>Diubah oleh: {{changed_by}}</p><p>Hak akses yang tersedia mengikuti kebijakan administrator.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{app_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Buka Aplikasi</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, peran akun Anda berubah dari {{old_role}} menjadi {{new_role}}. Diubah oleh: {{changed_by}}. Buka {{app_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"old_role\", \"new_role\", \"changed_by\", \"app_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(11, 'access_changed', 'Perubahan Hak Akses', 'users', 'Informasi perubahan izin akses pengguna.', 'email', 'Hak akses akun Anda telah diperbarui', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Pembaruan Hak Akses</h2><p>Halo {{recipient_name}},</p><p>Hak akses akun Anda telah diperbarui oleh {{changed_by}} pada {{changed_at}}.</p><p>Ringkasan perubahan: {{change_summary}}.</p><p>Apabila perubahan ini tidak sesuai dengan tugas Anda, hubungi administrator.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{app_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Buka Aplikasi</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, hak akses Anda diperbarui oleh {{changed_by}} pada {{changed_at}}. Ringkasan: {{change_summary}}. Aplikasi: {{app_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"changed_by\", \"changed_at\", \"change_summary\", \"app_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(12, 'account_suspended', 'Akun Dinonaktifkan', 'users', 'Pemberitahuan penonaktifan akun.', 'email', 'Pemberitahuan status akun {{app_name}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Akun Dinonaktifkan</h2><p>Halo {{recipient_name}},</p><p>Akun Anda dinonaktifkan pada {{changed_at}}.</p><p>Alasan: {{reason}}.</p><p>Jika Anda membutuhkan klarifikasi, hubungi administrator melalui {{support_email}}.</p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, akun Anda dinonaktifkan pada {{changed_at}}. Alasan: {{reason}}. Hubungi {{support_email}} untuk informasi. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"changed_at\", \"reason\", \"support_email\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(13, 'account_reactivated', 'Akun Diaktifkan Kembali', 'users', 'Pemberitahuan aktivasi kembali akun.', 'email', 'Akun {{app_name}} Anda telah diaktifkan kembali', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Akun Aktif Kembali</h2><p>Halo {{recipient_name}},</p><p>Akun Anda telah diaktifkan kembali pada {{changed_at}} dan dapat digunakan sesuai hak akses yang berlaku.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{login_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Masuk ke Aplikasi</a></p><p>Jika mengalami kendala, hubungi {{support_email}}.</p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, akun Anda diaktifkan kembali pada {{changed_at}}. Masuk melalui {{login_url}}. Bantuan: {{support_email}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"changed_at\", \"login_url\", \"support_email\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(14, 'system_maintenance', 'Pemeliharaan Sistem', 'system', 'Pengumuman jadwal pemeliharaan sistem.', 'email', 'Jadwal pemeliharaan {{app_name}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Pemeliharaan Sistem</h2><p>Halo {{recipient_name}},</p><p>{{app_name}} dijadwalkan menjalani pemeliharaan sistem.</p><p>Mulai: {{start_at}}<br>Selesai: {{end_at}}<br>Dampak layanan: {{service_impact}}</p><p>Mohon sesuaikan aktivitas Anda dengan jadwal tersebut.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{status_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Lihat Status Sistem</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096>{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, pemeliharaan {{app_name}} dimulai {{start_at}} dan diperkirakan selesai {{end_at}}. Dampak: {{service_impact}}. Status: {{status_url}}. {{sent_at}}', '[\"recipient_name\", \"app_name\", \"start_at\", \"end_at\", \"service_impact\", \"status_url\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(15, 'system_incident', 'Gangguan Layanan', 'system', 'Pemberitahuan gangguan dan pemulihan layanan.', 'email', 'Informasi gangguan {{app_name}}: {{incident_title}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Informasi Gangguan Layanan</h2><p>Halo {{recipient_name}},</p><p>{{incident_title}}</p><p>Status: {{incident_status}}<br>Mulai: {{incident_at}}<br>Dampak: {{incident_impact}}</p><p>Tim terkait sedang menindaklanjuti gangguan ini. Informasi terbaru tersedia pada halaman status.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{status_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Lihat Pembaruan</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, gangguan: {{incident_title}}. Status: {{incident_status}}. Mulai: {{incident_at}}. Dampak: {{incident_impact}}. Pembaruan: {{status_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"incident_title\", \"incident_status\", \"incident_at\", \"incident_impact\", \"status_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(16, 'system_report', 'Laporan Sistem Berkala', 'system', 'Pengiriman ringkasan laporan sistem.', 'email', 'Laporan sistem {{report_period}} — {{app_name}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Laporan Sistem</h2><p>Halo {{recipient_name}},</p><p>Ringkasan laporan untuk periode {{report_period}} telah tersedia.</p><p>{{report_summary}}</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{report_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Buka Laporan</a></p><p>Email ini hanya ditujukan kepada penerima yang memiliki izin mengakses laporan.</p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, laporan periode {{report_period}} tersedia. Ringkasan: {{report_summary}}. Laporan: {{report_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"report_period\", \"report_summary\", \"report_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(17, 'approval_request', 'Permintaan Persetujuan', 'workflow', 'Permintaan tindakan persetujuan dari pengguna.', 'email', 'Persetujuan diperlukan: {{request_title}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Persetujuan Diperlukan</h2><p>Halo {{recipient_name}},</p><p>Permintaan berikut menunggu keputusan Anda.</p><p>Judul: {{request_title}}<br>Pengaju: {{requester_name}}<br>Tenggat: {{due_at}}</p><p>{{request_summary}}</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{action_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Tinjau Permintaan</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, persetujuan diperlukan untuk {{request_title}}. Pengaju: {{requester_name}}. Tenggat: {{due_at}}. Ringkasan: {{request_summary}}. Tinjau: {{action_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"request_title\", \"requester_name\", \"due_at\", \"request_summary\", \"action_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(18, 'approval_approved', 'Persetujuan Diterima', 'workflow', 'Pemberitahuan permintaan yang disetujui.', 'email', 'Permintaan disetujui: {{request_title}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Permintaan Disetujui</h2><p>Halo {{recipient_name}},</p><p>Permintaan {{request_title}} telah disetujui.</p><p>Disetujui oleh: {{approver_name}}<br>Waktu: {{decision_at}}<br>Catatan: {{decision_note}}</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{detail_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Lihat Detail</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, permintaan {{request_title}} disetujui oleh {{approver_name}} pada {{decision_at}}. Catatan: {{decision_note}}. Detail: {{detail_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"request_title\", \"approver_name\", \"decision_at\", \"decision_note\", \"detail_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(19, 'approval_rejected', 'Permintaan Ditolak', 'workflow', 'Pemberitahuan permintaan yang ditolak.', 'email', 'Permintaan ditolak: {{request_title}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Permintaan Ditolak</h2><p>Halo {{recipient_name}},</p><p>Permintaan {{request_title}} belum disetujui.</p><p>Diputuskan oleh: {{approver_name}}<br>Waktu: {{decision_at}}<br>Alasan atau catatan: {{decision_note}}</p><p>Silakan tinjau catatan keputusan sebelum mengajukan kembali jika diperbolehkan.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{detail_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Lihat Detail</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, permintaan {{request_title}} ditolak oleh {{approver_name}} pada {{decision_at}}. Catatan: {{decision_note}}. Detail: {{detail_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"request_title\", \"approver_name\", \"decision_at\", \"decision_note\", \"detail_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(20, 'task_assigned', 'Tugas Baru', 'workflow', 'Pemberitahuan tugas yang diberikan kepada pengguna.', 'email', 'Tugas baru: {{task_title}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Tugas Baru Ditugaskan</h2><p>Halo {{recipient_name}},</p><p>Anda mendapat tugas baru: {{task_title}}.</p><p>Diberikan oleh: {{assigned_by}}<br>Tenggat: {{due_at}}<br>Prioritas: {{priority}}</p><p>{{task_summary}}</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{task_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Buka Tugas</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, tugas baru: {{task_title}}. Pemberi tugas: {{assigned_by}}. Tenggat: {{due_at}}. Prioritas: {{priority}}. Ringkasan: {{task_summary}}. Detail: {{task_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"task_title\", \"assigned_by\", \"due_at\", \"priority\", \"task_summary\", \"task_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(21, 'task_reminder', 'Pengingat Tenggat Tugas', 'workflow', 'Pengingat tugas yang mendekati tenggat.', 'email', 'Pengingat tugas: {{task_title}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Pengingat Tenggat</h2><p>Halo {{recipient_name}},</p><p>Tugas {{task_title}} memiliki tenggat pada {{due_at}}.</p><p>Status saat ini: {{task_status}}<br>Sisa waktu: {{time_remaining}}</p><p>Silakan periksa progres dan tindak lanjuti sesuai prioritas.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{task_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Lihat Tugas</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, tugas {{task_title}} jatuh tempo {{due_at}}. Status: {{task_status}}. Sisa waktu: {{time_remaining}}. Detail: {{task_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"task_title\", \"due_at\", \"task_status\", \"time_remaining\", \"task_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(22, 'transaction_confirmation', 'Konfirmasi Transaksi', 'business', 'Konfirmasi transaksi bisnis yang tercatat.', 'email', 'Konfirmasi transaksi {{transaction_number}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Transaksi Tercatat</h2><p>Halo {{recipient_name}},</p><p>Transaksi berikut telah tercatat dalam sistem.</p><p>Nomor: {{transaction_number}}<br>Tanggal: {{transaction_date}}<br>Total: {{total_amount}}<br>Status: {{transaction_status}}</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{detail_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Lihat Transaksi</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, transaksi {{transaction_number}} tercatat pada {{transaction_date}}. Total: {{total_amount}}. Status: {{transaction_status}}. Detail: {{detail_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"transaction_number\", \"transaction_date\", \"total_amount\", \"transaction_status\", \"detail_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(23, 'payment_reminder', 'Pengingat Pembayaran', 'business', 'Pengingat pembayaran yang belum diselesaikan.', 'email', 'Pengingat pembayaran {{invoice_number}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Pengingat Pembayaran</h2><p>Halo {{recipient_name}},</p><p>Ini pengingat bahwa pembayaran berikut masih tercatat belum selesai.</p><p>Nomor tagihan: {{invoice_number}}<br>Jumlah: {{amount_due}}<br>Jatuh tempo: {{due_date}}</p><p>Jika pembayaran telah dilakukan, silakan abaikan pesan ini atau hubungi {{support_email}} untuk konfirmasi.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{payment_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Lihat Informasi Pembayaran</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, pembayaran tagihan {{invoice_number}} sebesar {{amount_due}} jatuh tempo {{due_date}}. Informasi: {{payment_url}}. Bantuan: {{support_email}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"invoice_number\", \"amount_due\", \"due_date\", \"payment_url\", \"support_email\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(24, 'payment_received', 'Pembayaran Diterima', 'business', 'Konfirmasi penerimaan pembayaran.', 'email', 'Pembayaran diterima — {{payment_number}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Pembayaran Diterima</h2><p>Halo {{recipient_name}},</p><p>Pembayaran Anda telah tercatat.</p><p>Nomor pembayaran: {{payment_number}}<br>Nomor tagihan: {{invoice_number}}<br>Jumlah diterima: {{amount_received}}<br>Tanggal: {{payment_date}}</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{receipt_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Lihat Bukti Pembayaran</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, pembayaran {{payment_number}} untuk tagihan {{invoice_number}} telah diterima sebesar {{amount_received}} pada {{payment_date}}. Bukti: {{receipt_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"payment_number\", \"invoice_number\", \"amount_received\", \"payment_date\", \"receipt_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(25, 'invoice_created', 'Tagihan Baru', 'business', 'Pemberitahuan pembuatan tagihan.', 'email', 'Tagihan baru {{invoice_number}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Tagihan Baru</h2><p>Halo {{recipient_name}},</p><p>Tagihan baru telah diterbitkan dengan rincian berikut.</p><p>Nomor: {{invoice_number}}<br>Tanggal: {{invoice_date}}<br>Total: {{total_amount}}<br>Jatuh tempo: {{due_date}}</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{invoice_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Lihat Tagihan</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, tagihan {{invoice_number}} diterbitkan pada {{invoice_date}}. Total: {{total_amount}}. Jatuh tempo: {{due_date}}. Detail: {{invoice_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"invoice_number\", \"invoice_date\", \"total_amount\", \"due_date\", \"invoice_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(26, 'invoice_overdue', 'Tagihan Jatuh Tempo', 'business', 'Pemberitahuan tagihan yang melewati jatuh tempo.', 'email', 'Tagihan melewati jatuh tempo: {{invoice_number}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Tagihan Jatuh Tempo</h2><p>Halo {{recipient_name}},</p><p>Tagihan berikut tercatat melewati tanggal jatuh tempo.</p><p>Nomor: {{invoice_number}}<br>Sisa tagihan: {{amount_due}}<br>Jatuh tempo: {{due_date}}<br>Keterlambatan: {{days_overdue}} hari</p><p>Jika sudah membayar, mohon abaikan email ini atau konfirmasikan pembayaran melalui kontak resmi.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{invoice_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Periksa Tagihan</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, tagihan {{invoice_number}} sebesar {{amount_due}} telah melewati jatuh tempo {{due_date}} selama {{days_overdue}} hari. Detail: {{invoice_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"invoice_number\", \"amount_due\", \"due_date\", \"days_overdue\", \"invoice_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(27, 'order_confirmation', 'Konfirmasi Pesanan', 'business', 'Konfirmasi pesanan pelanggan.', 'email', 'Pesanan {{order_number}} telah diterima', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Pesanan Diterima</h2><p>Halo {{recipient_name}},</p><p>Pesanan Anda telah tercatat dalam sistem.</p><p>Nomor pesanan: {{order_number}}<br>Tanggal: {{order_date}}<br>Total: {{total_amount}}<br>Status: {{order_status}}</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{order_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Lihat Pesanan</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, pesanan {{order_number}} diterima pada {{order_date}}. Total: {{total_amount}}. Status: {{order_status}}. Detail: {{order_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"order_number\", \"order_date\", \"total_amount\", \"order_status\", \"order_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(28, 'general_announcement', 'Pengumuman Umum', 'communication', 'Pengumuman resmi kepada pengguna.', 'email', '{{announcement_title}} — {{app_name}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>{{announcement_title}}</h2><p>Halo {{recipient_name}},</p><div>{{announcement_body}}</div><p>Diterbitkan oleh: {{sender_name}}<br>Tanggal: {{announcement_date}}</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{detail_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Baca Selengkapnya</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096>{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, {{announcement_title}}. {{announcement_body}}. Diterbitkan oleh {{sender_name}} pada {{announcement_date}}. Detail: {{detail_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"announcement_title\", \"announcement_body\", \"sender_name\", \"announcement_date\", \"detail_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(29, 'policy_update', 'Pembaruan Kebijakan', 'communication', 'Pemberitahuan perubahan kebijakan atau prosedur.', 'email', 'Pembaruan kebijakan: {{policy_title}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Pembaruan Kebijakan</h2><p>Halo {{recipient_name}},</p><p>Kebijakan {{policy_title}} telah diperbarui.</p><p>Berlaku mulai: {{effective_date}}<br>Ringkasan perubahan: {{change_summary}}</p><p>Silakan baca dokumen resmi untuk memahami ketentuan yang berlaku.</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{policy_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Baca Kebijakan</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, kebijakan {{policy_title}} diperbarui dan berlaku mulai {{effective_date}}. Ringkasan: {{change_summary}}. Dokumen: {{policy_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"policy_title\", \"effective_date\", \"change_summary\", \"policy_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL),
(30, 'event_invitation', 'Undangan Kegiatan', 'communication', 'Undangan kegiatan atau acara.', 'email', 'Undangan kegiatan: {{event_title}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>{{event_title}}</h2><p>Halo {{recipient_name}},</p><p>Anda diundang untuk mengikuti kegiatan berikut.</p><p>Tanggal: {{event_date}}<br>Waktu: {{event_time}}<br>Lokasi: {{event_location}}<br>Penyelenggara: {{organizer_name}}</p><p>{{event_description}}</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{event_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Lihat Informasi Kegiatan</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, undangan {{event_title}}. Tanggal: {{event_date}}. Waktu: {{event_time}}. Lokasi: {{event_location}}. Penyelenggara: {{organizer_name}}. {{event_description}}. Informasi: {{event_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"event_title\", \"event_date\", \"event_time\", \"event_location\", \"organizer_name\", \"event_description\", \"event_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL);
INSERT INTO `tbl_email_templates` (`id`, `code`, `name`, `category`, `description`, `channel`, `subject`, `body_html`, `body_text`, `variables`, `from_name`, `from_email`, `reply_to`, `version`, `is_system`, `is_active`, `created_at`, `updated_at`, `created_by`, `updated_by`) VALUES
(31, 'meeting_invitation', 'Undangan Rapat', 'communication', 'Undangan rapat internal atau eksternal.', 'email', 'Undangan rapat: {{meeting_title}}', '<!doctype html><html><body style=\"margin:0;background:#f4f6f9;font-family:Arial,sans-serif;color:#263445\"><div style=\"max-width:620px;margin:24px auto;background:#fff;border-radius:10px;overflow:hidden\"><div style=\"background:#12345a;padding:24px 30px;color:#fff\"><div style=\"font-size:22px;font-weight:bold\">ACN ERP</div><div style=\"font-size:12px;margin-top:5px\">Integrated Commodity Ecosystem</div></div><div style=\"padding:30px\"><h2>Undangan Rapat</h2><p>Halo {{recipient_name}},</p><p>Anda diundang menghadiri rapat dengan rincian berikut.</p><p>Agenda: {{meeting_title}}<br>Tanggal: {{meeting_date}}<br>Waktu: {{meeting_time}}<br>Tempat atau tautan: {{meeting_location}}<br>Pemimpin rapat: {{meeting_host}}</p><p>Persiapan: {{meeting_notes}}</p><p style=\"text-align:center;margin:30px 0\"><a href=\"{{meeting_url}}\" style=\"background:#1769aa;color:#fff;text-decoration:none;padding:13px 24px;border-radius:6px;display:inline-block\">Buka Detail Rapat</a></p><hr style=\"border:0;border-top:1px solid #e5e9ef;margin-top:28px\"><p style=\"font-size:12px;color:#718096\">{{app_name}} · {{sent_at}}</p></div></div></body></html>', 'Halo {{recipient_name}}, undangan rapat {{meeting_title}}. Tanggal: {{meeting_date}}. Waktu: {{meeting_time}}. Tempat/tautan: {{meeting_location}}. Pemimpin: {{meeting_host}}. Persiapan: {{meeting_notes}}. Detail: {{meeting_url}}. {{app_name}} · {{sent_at}}', '[\"recipient_name\", \"meeting_title\", \"meeting_date\", \"meeting_time\", \"meeting_location\", \"meeting_host\", \"meeting_notes\", \"meeting_url\", \"app_name\", \"sent_at\"]', NULL, NULL, NULL, 1, 1, 1, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_settings`
--

CREATE TABLE `tbl_settings` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(128) NOT NULL,
  `organization_id` int DEFAULT NULL,
  `unit_id` int DEFAULT NULL,
  `input_type` enum('input','textarea','radio','checkbox','dropdown','timezones','file') CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `options` text COMMENT 'Use for radio and dropdown: key|value on each line',
  `is_type` varchar(31) DEFAULT NULL,
  `show_editor` enum('0','1') NOT NULL DEFAULT '0',
  `label` varchar(128) NOT NULL,
  `value` text COMMENT 'If translate is 1, just start with your default language',
  `class` varchar(255) NOT NULL,
  `help_text` text,
  `validation` varchar(128) NOT NULL,
  `sort_order` tinyint UNSIGNED NOT NULL,
  `created_at` varchar(31) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int UNSIGNED DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'general',
  `deleted` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `tbl_settings`
--

INSERT INTO `tbl_settings` (`id`, `name`, `organization_id`, `unit_id`, `input_type`, `options`, `is_type`, `show_editor`, `label`, `value`, `class`, `help_text`, `validation`, `sort_order`, `created_at`, `updated_at`, `updated_by`, `type`, `deleted`) VALUES
(1, 'site_name', NULL, NULL, 'input', NULL, 'string', '0', 'Nama Website', 'Superday', 'Config\\App', NULL, 'required|trim|min_length[3]|max_length[128]', 1, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(2, 'meta_keywords', NULL, NULL, 'textarea', NULL, 'string', '0', 'Meta Keywords', 'AWE', 'Config\\App', NULL, 'trim', 2, NULL, '2019-03-06 21:44:02', 1, 'general', 0),
(3, 'meta_description', NULL, NULL, 'textarea', NULL, 'string', '0', 'Meta Deskripsi', 'Superday', 'Config\\App', NULL, 'trim', 3, NULL, '2019-03-06 21:44:02', 1, 'general', 0),
(4, 'site_email', NULL, NULL, 'input', NULL, 'string', '0', 'Email', 'dinkes [at] majalengkakab.go.id', 'Config\\App', NULL, 'required|trim|valid_email', 4, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(5, 'welcome_message', NULL, NULL, 'textarea', NULL, 'string', '1', 'Pesan Pembuka', 'defaultt', 'Config\\App', NULL, 'trim', 10, NULL, '2019-03-06 21:44:02', 1, 'general', 1),
(6, 'site_phone', NULL, NULL, 'input', NULL, 'string', '0', 'Telp', '(0233) 281042', 'Config\\App', NULL, '', 5, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(7, 'owner_name', NULL, NULL, 'input', NULL, 'string', '0', 'Nama Pimpinan', 'H. Agus Susanto, S.Sos., M.Si90', 'Config\\App', NULL, '', 7, NULL, '2019-03-06 21:44:02', 1, 'information', 1),
(8, 'backgroundHeader', NULL, NULL, 'file', NULL, 'string', '0', 'Latar Belakang Head', '1791763089_16483c46e3c526e2ac93.jpg', 'Config\\App', NULL, '', 8, NULL, '2022-08-11 04:11:35', 1, 'general', 0),
(9, 'facebook', NULL, NULL, 'input', NULL, 'string', '0', 'Facebook', 'dinkesmjlk', 'Config\\App', '', '', 100, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(10, 'youtube', NULL, NULL, 'input', NULL, 'string', '0', 'Youtube', '', 'Config\\App', NULL, '', 100, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(11, 'instagram', NULL, NULL, 'input', NULL, 'string', '0', 'Instagram', 'dinkesmajalengka', 'Config\\App', NULL, '', 100, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(12, 'site_address', NULL, NULL, 'textarea', NULL, 'string', '0', 'Alamat', 'Jl. Gerakan Koperasi No.44, Majalengka Wetan, Kec. Majalengka, Kabupaten Majalengka, Jawa Barat 45411', 'Config\\App', NULL, '', 6, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(13, 'per_page_limit', NULL, NULL, 'input', NULL, 'string', '0', 'Per Page', 'default67', 'Config\\App', NULL, '', 10, NULL, '2019-03-06 21:44:02', 1, 'pilihan', 1),
(14, 'template', NULL, NULL, 'dropdown', 'default:: Default\ndefault_2018::2018', 'string', '0', 'Tema', 'default', 'Config\\App', NULL, '', 10, NULL, '2019-03-06 21:44:02', 1, 'general', 1),
(15, 'logoHeader', NULL, NULL, 'file', '', 'string', '0', 'Logo Atas', '1791763459_427d2acf53f02939ea0b.png', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'general', 0),
(16, 'site_copyright', NULL, NULL, 'textarea', '', 'string', '0', 'Copyright', '<p>Hak Cipta © {years} <a href=\"https://dinkes.majalengkakab.go.id\" target=\"_blank\" rel=\"noopener noreferrer\" class=\"text-warning text-decoration-none\">Dinkes Majalengka</a>. Seluruh hak cipta dilindungi undang-undang.</p>', 'Config\\App', NULL, 'trim', 11, NULL, '2019-03-06 21:44:02', 1, 'general', 0),
(17, 'site_marquee', NULL, NULL, 'textarea', NULL, 'string', '0', 'Teks Berjalan', 'Selamat Datang di Website Resmi Dinas Kesehatan Kabupaten Majalengka; Jl. Gerakan Koperasi No.44, Majalengka Wetan, Kec. Majalengka, Kabupaten Majalengka, Jawa Barat 45411;', 'Config\\App', NULL, 'trim', 10, NULL, '2019-03-06 21:44:02', 1, 'general', 0),
(18, 'logoFooter', NULL, NULL, 'file', '', 'string', '0', 'Logo Bawah', '1791763220_1f1eec431e46f794551a.webp', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'general', 0),
(19, 'siteSkin', NULL, NULL, 'dropdown', 'skin-green-primary|Hijau\nskin-blue|Biru\nskin-green-soft|Hijau Muda\nskin-gold|Emas\nskin-gray|Gray\nskin-orange|Orange\nskin-red|Merah\nskin-water-blue|Biru Langit', 'string', '0', 'Warna Template', 'skin-green-primary|Hijau', 'Config\\App', NULL, '', 9, NULL, '2024-09-01 16:38:00', 1, 'general', 0),
(20, 'owner_additional', NULL, NULL, 'input', NULL, 'string', '0', 'Data Tambahan', 'Nip. 123453', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'information', 1),
(21, 'site_polling', NULL, NULL, 'checkbox', 'true\nfalse', 'string', '0', 'Aktifkan Jajak Pendapat', 'true', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'pilihan', 0),
(22, 'site_statistik', NULL, NULL, 'checkbox', 'true\nfalse', 'string', '0', 'Aktifkan Statistik', 'true', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'pilihan', 0),
(23, 'site_captcha', NULL, NULL, 'checkbox', 'true\nfalse', 'string', '0', 'Aktifkan Captcha Login', 'true', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'pilihan', 0),
(24, 'site_agenda', NULL, NULL, 'checkbox', 'true\nfalse', 'string', '0', 'Aktifkan Agenda Kegiatan', 'true', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'pilihan', 0),
(25, 'site_komentar_berita', NULL, NULL, 'checkbox', 'true\nfalse', 'string', '0', 'Aktifkan Komentar Berita', 'true', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'pilihan', 0),
(26, 'site_kategori_berita', NULL, NULL, 'checkbox', 'true\nfalse', 'string', '0', 'Aktifkan Kategori Berita', 'true', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'pilihan', 0),
(27, 'site_copyright_admin', NULL, NULL, 'textarea', '', 'string', '0', 'Copyright', '<i class=\"fa fa-copyright\"></i>Hak Cipta © {years} <a href=\"https://dinkes.majalengkakab.go.id/\" target=\"_blank\" rel=\"noopener noreferrer\" class=\"text-warning text-decoration-none\" style=\"color: rgb(255, 193, 7) !important;\">Superday. </a>Seluruh hak cipta dilindungi undang-undang.', 'Config\\App', '', 'trim', 10, NULL, '2019-03-06 21:44:02', 1, 'admin', 0),
(28, 'site_captcha_pesan', NULL, NULL, 'radio', 'on::Aktif\noff::Tidak Aktif', 'string', '0', 'Captcha Pesan', 'on', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'pilihan', 0),
(29, 'twitter', NULL, NULL, 'input', NULL, 'string', '0', 'Twitter', 'dinkesmjl', 'Config\\App', NULL, '', 100, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(30, 'tumblr', NULL, NULL, 'input', NULL, 'string', '0', 'tumblr', 'dinkesmajalengka', 'Config\\App', NULL, '', 100, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(31, 'medium', NULL, NULL, 'input', NULL, 'string', '0', 'medium', '', 'Config\\App', NULL, '', 100, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(32, 'address_map', NULL, NULL, 'input', NULL, 'string', '0', 'Petujuk Arah', 'AIzaSyAkoIyy_lht6Bb5b6AGQlHnS1tQqfK2f3c', 'Config\\App', NULL, '', 6, NULL, '2019-03-06 21:44:02', 1, 'maps', 0),
(33, 'limit_berita', NULL, NULL, 'radio', '5::5\n10::10\n15::15\n20::20\nsemua::Semua', 'string', '0', 'Limit Berita', '15', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'pilihan', 0),
(34, 'favicon', NULL, NULL, 'file', '', 'string', '0', 'Favicon', '1753629621_96da6badd2fc413ff973.png', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'general', 0),
(35, 'google_login', NULL, NULL, 'radio', 'true::Ya\nfalse::Tidak', 'string', '0', 'Backend Login with Google', 'true', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'social', 0),
(36, 'google_api_key', NULL, NULL, 'textarea', '', 'string', '0', 'Google API Key', 'AIzaSyAkoIyy_lht6Bb5b6AGQlHnS1tQqfK2f3c', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'social', 0),
(37, 'google_client_id', NULL, NULL, 'textarea', '', 'string', '0', 'Google Client Id', '364981492157-lg9smoj49t1bcubnrpuf3p45coitp3up.apps.googleusercontent.com', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'social', 0),
(38, 'google_client_secret', NULL, NULL, 'textarea', '', 'string', '0', 'Google Client Secret', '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', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'social', 0),
(39, 'json_calendar', NULL, NULL, 'textarea', '', 'string', '0', 'JSON Calendar', '', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'social', 1),
(45, 'tiktok', NULL, NULL, 'input', NULL, 'string', '0', 'tiktok', 'dinkesmjl', 'Config\\App', NULL, '', 100, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(46, 'google_calendar_id', NULL, NULL, 'textarea', '', 'string', '0', 'Google Calendar ID', '', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'system', 1),
(47, 'google_calendar_path', NULL, NULL, 'textarea', '', 'string', '0', 'Google Calendar JSON', 'sas', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'system', 1),
(48, 'max_size_upload', NULL, NULL, 'input', '', 'string', '0', 'Max Size Upload', '3072', 'Config\\App', NULL, '', 10, NULL, '2019-02-14 18:39:29', 1, 'system', 0),
(49, 'latitude', NULL, NULL, 'input', NULL, 'string', '0', 'Latitude', '-6.8370295', 'Config\\App', NULL, '', 6, NULL, '2019-03-06 21:44:02', 1, 'maps', 0),
(50, 'longitude', NULL, NULL, 'input', NULL, 'string', '0', 'Longitude', '108.2392664', 'Config\\App', NULL, '', 6, NULL, '2019-03-06 21:44:02', 1, 'maps', 0),
(51, 'password_default', NULL, NULL, 'input', NULL, 'string', '0', 'Kata Sandi Login ', 'dinkes2020', 'Config\\App', NULL, '', 100, NULL, '2019-03-06 21:44:02', 1, 'system', 0),
(52, 'preloader', NULL, NULL, 'file', '', 'string', '0', 'Pre-Loader', '1753629631_30f881bceb7f6d2e1e02.webp', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'general', 0),
(53, 'google_redirect_URI', NULL, NULL, 'textarea', '', 'string', '0', 'Google Redirect URI Login', 'auth/provider/callback/google', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'social', 0),
(54, 'siteName', NULL, NULL, 'input', NULL, 'string', '0', 'Default Name App', 'BeeTech', 'Config\\App', NULL, '', 0, '2024-09-04 00:35:36', '2024-09-04 00:35:36', NULL, 'general', 0),
(55, 'siteTitle', NULL, NULL, 'input', NULL, 'string', '0', 'Title', 'BeeTech ', 'Config\\App', NULL, '', 0, '2024-09-04 00:35:36', '2024-09-04 00:35:36', NULL, 'general', 0),
(56, 'siteTitleSeparator', NULL, NULL, 'radio', '|::|\n-::-\n•::•', 'string', '0', 'Title Separator', '|', 'Config\\App', NULL, '', 1, '2024-09-04 00:35:36', '2024-09-04 00:35:36', NULL, 'general', 0),
(57, 'logoHeaderAdmin', NULL, NULL, 'file', '', 'string', '0', 'Logo Admin', '1792650605_68385b6517ddeff20fd1.png', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'admin', 0),
(58, 'siteDescriptionFooter', NULL, NULL, 'textarea', NULL, 'string', '0', 'Description Footer', '<strong data-start=\"407\" data-end=\"447\">Dinas Kesehatan Kabupaten Majalengka</strong> adalah instansi pemerintah yang bertugas menyelenggarakan urusan kesehatan di wilayah Kabupaten Majalengka. Sebagai garda terdepan dalam pelayanan kesehatan, Dinkes Majalengka berperan penting dalam meningkatkan derajat kesehatan masyarakat melalui program promotif, preventif, kuratif, dan rehabilitatif.', 'Config\\App', NULL, '', 1, '2024-09-04 00:35:36', '2024-09-04 00:35:36', NULL, 'general', 0),
(59, 'siteTitleShort', NULL, NULL, 'input', NULL, 'string', '0', 'Title SHort', 'Superday App', 'Config\\App', NULL, '', 0, '2024-09-04 00:35:36', '2024-09-04 00:35:36', NULL, 'general', 0),
(60, 'facebook_login', NULL, NULL, 'radio', 'true::Ya\nfalse::Tidak', 'string', '0', 'Backend Login with Facebook', 'false', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'social', 0),
(61, 'facebook_client_id', NULL, NULL, 'textarea', '', 'string', '0', 'Facebook Client Id', '', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'social', 0),
(63, 'facebook_client_secret', NULL, NULL, 'textarea', '', 'string', '0', 'Facebook Client Secret', '', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'social', 0),
(64, 'facebook_redirect_URI', NULL, NULL, 'textarea', '', 'string', '0', 'GoogFacebookle Redirect URI Login', 'auth/provider/callback/facebook', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'social', 0),
(65, 'site_whatsapp', NULL, NULL, 'input', NULL, 'string', '0', 'Telp', '0812-1115-1300', 'Config\\App', NULL, '', 5, NULL, '2019-03-06 21:44:02', 1, 'information', 0),
(66, 'noreply_email', NULL, NULL, 'input', NULL, 'string', '0', 'Email Reply', 'dinkes@majalengkakab.go.id', 'Config\\App', NULL, '', 100, NULL, '2019-03-06 21:44:02', 1, 'email', 0),
(67, 'mail_from', NULL, NULL, 'input', NULL, NULL, '0', 'Email Pengirim', 'superday.bee@gmail.com', '', NULL, 'required|valid_email', 1, NULL, NULL, NULL, 'email', 0),
(68, 'mail_name', NULL, NULL, 'input', NULL, NULL, '0', 'Nama Pengirim', 'superday', '', NULL, 'required', 2, NULL, NULL, NULL, 'email', 0),
(69, 'mail_protocol', NULL, NULL, 'radio', 'smtp::smtp\nmail::mail\nsendmail::sendmail', NULL, '0', 'Protocol', 'smtp', '', NULL, 'required', 3, NULL, NULL, NULL, 'email', 0),
(70, 'mail_host', NULL, NULL, 'input', NULL, NULL, '0', 'SMTP Host', 'smtp.gmail.com', '', NULL, 'required', 4, NULL, NULL, NULL, 'email', 0),
(71, 'mail_user', NULL, NULL, 'input', NULL, NULL, '0', 'SMTP Username', 'superday.bee@gmail.com', '', NULL, 'required|valid_email', 5, NULL, NULL, NULL, 'email', 0),
(72, 'mail_pass', NULL, NULL, 'input', NULL, NULL, '0', 'SMTP Password', 'hflf ajza zqez afnh', '', NULL, 'required', 6, NULL, NULL, NULL, 'email', 0),
(73, 'mail_port', NULL, NULL, 'input', NULL, NULL, '0', 'SMTP Port', '587', '', NULL, 'required|integer', 7, NULL, NULL, NULL, 'email', 0),
(74, 'mail_crypto', NULL, NULL, 'radio', 'ssl::SSL\ntls::TLS\nnone::Tanpa Enksipri', NULL, '0', 'SMTP Encryption', 'tls', '', NULL, '', 8, NULL, NULL, NULL, 'email', 0),
(75, 'mail_type', NULL, NULL, 'radio', 'html::HTML\ntext::TEXT', NULL, '0', 'Jenis Konten Email', 'html', '', NULL, '', 9, NULL, NULL, NULL, 'email', 0),
(76, 'mail_charset', NULL, NULL, 'input', NULL, NULL, '0', 'Karakter Set', 'UTF-8', '', NULL, '', 10, NULL, NULL, NULL, 'email', 0),
(77, 'mail_timeout', NULL, NULL, 'input', NULL, NULL, '0', 'SMTP Timeout', '5', '', NULL, 'integer', 11, NULL, NULL, NULL, 'email', 0),
(78, 'mail_keepalive', NULL, NULL, 'radio', '1::true\n0::false', NULL, '0', 'SMTP Keep Alive', '0', '', NULL, '', 12, NULL, NULL, NULL, 'email', 0),
(79, 'site_pelayanan', NULL, NULL, 'checkbox', 'true\r\nfalse', 'string', '0', 'Aktifkan Pelayanan', 'true', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'pilihan', 0),
(80, 'map_src', NULL, NULL, 'textarea', NULL, 'string', '0', 'Alamat URL Maps', 'https://www.google.com/maps/embed?pb=!1m14!1m8!1m3!1d3961.4474446773916!2d108.2394106832711!3d-6.836835423282416!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x2e6f25f5d397c277%3A0x2a8444488b2f6cdc!2sDinas%20Kesehatan%20Kabupaten%20Majalengka!5e0!3m2!1sid!2sid!4v1754591568425!5m2!1sid!2sid', 'Config\\App', NULL, '', 6, NULL, '2019-03-06 21:44:02', 1, 'maps', 0),
(81, 'hotline', NULL, NULL, 'radio', 'true::Aktif\r\nfalse::Tidak Aktif', 'string', '0', 'Hotline', 'true', 'Config\\App', NULL, '', 1, NULL, '2019-03-06 21:44:02', 1, 'option', 0),
(82, 'hotline_message', NULL, NULL, 'textarea', NULL, 'string', '0', 'Hotline', 'Halo, saya butuh bantuan dari Dinkes Majalengka', 'Config\\App', NULL, '', 3, NULL, '2019-03-06 21:44:02', 1, 'option', 0),
(83, 'hotline_phone', NULL, NULL, 'input', NULL, 'string', '0', 'Nomor Whatsapp', '+6282295840932', 'Config\\App', NULL, '', 2, NULL, '2019-03-06 21:44:02', 1, 'option', 0),
(84, 'footer_tautan', NULL, NULL, 'radio', 'true::Aktif\r\nfalse::Tidak Aktif', 'string', '0', 'Tautan Cepat', 'true', 'Config\\App', NULL, '', 2, NULL, '2019-03-06 21:44:02', 1, 'footer', 0),
(85, 'footer_partials', NULL, NULL, 'radio', 'jam::Jam Kerja\r\nmaps::Maps\r\npolling::Polling', 'string', '0', 'Partial Footer', 'polling', 'Config\\App', NULL, '', 2, NULL, '2019-03-06 21:44:02', 1, 'footer', 0),
(86, 'footer_profil', NULL, NULL, 'radio', 'true::Aktif\r\nfalse::Tidak Aktif', 'string', '0', 'Profil', 'true', 'Config\\App', NULL, '', 2, NULL, '2019-03-06 21:44:02', 1, 'footer', 0),
(87, 'log_debug', NULL, NULL, 'radio', 'true::Ya\r\nfalse::Tidak', 'string', '0', 'Aktifkan Debug Program', 'true', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'superadmin', 0),
(88, 'log_info', NULL, NULL, 'radio', 'true::Ya\r\nfalse::Tidak', 'string', '0', 'Aktifkan Debug Info Program', 'false', 'Config\\App', NULL, '', 9, NULL, '2019-02-14 18:39:29', 1, 'superadmin', 0),
(89, 'cache_modules', NULL, NULL, 'input', '', 'string', '0', 'Cache Modules', '300', 'Config\\App', 'TTL', '', 9, NULL, '2019-02-14 18:39:29', 1, 'superadmin', 0),
(90, 'cache_scan_controllers', NULL, NULL, 'input', '', 'string', '0', 'Cache Scan COntroller And Methods', '300', 'Config\\App', 'TTL', '', 9, NULL, '2019-02-14 18:39:29', 1, 'superadmin', 0),
(91, 'cookie_voting', NULL, NULL, 'input', '', 'string', '0', 'Cookie Voting Footer', '86400', 'Config\\App', 'TTL', '', 9, NULL, '2019-02-14 18:39:29', 1, 'superadmin', 0),
(92, 'meta_title', NULL, NULL, 'textarea', NULL, 'string', '0', 'Meta Title', 'Superday BeeTech', 'Config\\App', NULL, 'trim', 2, NULL, '2019-03-06 21:44:02', 1, 'general', 0),
(93, 'admin_layout', NULL, NULL, 'radio', 'vertical::Vertical\r\nhorizontal::Horizontal', 'string', '0', 'Layout Type', 'horizontal', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'backend', 0),
(94, 'admin_sidebar', NULL, NULL, 'radio', 'full::Boxed\nmini-sidebar::Full', 'string', '0', 'Sidebar Type', 'full', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'backend', 0),
(95, 'admin_card', NULL, NULL, 'radio', 'true::Border\nfalse::Shadow', 'string', '0', 'Card With', 'true', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'backend', 0),
(96, 'admin_theme', NULL, NULL, 'radio', 'light::Light\ndark::Dark', 'string', '0', 'Theme', 'light', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'backend', 0),
(97, 'admin_theme_color', NULL, NULL, 'radio', 'Blue_Theme::Blue\r\nAqua_Theme::Aqua\r\nPurple_Theme::Purple\r\nGreen_Theme::Green\r\nCyan_Theme::Cyan\r\nOrange_Theme::Orange', 'string', '0', 'Theme Colors', 'Blue_Theme', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'backend', 0),
(98, 'admin_boxed', NULL, NULL, 'radio', 'true::Boxed\r\nfalse::Full', 'string', '0', 'Boxed Layout', 'true', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'backend', 0),
(99, 'custom_settings', NULL, NULL, 'checkbox', 'true\r\nfalse', 'string', '0', 'Aktifkan Custom Setting', 'false', 'Config\\App', NULL, '', 7, NULL, '2022-08-11 03:45:16', 1, 'superadmin', 0),
(100, 'icon_save', NULL, NULL, 'input', NULL, 'string', '0', 'Icon Simpan', 'bi bi-save2', 'Config\\App', NULL, 'required|trim|min_length[3]|max_length[128]', 1, NULL, '2019-03-06 21:44:02', 1, 'icon', 0),
(101, 'icon_cancel', NULL, NULL, 'input', NULL, 'string', '0', 'Icon Simpan', 'bi bi-x-octagon fs-3 pe-1', 'Config\\App', NULL, 'required|trim|min_length[3]|max_length[128]', 1, NULL, '2019-03-06 21:44:02', 1, 'icon', 0),
(102, 'companyName', NULL, NULL, 'input', NULL, 'string', '0', 'Perusahaan', 'BeeTech Need a Solution', 'Config\\App', NULL, 'required|trim|min_length[3]|max_length[128]', 1, NULL, '2019-03-06 21:44:02', 1, 'company', 0),
(103, 'companyAddress', NULL, NULL, 'input', NULL, 'string', '0', 'Alamat Perusahaan', 'Jalan Not Acceess Desa No Access Kecamatan Bad Request Kabupaten Not Found', 'Config\\App', NULL, 'required|trim|min_length[3]|max_length[128]', 1, NULL, '2019-03-06 21:44:02', 1, 'company', 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `username` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `last_active` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `status`, `status_message`, `active`, `last_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'hactived', 'active', 'Dummy superadmin', 1, NULL, '2026-10-19 21:33:03', '2026-10-26 19:27:00', NULL),
(2, 'coba', NULL, NULL, 1, NULL, '2026-10-20 22:30:49', '2026-10-26 19:29:36', NULL),
(3, 'abcd', NULL, NULL, 1, NULL, '2026-10-21 00:47:57', '2026-10-21 00:47:57', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_organizations`
--

CREATE TABLE `user_organizations` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `organization_unit_id` int UNSIGNED NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '1',
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `status` enum('aktif','selesai') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `catatan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_positions`
--

CREATE TABLE `user_positions` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `position_id` int UNSIGNED NOT NULL,
  `organization_unit_id` int UNSIGNED DEFAULT NULL,
  `atasan_user_id` int UNSIGNED DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '1',
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `status` enum('aktif','selesai') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `catatan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_profiles`
--

CREATE TABLE `user_profiles` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `nama_lengkap` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_panggilan` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nomor_pegawai` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nomor_telepon_alternatif` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `foto_profil` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_profiles`
--

INSERT INTO `user_profiles` (`id`, `user_id`, `nama_lengkap`, `nama_panggilan`, `nomor_pegawai`, `tanggal_lahir`, `jenis_kelamin`, `nomor_telepon_alternatif`, `alamat`, `foto_profil`, `created_at`, `updated_at`) VALUES
(3, 1, 'aaa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-26 19:27:00', '2026-10-26 19:27:00'),
(4, 2, 'coba', 'coba', 'coba', '1993-12-02', 'L', '082214755300', 'coba', NULL, '2026-10-26 19:29:36', '2026-10-26 19:29:36');

-- --------------------------------------------------------

--
-- Table structure for table `user_profile_photos`
--

CREATE TABLE `user_profile_photos` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `file_id` bigint UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_access_tokens`
--
ALTER TABLE `auth_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_refresh_token_hash` (`token_hash`),
  ADD KEY `idx_refresh_family` (`family_id`),
  ADD KEY `idx_refresh_user` (`user_id`),
  ADD KEY `idx_refresh_expiry` (`expires_at`);

--
-- Indexes for table `auth_groups`
--
ALTER TABLE `auth_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_auth_groups_name` (`name`);

--
-- Indexes for table `auth_groups_permissions`
--
ALTER TABLE `auth_groups_permissions`
  ADD PRIMARY KEY (`group_id`,`permission_id`),
  ADD KEY `idx_agp_permission_id` (`permission_id`);

--
-- Indexes for table `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_agu_user_group` (`user_id`,`group`),
  ADD KEY `idx_agu_group_user` (`group`,`user_id`);

--
-- Indexes for table `auth_identities`
--
ALTER TABLE `auth_identities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `type_secret` (`type`,`secret`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `auth_logins`
--
ALTER TABLE `auth_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_type_identifier` (`id_type`,`identifier`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `auth_permissions`
--
ALTER TABLE `auth_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_auth_permissions_name` (`name`);

--
-- Indexes for table `auth_permissions_users`
--
ALTER TABLE `auth_permissions_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_apu_user_permission` (`user_id`,`permission`),
  ADD KEY `idx_apu_permission_user` (`permission`,`user_id`);

--
-- Indexes for table `auth_rbac_audit_logs`
--
ALTER TABLE `auth_rbac_audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rbac_audit_actor_time` (`actor_user_id`,`created_at`),
  ADD KEY `idx_rbac_audit_target_time` (`target_user_id`,`created_at`),
  ADD KEY `idx_rbac_audit_entity` (`entity_type`,`entity_id`),
  ADD KEY `idx_rbac_audit_action_time` (`action`,`created_at`),
  ADD KEY `idx_rbac_audit_request` (`request_id`);

--
-- Indexes for table `auth_remember_tokens`
--
ALTER TABLE `auth_remember_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `selector` (`selector`),
  ADD KEY `auth_remember_tokens_user_id_foreign` (`user_id`);

--
-- Indexes for table `auth_token_logins`
--
ALTER TABLE `auth_token_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_type_identifier` (`id_type`,`identifier`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `core_organizations`
--
ALTER TABLE `core_organizations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_core_org_code` (`code`),
  ADD UNIQUE KEY `uq_core_org_slug` (`slug`),
  ADD KEY `idx_core_org_status` (`status`),
  ADD KEY `idx_core_org_deleted` (`deleted_at`);

--
-- Indexes for table `core_organization_memberships`
--
ALTER TABLE `core_organization_memberships`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_core_org_user` (`organization_id`,`user_id`),
  ADD UNIQUE KEY `uq_core_membership_org_id` (`organization_id`,`id`),
  ADD UNIQUE KEY `uq_core_membership_single_default` (`default_user_id`),
  ADD KEY `idx_core_membership_user_status` (`user_id`,`status`),
  ADD KEY `idx_core_membership_unit` (`unit_id`),
  ADD KEY `idx_core_membership_org_unit` (`organization_id`,`unit_id`);

--
-- Indexes for table `core_organization_membership_units`
--
ALTER TABLE `core_organization_membership_units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_membership_unit` (`membership_id`,`organization_unit_id`),
  ADD UNIQUE KEY `uq_membership_single_default` (`default_membership_id`),
  ADD KEY `idx_membership_units_unit` (`organization_unit_id`),
  ADD KEY `idx_membership_units_default` (`membership_id`,`is_default`),
  ADD KEY `idx_membership_units_org_membership` (`organization_id`,`membership_id`),
  ADD KEY `idx_membership_units_org_unit` (`organization_id`,`organization_unit_id`);

--
-- Indexes for table `core_organization_units`
--
ALTER TABLE `core_organization_units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_core_unit_org_code` (`organization_id`,`code`),
  ADD UNIQUE KEY `uq_core_unit_org_id` (`organization_id`,`id`),
  ADD KEY `idx_core_unit_parent` (`parent_id`),
  ADD KEY `idx_core_unit_org_status` (`organization_id`,`status`),
  ADD KEY `idx_core_unit_org_parent` (`organization_id`,`parent_id`);

--
-- Indexes for table `developer_recovery_audits`
--
ALTER TABLE `developer_recovery_audits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_recovery_audit_actor_time` (`actor_user_id`,`created_at`),
  ADD KEY `idx_recovery_audit_event_time` (`event`,`created_at`);

--
-- Indexes for table `developer_recovery_sessions`
--
ALTER TABLE `developer_recovery_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_recovery_user_status_expiry` (`user_id`,`status`,`expires_at`),
  ADD KEY `idx_recovery_totp_counter` (`totp_counter`);

--
-- Indexes for table `developer_recovery_totp`
--
ALTER TABLE `developer_recovery_totp`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_developer_recovery_totp_user` (`user_id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menu_groups`
--
ALTER TABLE `menu_groups`
  ADD PRIMARY KEY (`menu_id`,`group_name`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `route_registry`
--
ALTER TABLE `route_registry`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_route_registry_endpoint` (`endpoint`),
  ADD KEY `idx_route_registry_module` (`module`),
  ADD KEY `idx_route_registry_controller` (`controller`),
  ADD KEY `idx_route_registry_status` (`is_discovered`,`is_routable`,`is_allowed`);

--
-- Indexes for table `route_registry_menus`
--
ALTER TABLE `route_registry_menus`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_route_registry_menus_route` (`route_id`);

--
-- Indexes for table `route_registry_permissions`
--
ALTER TABLE `route_registry_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_route_registry_permission` (`route_id`,`permission`),
  ADD KEY `idx_route_registry_permission` (`permission`);

--
-- Indexes for table `route_registry_verbs`
--
ALTER TABLE `route_registry_verbs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_route_registry_verb` (`route_id`,`http_verb`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`,`ip_address`),
  ADD KEY `ci_sessions_timestamp` (`timestamp`),
  ADD KEY `id` (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `storage_files`
--
ALTER TABLE `storage_files`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `disk_storage_key` (`disk`,`storage_key`),
  ADD KEY `organization_id` (`organization_id`),
  ADD KEY `uploaded_by` (`uploaded_by`),
  ADD KEY `status` (`status`),
  ADD KEY `checksum` (`checksum`);

--
-- Indexes for table `storage_file_relations`
--
ALTER TABLE `storage_file_relations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_relation_active` (`file_id`,`module`,`entity_type`,`entity_id`,`purpose`,`is_active`),
  ADD KEY `file_id` (`file_id`),
  ADD KEY `module_entity_type_entity_id` (`module`,`entity_type`,`entity_id`),
  ADD KEY `purpose` (`purpose`);

--
-- Indexes for table `tbl_email_templates`
--
ALTER TABLE `tbl_email_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_email_templates_code` (`code`),
  ADD KEY `idx_email_templates_category` (`category`),
  ADD KEY `idx_email_templates_channel_active` (`channel`,`is_active`),
  ADD KEY `idx_email_templates_active` (`is_active`);

--
-- Indexes for table `tbl_settings`
--
ALTER TABLE `tbl_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_settings_scope_name` (`organization_id`,`unit_id`,`name`),
  ADD KEY `updated_by` (`updated_by`),
  ADD KEY `idx_settings_scope` (`organization_id`,`unit_id`,`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `user_organizations`
--
ALTER TABLE `user_organizations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_organizations_user` (`user_id`),
  ADD KEY `idx_user_organizations_unit` (`organization_unit_id`),
  ADD KEY `idx_user_organizations_status` (`status`),
  ADD KEY `idx_user_organizations_period` (`user_id`,`tanggal_mulai`,`tanggal_selesai`);

--
-- Indexes for table `user_positions`
--
ALTER TABLE `user_positions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_positions_user` (`user_id`),
  ADD KEY `idx_user_positions_position` (`position_id`),
  ADD KEY `idx_user_positions_unit` (`organization_unit_id`),
  ADD KEY `idx_user_positions_atasan` (`atasan_user_id`),
  ADD KEY `idx_user_positions_status` (`status`),
  ADD KEY `idx_user_positions_period` (`user_id`,`tanggal_mulai`,`tanggal_selesai`);

--
-- Indexes for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_profiles_user` (`user_id`),
  ADD UNIQUE KEY `uq_user_profiles_nomor_pegawai` (`nomor_pegawai`);

--
-- Indexes for table `user_profile_photos`
--
ALTER TABLE `user_profile_photos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_profile_photos_user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_access_tokens`
--
ALTER TABLE `auth_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `auth_groups`
--
ALTER TABLE `auth_groups`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `auth_identities`
--
ALTER TABLE `auth_identities`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `auth_logins`
--
ALTER TABLE `auth_logins`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=157;

--
-- AUTO_INCREMENT for table `auth_permissions`
--
ALTER TABLE `auth_permissions`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `auth_permissions_users`
--
ALTER TABLE `auth_permissions_users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_rbac_audit_logs`
--
ALTER TABLE `auth_rbac_audit_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_remember_tokens`
--
ALTER TABLE `auth_remember_tokens`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_token_logins`
--
ALTER TABLE `auth_token_logins`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=655;

--
-- AUTO_INCREMENT for table `core_organizations`
--
ALTER TABLE `core_organizations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `core_organization_memberships`
--
ALTER TABLE `core_organization_memberships`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `core_organization_membership_units`
--
ALTER TABLE `core_organization_membership_units`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `core_organization_units`
--
ALTER TABLE `core_organization_units`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `developer_recovery_audits`
--
ALTER TABLE `developer_recovery_audits`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `developer_recovery_sessions`
--
ALTER TABLE `developer_recovery_sessions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `developer_recovery_totp`
--
ALTER TABLE `developer_recovery_totp`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=318;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `route_registry`
--
ALTER TABLE `route_registry`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=373;

--
-- AUTO_INCREMENT for table `route_registry_menus`
--
ALTER TABLE `route_registry_menus`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `route_registry_permissions`
--
ALTER TABLE `route_registry_permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=140;

--
-- AUTO_INCREMENT for table `route_registry_verbs`
--
ALTER TABLE `route_registry_verbs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=170;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `storage_files`
--
ALTER TABLE `storage_files`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `storage_file_relations`
--
ALTER TABLE `storage_file_relations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_email_templates`
--
ALTER TABLE `tbl_email_templates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `tbl_settings`
--
ALTER TABLE `tbl_settings`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_organizations`
--
ALTER TABLE `user_organizations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_positions`
--
ALTER TABLE `user_positions`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_profiles`
--
ALTER TABLE `user_profiles`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_profile_photos`
--
ALTER TABLE `user_profile_photos`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_groups_permissions`
--
ALTER TABLE `auth_groups_permissions`
  ADD CONSTRAINT `fk_agp_group` FOREIGN KEY (`group_id`) REFERENCES `auth_groups` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_agp_permission` FOREIGN KEY (`permission_id`) REFERENCES `auth_permissions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  ADD CONSTRAINT `auth_groups_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_identities`
--
ALTER TABLE `auth_identities`
  ADD CONSTRAINT `auth_identities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_permissions_users`
--
ALTER TABLE `auth_permissions_users`
  ADD CONSTRAINT `auth_permissions_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_rbac_audit_logs`
--
ALTER TABLE `auth_rbac_audit_logs`
  ADD CONSTRAINT `fk_rbac_audit_actor` FOREIGN KEY (`actor_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rbac_audit_target` FOREIGN KEY (`target_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `auth_remember_tokens`
--
ALTER TABLE `auth_remember_tokens`
  ADD CONSTRAINT `auth_remember_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `core_organization_memberships`
--
ALTER TABLE `core_organization_memberships`
  ADD CONSTRAINT `fk_core_memberships_legacy_unit_org` FOREIGN KEY (`organization_id`,`unit_id`) REFERENCES `core_organization_units` (`organization_id`, `id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_core_memberships_organization` FOREIGN KEY (`organization_id`) REFERENCES `core_organizations` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_core_memberships_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `core_organization_membership_units`
--
ALTER TABLE `core_organization_membership_units`
  ADD CONSTRAINT `fk_core_membership_units_membership_org` FOREIGN KEY (`organization_id`,`membership_id`) REFERENCES `core_organization_memberships` (`organization_id`, `id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_core_membership_units_unit_org` FOREIGN KEY (`organization_id`,`organization_unit_id`) REFERENCES `core_organization_units` (`organization_id`, `id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `core_organization_units`
--
ALTER TABLE `core_organization_units`
  ADD CONSTRAINT `fk_core_units_organization` FOREIGN KEY (`organization_id`) REFERENCES `core_organizations` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_core_units_parent_org` FOREIGN KEY (`organization_id`,`parent_id`) REFERENCES `core_organization_units` (`organization_id`, `id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `menu_groups`
--
ALTER TABLE `menu_groups`
  ADD CONSTRAINT `menu_groups_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `route_registry_menus`
--
ALTER TABLE `route_registry_menus`
  ADD CONSTRAINT `fk_route_registry_menus_route` FOREIGN KEY (`route_id`) REFERENCES `route_registry` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `route_registry_permissions`
--
ALTER TABLE `route_registry_permissions`
  ADD CONSTRAINT `fk_route_registry_permissions_route` FOREIGN KEY (`route_id`) REFERENCES `route_registry` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `route_registry_verbs`
--
ALTER TABLE `route_registry_verbs`
  ADD CONSTRAINT `fk_route_registry_verbs_route` FOREIGN KEY (`route_id`) REFERENCES `route_registry` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD CONSTRAINT `fk_user_profiles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
