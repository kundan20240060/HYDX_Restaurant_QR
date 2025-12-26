-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 26, 2025 at 10:07 AM
-- Server version: 8.3.0
-- PHP Version: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hydx_qr`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int DEFAULT '1',
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `status`, `type`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Starter', 1, '0', '2025-11-27 10:02:53', '2025-11-27 10:02:53', NULL),
(2, 'Main Course', 1, '0', '2025-11-27 10:03:05', '2025-11-27 10:03:05', NULL),
(3, 'Desert', 1, '0', '2025-11-27 10:04:51', '2025-11-27 10:04:51', NULL),
(4, 'Soupe', 1, '1', '2025-11-27 10:07:14', '2025-11-27 10:07:14', NULL),
(5, 'Paneer', 1, '2', '2025-11-27 10:07:24', '2025-11-27 10:07:24', NULL),
(6, 'Sweet', 1, '3', '2025-11-27 10:07:31', '2025-11-27 10:07:31', NULL),
(7, 'Tikka', 1, '1', '2025-11-27 10:38:58', '2025-11-27 10:38:58', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

DROP TABLE IF EXISTS `companies`;
CREATE TABLE IF NOT EXISTS `companies` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(121) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `addrBnm` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `addrBno` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `addrFlno` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `addrLoc` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `addrPncd` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `addrSt` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `BlkStatus` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DtDReg` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DtReg` date DEFAULT NULL,
  `Gstin` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `LegalName` varchar(121) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `StateCode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TradeName` varchar(121) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `TxpType` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gstStatus` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_address` varchar(121) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_pincode` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `billing_state_code` int DEFAULT NULL,
  `billing_state` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
CREATE TABLE IF NOT EXISTS `customers` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `guest_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `first_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_proof` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proof_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proof` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `allergic_to` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pincode` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gst_number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_address` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_pincode` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_state` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
CREATE TABLE IF NOT EXISTS `departments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_links`
--

DROP TABLE IF EXISTS `email_links`;
CREATE TABLE IF NOT EXISTS `email_links` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `magic_link` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_links_email_unique` (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_otps`
--

DROP TABLE IF EXISTS `email_otps`;
CREATE TABLE IF NOT EXISTS `email_otps` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `otp` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_otps_email_unique` (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `features`
--

DROP TABLE IF EXISTS `features`;
CREATE TABLE IF NOT EXISTS `features` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hotlr_configurations`
--

DROP TABLE IF EXISTS `hotlr_configurations`;
CREATE TABLE IF NOT EXISTS `hotlr_configurations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(90) DEFAULT NULL,
  `address` varchar(91) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `restaurant_area` varchar(50) DEFAULT NULL,
  `invoice_prefix` varchar(10) DEFAULT NULL,
  `suffix_length` int DEFAULT '4',
  `invoice_no` int DEFAULT '1',
  `state` varchar(50) DEFAULT NULL,
  `pincode` int DEFAULT NULL,
  `gst` varchar(25) DEFAULT NULL,
  `mobile` varchar(25) DEFAULT NULL,
  `email` varchar(25) DEFAULT NULL,
  `country` varchar(91) DEFAULT NULL,
  `website` varchar(91) DEFAULT NULL,
  `audit_start` varchar(10) DEFAULT NULL,
  `audit_end` varchar(10) DEFAULT NULL,
  `duration` int DEFAULT '0',
  `einvoice_url` varchar(100) DEFAULT NULL,
  `einvoice_email` varchar(50) DEFAULT NULL,
  `einvoice_username` varchar(50) DEFAULT NULL,
  `einvoice_password` varchar(50) DEFAULT NULL,
  `einvoice_ipaddress` varchar(20) DEFAULT NULL,
  `einvoice_clientid` varchar(100) DEFAULT NULL,
  `einvoice_clientsecret` varchar(100) DEFAULT NULL,
  `einvoice_gst` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `einvoice_token_expiry` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `einvoice_authtoken` varchar(100) DEFAULT NULL,
  `status` varchar(25) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `hotlr_configurations`
--

INSERT INTO `hotlr_configurations` (`id`, `name`, `address`, `city`, `logo`, `restaurant_area`, `invoice_prefix`, `suffix_length`, `invoice_no`, `state`, `pincode`, `gst`, `mobile`, `email`, `country`, `website`, `audit_start`, `audit_end`, `duration`, `einvoice_url`, `einvoice_email`, `einvoice_username`, `einvoice_password`, `einvoice_ipaddress`, `einvoice_clientid`, `einvoice_clientsecret`, `einvoice_gst`, `einvoice_token_expiry`, `einvoice_authtoken`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Hydx', 'TEst, Begusarai', 'Begusai', 'logo_dark.png', 'Garden,Top', 'HYDX2025', 4, 1, 'Bihar', 844120, '0AJJPS4638J2Z0', '1234567890', 'hydx@gmail.com', 'India', 'hydx.in', '22:00', '02:00', 4, 'https://apisandbox.whitebooks.in/', 'aditya@techiesquad.com', 'BVMGSP', 'Wbooks@0142', '103.120.57.10', 'EINS9db66cf0-0222-47e1-93be-554ae322ff61', 'EINS69c0d865-9464-4bd1-b7f3-7dfdb5bb49b8', '29AAGCB1286Q000', '2025-11-24 12:20:36', '1Xx8V8MLXxPTgptGaKyk7zFPm', '1', NULL, '2025-11-24 19:13:15', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `inventory_management`
--

DROP TABLE IF EXISTS `inventory_management`;
CREATE TABLE IF NOT EXISTS `inventory_management` (
  `id` int NOT NULL AUTO_INCREMENT,
  `item_id` int DEFAULT NULL,
  `item_name` varchar(100) DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `txn_date` date DEFAULT NULL,
  `qty_in` double NOT NULL DEFAULT '0',
  `qty_out` double NOT NULL DEFAULT '0',
  `balance` double NOT NULL DEFAULT '0',
  `status` int DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
CREATE TABLE IF NOT EXISTS `items` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uom` int DEFAULT NULL,
  `price` double NOT NULL DEFAULT '0',
  `offer_price` double NOT NULL DEFAULT '0',
  `gst` float NOT NULL DEFAULT '0',
  `gst_amount` double NOT NULL DEFAULT '0',
  `total` double NOT NULL DEFAULT '0',
  `category` int DEFAULT NULL,
  `sub_category` int DEFAULT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `label` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `only_internal` int NOT NULL DEFAULT '0',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `code`, `name`, `uom`, `price`, `offer_price`, `gst`, `gst_amount`, `total`, `category`, `sub_category`, `image`, `type`, `label`, `only_internal`, `description`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '001', 'Tamato Soupe', 2, 200, 0, 0, 0, 200, 1, 4, '1764239233.jpg', 'Veg', '1', 0, 'new item', 1, '2025-11-27 10:27:13', '2025-11-27 10:27:13', NULL),
(2, '002', 'Manchow Soupe', 2, 250, 225, 0, 0, 225, 1, 4, '1764239627.jpg', 'Veg', '2', 0, 'new arrival', 1, '2025-11-27 10:33:47', '2025-11-27 10:33:47', NULL),
(3, '004', 'Paneer Karahi', 2, 300, 0, 0, 0, 300, 2, 5, '1764240476.jpg', 'Veg', '8', 0, 'good taste', 1, '2025-11-27 10:44:59', '2025-11-27 10:47:56', NULL),
(4, '003', 'Paneer Tikka', 2, 150, 0, 0, 0, 150, 1, 7, '1764240680.jpg', 'Veg', '7', 0, 'good taste', 1, '2025-11-27 10:51:20', '2025-11-27 10:51:20', NULL),
(5, '005', 'Paneer Pyaza', 2, 300, 0, 0, 0, 300, 2, 5, '1764240839.jpg', 'Veg', '10', 0, 'good taste', 1, '2025-11-27 10:53:59', '2025-11-27 11:42:19', NULL),
(6, '006', 'Paneer Butter Masala', 2, 250, 0, 0, 0, 250, 2, 5, '1764243805.jpg', 'Veg', '9', 0, 'good taste', 1, '2025-11-27 11:43:25', '2025-11-28 05:08:07', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `item_addons`
--

DROP TABLE IF EXISTS `item_addons`;
CREATE TABLE IF NOT EXISTS `item_addons` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `item_id` int DEFAULT NULL,
  `addon_item_id` int DEFAULT NULL,
  `variation` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` double NOT NULL DEFAULT '0',
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `item_addons`
--

INSERT INTO `item_addons` (`id`, `item_id`, `addon_item_id`, `variation`, `price`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 6, 2, '2', 200, 1, '2025-11-28 05:08:07', '2025-11-28 05:08:07', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `item_attributes`
--

DROP TABLE IF EXISTS `item_attributes`;
CREATE TABLE IF NOT EXISTS `item_attributes` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Item',
  `allow_multiple` int DEFAULT '0',
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `item_attributes`
--

INSERT INTO `item_attributes` (`id`, `name`, `type`, `allow_multiple`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Pieces', '0', 0, 1, '2025-11-27 10:08:11', '2025-11-27 10:16:41', NULL),
(2, 'pcs', '1', 0, 1, '2025-11-27 10:16:57', '2025-11-27 10:16:57', NULL),
(3, 'Kilo Gram', '0', 0, 1, '2025-11-27 10:17:15', '2025-11-27 10:17:15', NULL),
(4, 'kgs', '3', 0, 1, '2025-11-27 10:19:15', '2025-11-27 10:19:15', NULL),
(5, 'Plates', '0', 0, 1, '2025-11-27 10:43:31', '2025-11-27 10:43:31', NULL),
(6, 'Plate', '5', 0, 1, '2025-11-27 10:43:51', '2025-11-28 08:58:02', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `item_extras`
--

DROP TABLE IF EXISTS `item_extras`;
CREATE TABLE IF NOT EXISTS `item_extras` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `item_id` int DEFAULT NULL,
  `new_item_id` int DEFAULT NULL,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` double NOT NULL DEFAULT '0',
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `item_labels`
--

DROP TABLE IF EXISTS `item_labels`;
CREATE TABLE IF NOT EXISTS `item_labels` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `item_id` int DEFAULT NULL,
  `label_id` int DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `item_labels`
--

INSERT INTO `item_labels` (`id`, `item_id`, `label_id`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 1, '2025-11-27 10:27:13', '2025-11-27 10:27:13', NULL),
(2, 2, 2, 1, '2025-11-27 10:33:47', '2025-11-27 10:33:47', NULL),
(3, 3, 7, 0, '2025-11-27 10:44:59', '2025-11-27 10:47:56', NULL),
(4, 3, 8, 1, '2025-11-27 10:47:56', '2025-11-27 10:47:56', NULL),
(5, 4, 7, 1, '2025-11-27 10:51:20', '2025-11-27 10:51:20', NULL),
(6, 5, 10, 1, '2025-11-27 10:53:59', '2025-11-27 11:42:19', NULL),
(7, 6, 9, 1, '2025-11-27 11:43:25', '2025-11-28 05:08:07', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `item_require_materials`
--

DROP TABLE IF EXISTS `item_require_materials`;
CREATE TABLE IF NOT EXISTS `item_require_materials` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `item_id` int DEFAULT NULL,
  `material_id` int DEFAULT NULL,
  `qty` int NOT NULL DEFAULT '1',
  `uom` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `item_variations`
--

DROP TABLE IF EXISTS `item_variations`;
CREATE TABLE IF NOT EXISTS `item_variations` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `item_id` int DEFAULT NULL,
  `attribute_id` int DEFAULT NULL,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` double NOT NULL DEFAULT '0',
  `type` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `item_variations`
--

INSERT INTO `item_variations` (`id`, `item_id`, `attribute_id`, `name`, `price`, `type`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 'Pcs', 10, '2', 1, '2025-11-27 10:27:13', '2025-11-27 10:27:13', NULL),
(2, 2, 1, 'Pcs', 200, '2', 1, '2025-11-27 10:33:47', '2025-11-27 10:33:47', NULL),
(3, 3, 5, 'Plate', 100, '6', 1, '2025-11-27 10:44:59', '2025-11-27 10:47:56', NULL),
(4, 4, 1, 'Pcs', 10, '2', 1, '2025-11-27 10:51:20', '2025-11-27 10:51:20', NULL),
(5, 5, 5, 'Plate', 100, '6', 1, '2025-11-27 10:53:59', '2025-11-27 11:42:19', NULL),
(6, 6, 5, 'Plate', 150, '6', 1, '2025-11-27 11:43:25', '2025-11-28 05:08:07', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `kots`
--

DROP TABLE IF EXISTS `kots`;
CREATE TABLE IF NOT EXISTS `kots` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `menu_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `menu_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kot_id` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reserve_room_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `order_time` datetime DEFAULT NULL,
  `total_item_qty` int NOT NULL DEFAULT '0',
  `note` varchar(121) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_complimentary` int NOT NULL DEFAULT '0',
  `waiter_id` int DEFAULT NULL,
  `apply_coupon` int NOT NULL DEFAULT '0',
  `coupon_code` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coupon_id` int DEFAULT NULL,
  `coupon_amount` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `total` double NOT NULL DEFAULT '0',
  `discount_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_value` int DEFAULT '0',
  `sub_total` double NOT NULL DEFAULT '0',
  `total_gst` double NOT NULL DEFAULT '0',
  `adjustment` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `grand_total` double NOT NULL DEFAULT '0',
  `total_paid` double NOT NULL DEFAULT '0',
  `payment_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `card_number` varchar(121) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upi_type` int DEFAULT NULL,
  `reference_number` int DEFAULT NULL,
  `contact_person_name` varchar(121) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_person_mobile` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_person_email` int DEFAULT NULL,
  `order_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `cancel_at` timestamp NULL DEFAULT NULL,
  `cancel_reason` varchar(91) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bill_by` int DEFAULT NULL,
  `narration` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kots`
--

INSERT INTO `kots` (`id`, `menu_type`, `menu_id`, `kot_id`, `reserve_room_id`, `type`, `type_number`, `date`, `order_time`, `total_item_qty`, `note`, `is_complimentary`, `waiter_id`, `apply_coupon`, `coupon_code`, `coupon_id`, `coupon_amount`, `total`, `discount_type`, `discount_value`, `sub_total`, `total_gst`, `adjustment`, `grand_total`, `total_paid`, `payment_type`, `card_number`, `upi_type`, `reference_number`, `contact_person_name`, `contact_person_mobile`, `contact_person_email`, `order_status`, `cancel_at`, `cancel_reason`, `bill_by`, `narration`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, NULL, NULL, '7fea6314575ddf6', '', 'Table', 'T1', '2025-11-27', '2025-11-27 17:11:52', 0, NULL, 0, 1, 0, NULL, NULL, '0', 450, 'percent', NULL, 450, 0, '0', 450, 450, 'Cash', NULL, NULL, NULL, NULL, NULL, NULL, 'Delivered', NULL, NULL, 1, NULL, '1', '2025-11-27 11:44:52', '2025-11-28 06:41:50', NULL),
(2, NULL, 'T28c8edde3d61a0411511d3b1866f0636', '63629ce1f43a58a', '', 'Table', '1', '2025-11-28', '2025-11-28 14:21:09', 1, NULL, 0, 1, 0, NULL, NULL, '0', 200, NULL, 0, 200, 0, '0', 200, 0, 'Due', NULL, NULL, NULL, NULL, NULL, NULL, 'Cancelled', '2025-11-28 10:35:51', 'eeee', 1, NULL, '1', '2025-11-28 08:51:09', '2025-11-28 10:35:51', NULL),
(3, NULL, 'T28c8edde3d61a0411511d3b1866f0636', '349b3565604df72', '', 'Table', '1', '2025-11-28', '2025-11-28 16:08:10', 1, NULL, 0, 1, 0, NULL, NULL, '0', 200, NULL, 0, 200, 0, '0', 200, 0, 'Due', NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', NULL, NULL, 1, NULL, '1', '2025-11-28 10:38:10', '2025-11-28 10:39:11', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `kot_items`
--

DROP TABLE IF EXISTS `kot_items`;
CREATE TABLE IF NOT EXISTS `kot_items` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `kot_id` int DEFAULT NULL,
  `item_id` int DEFAULT NULL,
  `item_name` varchar(121) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` int NOT NULL DEFAULT '0',
  `price` double NOT NULL DEFAULT '0',
  `total` double NOT NULL DEFAULT '0',
  `gst` double NOT NULL DEFAULT '0',
  `gst_amount` double NOT NULL DEFAULT '0',
  `grand_amount` double NOT NULL DEFAULT '0',
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kot_items`
--

INSERT INTO `kot_items` (`id`, `kot_id`, `item_id`, `item_name`, `qty`, `price`, `total`, `gst`, `gst_amount`, `grand_amount`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 2, 'Manchow Soupe', 2, 225, 450, 0, 0, 1350, 1, '2025-11-27 11:44:52', '2025-11-28 06:41:50', NULL),
(2, 1, 5, 'Paneer Pyaza', 1, 0, 0, 0, 0, 0, 1, '2025-11-27 11:44:52', '2025-11-28 06:41:50', NULL),
(4, 2, 3, 'Tamato Soupe', 1, 200, 200, 0, 0, 200, 1, '2025-11-28 08:53:54', '2025-11-28 09:51:07', NULL),
(6, 3, 5, 'Tamato Soupe', 1, 200, 200, 0, 0, 200, 1, '2025-11-28 10:39:11', '2025-11-28 10:39:11', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `labels`
--

DROP TABLE IF EXISTS `labels`;
CREATE TABLE IF NOT EXISTS `labels` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `labels`
--

INSERT INTO `labels` (`id`, `name`, `image`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Spicy', '1744363857.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(2, 'Mild', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(3, 'Extra Spicy', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(4, 'Sweet', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(5, 'Tangy', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(6, 'Savory', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(7, 'Best Seller', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(8, 'Chef’s Special', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(9, 'Recommended', '1744363802.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(10, 'Signature Dish', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(11, 'New Arrival', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(12, 'Limited Edition', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(13, 'Most Popular', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(14, 'Vegan', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(15, 'Vegetarian', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(16, 'Gluten-Free', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(17, 'Keto-Friendly', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(18, 'Low Calorie', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(19, 'Organic', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(20, 'Dairy-Free', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(21, 'Family Size', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(22, 'Single Serving', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(23, 'Combo Meal', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(24, 'Kids’ Special', '1744363873.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(25, 'Chicken Special', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(26, 'Seafood Special', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(27, 'Beef Special', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(28, 'Vegetarian Delight', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(29, 'Seasonal Special', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(30, 'Festival Offer', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(31, 'Happy Hour', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL),
(32, 'Discount / Offer', '1744363774.png', 1, '2025-09-04 10:43:08', '2025-09-04 10:43:08', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `measurements`
--

DROP TABLE IF EXISTS `measurements`;
CREATE TABLE IF NOT EXISTS `measurements` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `short_name` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `child_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `child_symbol` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `conversion` int NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `measurements`
--

INSERT INTO `measurements` (`id`, `name`, `short_name`, `child_name`, `child_symbol`, `conversion`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Pieces', 'Pcs', '', '', 0, 1, '2025-11-27 10:23:05', '2025-11-27 10:23:08', NULL),
(2, 'Plates', 'Plate', '', '', 0, 1, '2025-11-27 10:23:05', '2025-11-27 10:23:08', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(7, '2024_12_03_094941_create_email_links_table', 2),
(8, '2024_12_03_100311_create_email_otps_table', 2),
(9, '2024_12_03_102714_create_settings_table', 3),
(10, '2024_12_03_102910_create_reservations_table', 4),
(11, '2024_12_03_105259_create_reservation_rooms_table', 5),
(13, '2024_12_09_072630_create_room_closures_table', 6),
(15, '2024_12_17_103806_create_room_categories_table', 7),
(16, '2024_12_18_093353_create_room_type_names_table', 8),
(18, '2024_12_20_114006_create_room_views_table', 9),
(20, '2025_01_07_102046_create_room_types_table', 10),
(22, '2025_01_08_084507_create_bed_types_table', 11),
(23, '2025_01_08_095820_create_facilitie_amenities_table', 12),
(24, '2025_01_15_114332_create_roomtype_images_table', 13),
(25, '2025_01_20_100938_create_reservation_payment_table', 14),
(26, '2025_01_20_100938_create_reservation_payments_table', 15),
(27, '2025_01_21_111851_create_room_guests_table', 15),
(28, '2025_01_31_113540_create_room_numbers_table', 16),
(29, '2025_02_06_083741_create_activity_logs_table', 17),
(30, '2025_02_12_090605_create_roomclose_dates_table', 18),
(31, '2025_04_30_102228_create_tax_categories_table', 19),
(32, '2025_04_30_123836_create_payment_methods_table', 20),
(33, '2025_05_02_115037_create_modules_tables', 21),
(34, '2025_05_02_120549_create_modules_table', 22),
(35, '2025_05_07_095619_create_kots_table', 23),
(36, '2025_05_07_103738_create_kot_items_table', 24),
(37, '2025_05_16_120727_create_unit_of_measurement_partners_table', 25),
(38, '2025_06_26_112445_closer_reasons_table', 26),
(39, '2025_04_07_045604_create_item_labels_table', 27),
(40, '2025_07_10_130925_create_room_bed_configurations', 28),
(41, '2025_07_31_131603_create_invoices', 29),
(42, '2025_07_31_131644_create_invoice_room_details', 30),
(43, '2025_08_06_072646_create_audit_reports_table', 31),
(44, '2025_08_08_115958_create_events_table', 32),
(45, '2025_08_08_120203_create_features_table', 33),
(46, '2025_08_08_120305_create_accesories_table', 34),
(47, '2025_08_08_120551_create_accessories_table', 35),
(48, '2025_08_08_120657_create_halls_table', 36),
(49, '2025_08_08_121129_create_banquet_bookings_table', 37),
(50, '2025_08_08_123240_create_banquet_menu_items_table', 38),
(51, '2025_08_08_123301_create_banquet_accesories_table', 39),
(52, '2025_08_19_114430_create_payment_receiveds_table', 40),
(53, '2025_09_09_111447_create_advance_amounts_table', 41);

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

DROP TABLE IF EXISTS `modules`;
CREATE TABLE IF NOT EXISTS `modules` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `module` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bill_name` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `isTaxable` int NOT NULL DEFAULT '0',
  `status` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`id`, `module`, `bill_name`, `isTaxable`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Rooms', 'RES', 1, 1, '2025-05-02 19:07:21', '2025-05-02 13:48:02', NULL),
(2, 'Restaurant', 'KOT', 1, 1, '2025-05-02 19:07:21', '2025-05-02 13:48:04', NULL),
(3, 'Banquet', 'BQT', 1, 1, '2025-09-04 17:02:35', '2025-09-04 17:02:38', NULL),
(4, 'Event', 'EVT', 1, 1, '2025-09-04 17:02:35', '2025-09-04 17:02:38', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `module_permissions`
--

DROP TABLE IF EXISTS `module_permissions`;
CREATE TABLE IF NOT EXISTS `module_permissions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `module_id` int DEFAULT NULL,
  `module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `module_option` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `module_permissions`
--

INSERT INTO `module_permissions` (`id`, `module_id`, `module`, `module_option`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Reservation', 'Reservation View', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(2, 1, 'Reservation', 'Reservation Add', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(3, 1, 'Reservation', 'Reservation Update', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(4, 1, 'Reservation', 'Reservation Cancel', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(5, 2, 'Kot', 'Kot View', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(6, 2, 'Kot', 'Kot Generate', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(7, 2, 'Kot', 'Kot Edit', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(8, 2, 'Kot', 'Kot Delete', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(9, 3, 'Kitchen', 'Kitchen Full Permission', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(10, 4, 'Store', 'Store Full Permission', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(11, 5, 'Banquet', 'Banquet View', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(12, 5, 'Banquet', 'Banquet Booking Add', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(13, 5, 'Banquet', 'Banquet Booking Edit', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(14, 5, 'Banquet', 'Banquet Booking Delete', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(15, 5, 'Banquet', 'Banquet Booking Collect Payment', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(16, 5, 'Banquet', 'Banquet Hall View', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(17, 5, 'Banquet', 'Banquet Hall Add', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(18, 5, 'Banquet', 'Banquet Hall Edit', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(19, 5, 'Banquet', 'Banquet Hall Delete', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(20, 6, 'Night Audit', 'Night Audit Full Permission', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(21, 7, 'Setting', 'Setting View', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(22, 7, 'Setting', 'Setting Add', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(23, 7, 'Setting', 'Setting Edit', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(24, 7, 'Setting', 'Setting Delete', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL),
(25, 8, 'Report', 'Report Full Permission', 1, NULL, NULL, NULL),
(26, 7, 'Setting', 'General Setting', 1, '2025-11-20 09:36:36', '2025-11-20 09:36:36', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

DROP TABLE IF EXISTS `payment_methods`;
CREATE TABLE IF NOT EXISTS `payment_methods` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Cash', 1, '2025-11-28 08:58:28', '2025-11-28 08:58:28', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payment_receiveds`
--

DROP TABLE IF EXISTS `payment_receiveds`;
CREATE TABLE IF NOT EXISTS `payment_receiveds` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type_id` int DEFAULT NULL,
  `payment_mode` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `txn_number` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` double NOT NULL DEFAULT '0',
  `received_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `tokenable_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_inward_logs`
--

DROP TABLE IF EXISTS `purchase_inward_logs`;
CREATE TABLE IF NOT EXISTS `purchase_inward_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `purchase_item_id` int DEFAULT NULL,
  `purchase_id` varchar(30) DEFAULT NULL,
  `item_id` int DEFAULT NULL,
  `total_qty` double NOT NULL DEFAULT '0',
  `expiry_date` date DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_item_details`
--

DROP TABLE IF EXISTS `purchase_item_details`;
CREATE TABLE IF NOT EXISTS `purchase_item_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `purchase_id` varchar(30) DEFAULT NULL,
  `item_id` int DEFAULT NULL,
  `expected_qty` int DEFAULT '0',
  `received_qty` int DEFAULT '0',
  `unit` varchar(11) DEFAULT NULL,
  `order_status` varchar(22) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'Pending',
  `status` int DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

DROP TABLE IF EXISTS `purchase_orders`;
CREATE TABLE IF NOT EXISTS `purchase_orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `purchase_id` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `vendor_id` int DEFAULT NULL,
  `total_qty` double NOT NULL DEFAULT '0',
  `status` varchar(22) DEFAULT 'Pending',
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `raw_materials`
--

DROP TABLE IF EXISTS `raw_materials`;
CREATE TABLE IF NOT EXISTS `raw_materials` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `manufacturer_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uom` int DEFAULT NULL,
  `qty` int DEFAULT NULL,
  `min_qty` int NOT NULL DEFAULT '1',
  `max_qty` int DEFAULT NULL,
  `expiry_days` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `raw_materials`
--

INSERT INTO `raw_materials` (`id`, `code`, `name`, `manufacturer_name`, `uom`, `qty`, `min_qty`, `max_qty`, `expiry_days`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'A11', 'Tamato', NULL, 1, NULL, 2, 20, NULL, 1, '2025-11-28 08:57:52', '2025-11-28 08:57:52', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

DROP TABLE IF EXISTS `states`;
CREATE TABLE IF NOT EXISTS `states` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gst_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stocks`
--

DROP TABLE IF EXISTS `stocks`;
CREATE TABLE IF NOT EXISTS `stocks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `expiry_date` date DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `item_id` int DEFAULT NULL,
  `qty` double NOT NULL DEFAULT '0',
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `store_requests`
--

DROP TABLE IF EXISTS `store_requests`;
CREATE TABLE IF NOT EXISTS `store_requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `str_no` varchar(30) DEFAULT NULL,
  `item_id` int DEFAULT NULL,
  `expected_qty` double NOT NULL DEFAULT '0',
  `received_qty` double NOT NULL DEFAULT '0',
  `unit` int DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `request_from` int DEFAULT NULL,
  `date_of_transfer` timestamp NULL DEFAULT NULL,
  `status` int DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `store_return_requests`
--

DROP TABLE IF EXISTS `store_return_requests`;
CREATE TABLE IF NOT EXISTS `store_return_requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `str_no` varchar(30) DEFAULT NULL,
  `store_return_id` int DEFAULT NULL,
  `item_id` int DEFAULT NULL,
  `qty` double NOT NULL DEFAULT '0',
  `unit` int DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `request_from` int DEFAULT NULL,
  `reason` text,
  `status` int DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tables`
--

DROP TABLE IF EXISTS `tables`;
CREATE TABLE IF NOT EXISTS `tables` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `number` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `area` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qr_code` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `random_code` varchar(91) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tables`
--

INSERT INTO `tables` (`id`, `number`, `capacity`, `area`, `qr_code`, `status`, `random_code`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'T1', 4, 'Garden', '1764237691_1.svg', 1, '28c8edde3d61a0411511d3b1866f0636', '2025-11-27 10:01:31', '2025-11-27 10:01:32', NULL),
(2, 'T2', 2, 'Garden', '1764237701_2.svg', 1, '665f644e43731ff9db3d341da5c827e1', '2025-11-27 10:01:41', '2025-11-27 10:01:41', NULL),
(3, 'T3', 4, 'Top', '1764237718_3.svg', 1, '38026ed22fc1a91d92b5d2ef93540f20', '2025-11-27 10:01:58', '2025-11-27 10:01:58', NULL),
(4, 'T3', 2, 'Garden', '1764237742_4.svg', 1, '011ecee7d295c066ae68d4396215c3d0', '2025-11-27 10:02:22', '2025-11-27 10:02:22', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tax_categories`
--

DROP TABLE IF EXISTS `tax_categories`;
CREATE TABLE IF NOT EXISTS `tax_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tax_slabs`
--

DROP TABLE IF EXISTS `tax_slabs`;
CREATE TABLE IF NOT EXISTS `tax_slabs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `rate` double NOT NULL,
  `default_tax` int DEFAULT '0',
  `belongs_to` int DEFAULT '0',
  `status` int DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tax_slabs`
--

INSERT INTO `tax_slabs` (`id`, `name`, `category_id`, `rate`, `default_tax`, `belongs_to`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'gst', 2, 5, 1, NULL, 1, '2025-11-28 08:58:16', '2025-11-28 08:58:16', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usertype_id` int DEFAULT NULL,
  `address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pincode` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'India',
  `designation` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_proof_type` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_proof_other` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_number` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `profile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `permission` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `plain_password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int DEFAULT '1',
  `deleted_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `mobile`, `usertype_id`, `address`, `city`, `state`, `pincode`, `country`, `designation`, `id_proof_type`, `id_proof_other`, `id_number`, `profile`, `permission`, `email_verified_at`, `password`, `plain_password`, `remember_token`, `status`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Kundan', 'kundan.techiesquad@gmail.com', '98765432101', 1, NULL, NULL, NULL, NULL, 'India', 'Manager', NULL, NULL, NULL, NULL, 'Reservation View,Reservation Add,Reservation Update,Reservation Cancel,Kot View,Kot Generate,Kot Edit,Kot Delete,Kitchen Full Permission,Store Full Permission,Banquet View,Banquet Booking Add,Banquet Booking Edit,Banquet Booking Delete,Banquet Booking Collect Payment,Banquet Hall View,Banquet Hall Add,Banquet Hall Edit,Banquet Hall Delete,Night Audit Full Permission,Setting View,Setting Add,Setting Edit,Setting Delete,Report Full Permission', NULL, '$2y$12$QzeQZznooR5EnkSaaWM.0u1SjXkKaAKdXXfnnLAPsOeQMlP6k3wyi', '12345678', 'TEG5xxiCHx9UkwbhkctCpIvwC46AS9CxA6PHL5jYZHgL7NbUAKrZ7uSPbwe4', 1, NULL, '2024-07-24 14:02:38', '2025-04-02 13:48:25'),
(2, 'Admin', 'admin@techiesquad.in', '000000000', 1, NULL, NULL, NULL, NULL, 'India', 'Admin', NULL, NULL, NULL, NULL, 'Reservation View,Reservation Add,Reservation Update,Reservation Cancel,Kot View,Kot Generate,Kot Edit,Kot Delete,Kitchen Full Permission,Store Full Permission,Banquet View,Banquet Booking Add,Banquet Booking Edit,Banquet Booking Delete,Banquet Booking Collect Payment,Banquet Hall View,Banquet Hall Add,Banquet Hall Edit,Banquet Hall Delete,Night Audit Full Permission,Setting View,Setting Add,Setting Edit,Setting Delete,General Setting,Report Full Permission', NULL, '$2y$12$mRROqbspMYsgcJNduT/8HucR/9/6WDgsJeYXtpzAMe9j73793.5ji', '12345678', 'ySmxQ4fNSu4SwPt7zBTKCbA1rfM1nmHIn1Uma2MaQYD812K9rhoOFfQzlWVS', 1, NULL, '2024-08-06 13:22:44', '2025-11-22 01:45:38');

-- --------------------------------------------------------

--
-- Table structure for table `usertypes`
--

DROP TABLE IF EXISTS `usertypes`;
CREATE TABLE IF NOT EXISTS `usertypes` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `permissions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `usertypes`
--

INSERT INTO `usertypes` (`id`, `name`, `permissions`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Admin', '1,2,3,4,5,6,7,8,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25', 1, '2025-11-20 09:39:57', '2025-11-21 07:14:58', NULL),
(2, 'Front Desk', '1,5,21,22', 1, '2025-11-20 09:41:07', '2025-11-20 09:41:07', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

DROP TABLE IF EXISTS `vendors`;
CREATE TABLE IF NOT EXISTS `vendors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `address` text,
  `addrBnm` varchar(100) DEFAULT NULL,
  `addrBno` varchar(100) DEFAULT NULL,
  `addrFlno` varchar(100) DEFAULT NULL,
  `addrLoc` varchar(100) DEFAULT NULL,
  `addrPncd` varchar(100) DEFAULT NULL,
  `addrSt` varchar(100) DEFAULT NULL,
  `BlkStatus` varchar(15) DEFAULT NULL,
  `DtDReg` varchar(15) DEFAULT NULL,
  `DtReg` date DEFAULT NULL,
  `Gstin` varchar(20) DEFAULT NULL,
  `LegalName` varchar(121) DEFAULT NULL,
  `StateCode` varchar(10) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `TradeName` varchar(121) DEFAULT NULL,
  `TxpType` varchar(10) DEFAULT NULL,
  `gstStatus` varchar(15) DEFAULT NULL,
  `billing_address` varchar(121) DEFAULT NULL,
  `billing_pincode` varchar(15) DEFAULT NULL,
  `billing_state_code` int DEFAULT NULL,
  `billing_state` varchar(50) DEFAULT NULL,
  `gst` varchar(80) DEFAULT NULL,
  `status` int DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `waiters`
--

DROP TABLE IF EXISTS `waiters`;
CREATE TABLE IF NOT EXISTS `waiters` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `mobile` varchar(20) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `waiters`
--

INSERT INTO `waiters` (`id`, `name`, `mobile`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Rakesh', '9876543210', 'active', '2025-11-27 11:44:35', '2025-11-27 11:44:35', NULL);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
