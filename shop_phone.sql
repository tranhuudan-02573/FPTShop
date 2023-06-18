-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th6 18, 2023 lúc 03:02 PM
-- Phiên bản máy phục vụ: 10.4.28-MariaDB
-- Phiên bản PHP: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `shop_phone`
--
CREATE DATABASE IF NOT EXISTS `shop_phone` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `shop_phone`;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `actions`
--

CREATE TABLE IF NOT EXISTS `actions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `group` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `code` (`code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `actions`
--

INSERT INTO `actions` (`id`, `code`, `created_at`, `updated_at`, `group`) VALUES
(1, 'USER', NULL, NULL, 'user manage'),
(2, 'PHONE', NULL, NULL, 'phone manage'),
(3, 'ORDER', NULL, NULL, 'order manage'),
(4, 'PHONE_SPEC', NULL, NULL, 'phone spec manage'),
(5, 'PHONE_PROMOT', NULL, NULL, 'phone promot manage'),
(6, 'PHONE_CAP', NULL, NULL, 'phone cap manage'),
(7, 'BRAND', NULL, NULL, 'brand manage'),
(8, 'MODEL', NULL, NULL, 'model manage'),
(9, 'SALE', NULL, NULL, 'sale manage'),
(10, 'PHONE_COLOR', NULL, NULL, 'phone color manage'),
(11, 'da', '2023-01-09 01:36:56', '2023-01-09 01:36:56', 'das'),
(12, 'dsa', '2023-01-09 01:37:35', '2023-01-09 01:37:35', 'ad'),
(13, 'DIFFERENCE', '2023-01-09 01:48:26', '2023-01-09 01:48:26', 'DIFFERENCE');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `agencys`
--

CREATE TABLE IF NOT EXISTS `agencys` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userId` int(11) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `userId` (`userId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `agencys`
--

INSERT INTO `agencys` (`id`, `userId`, `address`, `created_at`, `updated_at`) VALUES
(1, 1, 'Thủ Đức, TP Hồ Chí Minh', NULL, NULL),
(2, 2, 'Thành Phố Dĩ An, Tỉnh Bình Dương', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `brands`
--

CREATE TABLE IF NOT EXISTS `brands` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `brands`
--

INSERT INTO `brands` (`id`, `name`, `logo`, `created_at`, `updated_at`, `country`) VALUES
(1, 'iphone', '/assets/images/brands/iphone.jpg', NULL, '2023-01-09 10:37:17', 'viet nam'),
(2, 'samsung', '/assets/images/brands/samsung.jpg', NULL, NULL, 'viet nam'),
(3, 'oppo', '/assets/images/brands/oppo.jpg', NULL, NULL, 'viet nam'),
(4, 'xiaomi', '/assets/images/brands/xiaomi.jpg', NULL, NULL, 'viet nam'),
(5, 'vivo', '/assets/images/brands/vivo.jpg', NULL, NULL, 'viet nam'),
(6, 'asus', '/assets/images/brands/asus.jpg', NULL, NULL, 'viet nam'),
(7, 'Mobell', NULL, NULL, NULL, NULL),
(8, 'Itel', NULL, NULL, NULL, NULL),
(11, 'nokia', '/assets/images/brands/nokia.jpg', NULL, NULL, 'viet nam'),
(12, 'masstel', '/assets/images/brands/masstel.jpg', NULL, NULL, 'viet nam'),
(13, 'realme', '/assets/images/brands/realme.jpg', NULL, NULL, 'viet nam'),
(14, 'tecno', '/assets/images/brands/tecno.jpg', NULL, NULL, 'viet nam');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `caps`
--

CREATE TABLE IF NOT EXISTS `caps` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cap` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `cap` (`cap`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `caps`
--

INSERT INTO `caps` (`id`, `cap`, `created_at`, `updated_at`, `unit`) VALUES
(1, 64, NULL, NULL, 'GB'),
(2, 128, NULL, NULL, 'GB'),
(3, 256, NULL, '2023-01-09 11:44:30', 'GB'),
(5, 512, NULL, NULL, 'GB'),
(6, 1000, NULL, NULL, 'GB'),
(7, 1, NULL, NULL, 'TB'),
(8, 8, NULL, NULL, 'GB'),
(9, 12, NULL, NULL, 'GB'),
(10, 16, NULL, NULL, 'GB');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cart_items`
--

CREATE TABLE IF NOT EXISTS `cart_items` (
  `phoneId` int(11) NOT NULL,
  `colorId` int(11) NOT NULL,
  `quantity` int(11) DEFAULT NULL,
  `isSave` int(11) DEFAULT NULL,
  `userId` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `capId` int(11) DEFAULT NULL,
  PRIMARY KEY (`userId`,`colorId`,`phoneId`) USING BTREE,
  KEY `phoneId` (`phoneId`) USING BTREE,
  KEY `colorId` (`colorId`) USING BTREE,
  KEY `capId` (`capId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `colors`
--

CREATE TABLE IF NOT EXISTS `colors` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `colors`
--

INSERT INTO `colors` (`id`, `name`, `created_at`, `updated_at`) VALUES
(2, 'xanh', NULL, NULL),
(3, 'đen', NULL, NULL),
(4, 'bạc', NULL, NULL),
(7, 'tím', NULL, NULL),
(8, 'hồng', NULL, NULL),
(9, 'trắng', NULL, NULL),
(10, 'xanh dương', NULL, NULL),
(11, 'xanh lá', NULL, NULL),
(12, 'kem', NULL, NULL),
(13, 'vàng', NULL, NULL),
(14, 'yellow', '2023-04-07 01:36:00', '2023-04-07 01:36:00'),
(15, 'teal', '2023-04-07 01:36:01', '2023-04-07 01:36:01'),
(16, 'mint green', '2023-04-07 01:36:01', '2023-04-07 01:36:01'),
(17, 'olive', '2023-04-07 01:36:01', '2023-04-07 01:36:01'),
(18, 'maroon', '2023-04-07 01:36:01', '2023-04-07 01:36:01'),
(19, 'blue', '2023-04-07 01:36:01', '2023-04-07 01:36:01'),
(20, 'magenta', '2023-04-07 01:36:01', '2023-04-07 01:36:01');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `confirmationtoken`
--

CREATE TABLE IF NOT EXISTS `confirmationtoken` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `expired_at` timestamp NULL DEFAULT NULL,
  `confirmed_at` timestamp NULL DEFAULT NULL,
  `userId` int(11) DEFAULT NULL,
  `method` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `userId` (`userId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `confirmationtoken`
--

INSERT INTO `confirmationtoken` (`id`, `token`, `created_at`, `expired_at`, `confirmed_at`, `userId`, `method`) VALUES
(34, 'df5fb7be-e833-448f-bbea-3de00f8416a6', '2023-02-17 20:51:03', '2023-02-17 21:06:03', '2023-02-17 20:51:23', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `customers`
--

CREATE TABLE IF NOT EXISTS `customers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `gender` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `customers`
--

INSERT INTO `customers` (`id`, `name`, `email`, `phone`, `address`, `created_at`, `updated_at`, `gender`) VALUES
(6, 'tran huu dan', 'dan.tran.dev.2002@gmail.com', '0377162712', NULL, '2023-02-22 17:50:49', '2023-02-22 17:50:49', b'0');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `endows`
--

CREATE TABLE IF NOT EXISTS `endows` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `export_invoice`
--

CREATE TABLE IF NOT EXISTS `export_invoice` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `agencyId` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `userId` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `agencyId` (`agencyId`) USING BTREE,
  KEY `userId` (`userId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `export_invoice`
--

INSERT INTO `export_invoice` (`id`, `agencyId`, `created_at`, `updated_at`, `total`, `userId`, `price`) VALUES
(1, 1, NULL, NULL, 11, 1, 55000000);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `export_invoice_detail`
--

CREATE TABLE IF NOT EXISTS `export_invoice_detail` (
  `export_invoiceId` int(11) NOT NULL,
  `total` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expiration_date` timestamp NULL DEFAULT NULL,
  `phoneId` int(11) DEFAULT NULL,
  `capId` int(11) DEFAULT NULL,
  `colorId` int(11) DEFAULT NULL,
  PRIMARY KEY (`export_invoiceId`) USING BTREE,
  KEY `phoneId` (`phoneId`) USING BTREE,
  KEY `capId` (`capId`) USING BTREE,
  KEY `colorId` (`colorId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `export_invoice_detail`
--

INSERT INTO `export_invoice_detail` (`export_invoiceId`, `total`, `price`, `created_at`, `updated_at`, `expiration_date`, `phoneId`, `capId`, `colorId`) VALUES
(1, 11, 5000000, NULL, NULL, '2023-02-25 12:52:21', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `images`
--

CREATE TABLE IF NOT EXISTS `images` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `link` varchar(255) DEFAULT NULL,
  `phoneId` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idphone` (`phoneId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `images`
--

INSERT INTO `images` (`id`, `link`, `phoneId`, `created_at`, `updated_at`) VALUES
(4, '/assets/images/phone_images/samsung-s23/samsung-s23.jpg', 1, '2022-12-06 03:40:15', NULL),
(5, '/assets/images/phone_images/samsung-s23/samsung-s23a.jpg', 1, NULL, NULL),
(68, '/assets/images/phone_images/samsung-s23/samsung-s23b.jpg', 1, '2023-02-06 00:36:12', '2023-02-05 17:36:12'),
(70, '/assets/images/phone_images/samsung-s23/samsung-s23c.jpg', 1, '2023-02-06 00:41:51', '2023-02-06 11:53:56');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `image_color`
--

CREATE TABLE IF NOT EXISTS `image_color` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `link` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phone_colorId` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `phone_colorId` (`phone_colorId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `import_invoice`
--

CREATE TABLE IF NOT EXISTS `import_invoice` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `agencyId` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `userId` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `vendorId` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `agencyId` (`agencyId`) USING BTREE,
  KEY `userId` (`userId`) USING BTREE,
  KEY `import_invoice_ibfk_3` (`vendorId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `import_invoice_detail`
--

CREATE TABLE IF NOT EXISTS `import_invoice_detail` (
  `import_invoiceId` int(11) NOT NULL,
  `total` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `date_of` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phoneId` int(11) DEFAULT NULL,
  `capId` int(11) DEFAULT NULL,
  `colorId` int(11) DEFAULT NULL,
  PRIMARY KEY (`import_invoiceId`) USING BTREE,
  KEY `colorId` (`colorId`) USING BTREE,
  KEY `capId` (`capId`) USING BTREE,
  KEY `phoneId` (`phoneId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `logs`
--

CREATE TABLE IF NOT EXISTS `logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `level` varchar(255) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `src` varchar(255) DEFAULT NULL,
  `ip` varchar(255) DEFAULT NULL,
  `table` varchar(255) DEFAULT NULL,
  `method` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `logs`
--

INSERT INTO `logs` (`id`, `level`, `userId`, `url`, `created_at`, `content`, `src`, `ip`, `table`, `method`) VALUES
(22, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=98A9B0C237BDD0E9A65DDC30F2BB7A03?page=1&different=moi', '2023-02-26 14:44:01', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(23, 'ALERT', NULL, 'http://localhost:8088/home;jsessionid=98A9B0C237BDD0E9A65DDC30F2BB7A03?page=1&different=moi', '2023-02-26 14:44:01', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(24, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=96CAAEA899DAF2E0E74DCD67E7A8AF42?page=1&different=moi', '2023-02-26 16:32:40', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(25, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=94232FED1B444515D2BB697B91D1E93A?page=1&different=moi', '2023-02-26 16:32:42', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(26, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-26 16:32:46', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(27, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=FF838862D9CAB8305B501B7FD9F4ABEB?page=1&different=moi', '2023-02-26 16:33:56', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(28, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=22A6610FF4ED9526D2F6125E672DA3DB?page=1&different=moi', '2023-02-26 16:33:59', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(29, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-26 16:34:00', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(30, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=E530064A63AAD275CD9E0DBD06A0AE6B?page=1&different=moi', '2023-02-26 17:06:48', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(31, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=81A5B1C5F7710C0DB5938E5B46A4B5C5?page=1&different=moi', '2023-02-26 17:06:51', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(32, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-26 17:06:52', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(33, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-26 17:07:20', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(34, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=F0AAECEE57F038DDDDAC58D174EA0488?page=1&different=moi', '2023-02-27 12:10:11', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(35, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=B12A4FD26FA689FD93D6E7D1CFD8DF2F?page=1&different=moi', '2023-02-27 12:10:15', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(36, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 12:10:16', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(37, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=E301049E9A903E7C74895405250AF513?page=1&different=moi', '2023-02-27 13:42:07', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(38, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=95C5FA757D8D017D02A049318E06840D?page=1&different=moi', '2023-02-27 13:42:10', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(39, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 13:42:11', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(40, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=4CCE70E65A5F923C73D68C742BCBCC81?page=1&different=moi', '2023-02-27 13:47:07', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(41, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=0E8E26B2998D2F7C1C6C35081ECBE37E?page=1&different=moi', '2023-02-27 13:47:09', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(42, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 13:47:09', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(43, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 13:49:41', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(44, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=tra%20gop', '2023-02-27 13:50:26', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(45, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=tra%20gop', '2023-02-27 13:51:50', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(46, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=tra%20gop', '2023-02-27 13:52:28', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(47, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=9DB7EFEC5517219CD7636DEAB286BB43?page=1&different=moi', '2023-02-27 15:43:21', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(48, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=F6875C4C6032B0371DE1D99A5D97BF26?page=1&different=moi', '2023-02-27 15:43:24', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(49, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 15:43:24', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(50, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=0FC5F4A00B4F309FCCACE82B652D685F?page=1&different=moi', '2023-02-28 13:46:39', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(51, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=BFE2A0405396D9AD5926E8315BA72778?page=1&different=moi', '2023-02-28 13:46:41', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL),
(52, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 13:46:42', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(53, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 13:55:29', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(54, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 13:59:41', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(55, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 14:03:14', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(56, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 14:07:42', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(57, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 14:15:00', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(58, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 14:16:01', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(59, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 14:17:07', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(60, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 14:20:46', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(61, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=tra%20gop', '2023-02-28 14:25:47', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(62, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=tra%20gop', '2023-02-28 14:25:56', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(63, 'INFO', 62, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 14:29:54', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(64, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 14:31:40', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(65, 'INFO', 62, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 14:31:48', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(66, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 14:40:56', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(67, 'INFO', 62, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 14:41:42', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(68, 'INFO', 62, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 15:11:16', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL),
(69, 'INFO', 62, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 15:11:32', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `models`
--

CREATE TABLE IF NOT EXISTS `models` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `img` varchar(255) DEFAULT NULL,
  `brandId` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE,
  KEY `brandId` (`brandId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `models`
--

INSERT INTO `models` (`id`, `name`, `created_at`, `updated_at`, `img`, `brandId`) VALUES
(1, 'samsung a', NULL, '2023-01-09 12:02:11', '/assets/images/models/samsung-a.jpg', 2),
(2, 'samsung s', NULL, NULL, '/assets/images/models/samsung-s.jpg', 2),
(3, 'iphone 14', NULL, NULL, '/assets/images/models/iphone-14.jpg', 1),
(4, 'iphone 12', NULL, NULL, '/assets/images/models/iphone-12.jpg', 1),
(5, 'iphone 13', NULL, NULL, '/assets/images/models/iphone-13.jpg', 1),
(6, 'samsung z', '2023-01-09 11:00:50', '2023-01-09 11:00:50', '/assets/images/models/samsung-z.jpg', 2),
(7, 'flip', NULL, NULL, NULL, NULL),
(8, 'vivo y21', NULL, NULL, 'https://cdn.tgdd.vn/Products/Images/42/250755/vivo-y21s-white-600x600.jpg', 5),
(9, 'OPPO Reno7', NULL, NULL, 'https://cdn.tgdd.vn/Products/Images/42/271717/oppo-reno7-z-5g-thumb-2-1-600x600.jpg', 3),
(10, 'Xiaomi 13', NULL, NULL, 'https://cdn.tgdd.vn/Products/Images/42/267984/xiaomi-13-thumb-den-600x600.jpg', 4),
(11, 'Vivo V25', NULL, NULL, 'https://cdn.tgdd.vn/Products/Images/42/283148/vivo-v25-5g-vang-thumb-1-1-600x600.jpg', 5),
(12, 'OPPO Reno8', NULL, NULL, 'https://cdn.tgdd.vn/Products/Images/42/260546/oppo-reno8-pro-thumb-xanh-1-600x600.jpg', 3);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE IF NOT EXISTS `orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userId` int(11) DEFAULT NULL,
  `customerId` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment` varchar(255) DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `billerId` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `discount` int(11) DEFAULT NULL,
  `feeship` int(11) DEFAULT NULL,
  `payId` int(11) DEFAULT NULL,
  `transportId` int(11) DEFAULT NULL,
  `VAT` int(11) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `customerId` (`customerId`) USING BTREE,
  KEY `userID` (`userId`) USING BTREE,
  KEY `billerId` (`billerId`) USING BTREE,
  KEY `payId` (`payId`) USING BTREE,
  KEY `transportId` (`transportId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_detail`
--

CREATE TABLE IF NOT EXISTS `order_detail` (
  `quantity` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `orderId` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phoneId` int(11) DEFAULT NULL,
  `colorId` int(11) DEFAULT NULL,
  `capId` int(11) DEFAULT NULL,
  PRIMARY KEY (`orderId`) USING BTREE,
  KEY `orderId` (`orderId`) USING BTREE,
  KEY `capId` (`capId`) USING BTREE,
  KEY `colorId` (`colorId`) USING BTREE,
  KEY `phoneId` (`phoneId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_discount`
--

CREATE TABLE IF NOT EXISTS `order_discount` (
  `orderId` int(11) DEFAULT NULL,
  `voucherId` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  KEY `orderId` (`orderId`) USING BTREE,
  KEY `order_discount_ibfk_3` (`voucherId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `pays`
--

CREATE TABLE IF NOT EXISTS `pays` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `payment` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `amount` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `permission_action`
--

CREATE TABLE IF NOT EXISTS `permission_action` (
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `licensed` bit(1) DEFAULT NULL,
  `userId` int(11) NOT NULL,
  `actionId` int(11) NOT NULL,
  PRIMARY KEY (`userId`,`actionId`) USING BTREE,
  KEY `actionId` (`actionId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `permission_action`
--

INSERT INTO `permission_action` (`created_at`, `updated_at`, `licensed`, `userId`, `actionId`) VALUES
(NULL, NULL, b'1', 62, 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phones`
--

CREATE TABLE IF NOT EXISTS `phones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `desc` varchar(255) DEFAULT NULL,
  `brandId` int(11) DEFAULT NULL,
  `modelId` int(11) DEFAULT NULL,
  `saleId` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `isNew` bit(1) DEFAULT NULL,
  `isDelete` bit(1) DEFAULT NULL,
  `restored_by` int(11) DEFAULT NULL,
  `restored_at` timestamp NULL DEFAULT NULL,
  `enable` bit(1) DEFAULT NULL,
  `installment` bit(1) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `priceOr` int(11) DEFAULT NULL,
  `priceSale` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `height` double DEFAULT NULL,
  `length` double DEFAULT NULL,
  `width` double DEFAULT NULL,
  `weight` double DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `thumbnail` (`thumbnail`) USING BTREE,
  KEY `id` (`id`) USING BTREE,
  KEY `brandId` (`brandId`) USING BTREE,
  KEY `modelId` (`modelId`) USING BTREE,
  KEY `saleId` (`saleId`) USING BTREE,
  KEY `createby` (`created_by`) USING BTREE,
  KEY `updated_by` (`updated_by`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=130 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `phones`
--

INSERT INTO `phones` (`id`, `name`, `content`, `created_at`, `updated_at`, `thumbnail`, `desc`, `brandId`, `modelId`, `saleId`, `created_by`, `updated_by`, `isNew`, `isDelete`, `restored_by`, `restored_at`, `enable`, `installment`, `status`, `priceOr`, `priceSale`, `quantity`, `height`, `length`, `width`, `weight`) VALUES
(1, 'iphone 12', 'điện thoại iphone', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', 'dien thoai', 1, 4, 1, 1, NULL, b'0', b'0', NULL, NULL, NULL, b'0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'iphone 12', 'điện thoại samsung', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', 'this is the phone ', 2, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Samsung Galaxy A14 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/292770/samsung-galaxy-a14-tlte-thumb-den-600x600.jpg', 'This is a Samsung Galaxy A14 4G phone model with a price of 4290000.', 2, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 4290000, NULL, 122, 8.25, 175.35, 93.03, 166.46),
(4, 'OPPO Find N2 Flip 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/299034/oppo-find-n2-flip-purple-thumb-1-600x600-1-600x600.jpg', 'This is a OPPO Find N2 Flip 5G phone model with a price of 19990000.', 3, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 19990000, NULL, 139, 8.66, 177.69, 84.46, 186.13),
(5, 'iPhone 14 Pro Max', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/251192/iphone-14-pro-max-den-thumb-600x600.jpg', 'This is a iPhone 14 Pro Max phone model with a price of 27490000.', 1, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 27490000, NULL, 48, 7.3, 175.75, 89.03, 247.14),
(6, 'iPhone 14 Pro', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/247508/iphone-14-pro-vang-thumb-600x600.jpg', 'This is a iPhone 14 Pro phone model with a price of 25490000.', 1, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 25490000, NULL, 185, 8.19, 186.71, 96.91, 192.04),
(7, 'Vivo Y36', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/307203/vivo-y36-xanh-thumb-1-2-600x600.jpg', 'This is a Vivo Y36 phone model with a price of 6490000.', 5, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 6490000, NULL, 103, 7.43, 189.49, 87.41, 170.69),
(8, 'Samsung Galaxy A24', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/274018/samsung-galaxy-a24-black-thumb-600x600.jpg', 'This is a Samsung Galaxy A24 phone model with a price of 5890000.', 2, 5, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 5890000, NULL, 15, 8.26, 179.76, 94.94, 206.86),
(9, 'Xiaomi Redmi 12C', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/303575/xiaomi-redmi-12c-grey-thumb-600x600.jpg', 'This is a Xiaomi Redmi 12C phone model with a price of 2990000.', 4, 2, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2990000, NULL, 59, 8.02, 175.77, 99.47, 236.24),
(10, 'Samsung Galaxy S21 FE 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/267211/Samsung-Galaxy-S21-FE-vang-1-2-600x600.jpg', 'This is a Samsung Galaxy S21 FE 5G phone model with a price of 9990000.', 2, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 9990000, NULL, 77, 7.31, 179.01, 93.71, 157.47),
(11, 'iPhone 11', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/153856/iphone-11-trang-600x600.jpg', 'This is a iPhone 11 phone model with a price of 10590000.', 1, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 10590000, NULL, 86, 7.14, 177.4, 80.31, 222.33),
(12, 'Xiaomi Redmi Note 12 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/303298/xiaomi-redmi-note-12-4g-mono-den-600x600.jpg', 'This is a Xiaomi Redmi Note 12 4G phone model with a price of 5390000.', 4, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 5390000, NULL, 68, 8.26, 180.86, 75.57, 230.22),
(13, 'Vivo V27e', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/297026/vivo-v27e-tim-thumb-600x600.jpg', 'This is a Vivo V27e phone model with a price of 8690000.', 5, 5, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 8690000, NULL, 68, 8.84, 180.45, 79.26, 185.89),
(14, 'OPPO Reno8 T 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/301642/oppo-reno8t-vang1-thumb-600x600.jpg', 'This is a OPPO Reno8 T 5G phone model with a price of 10990000.', 3, 12, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 10990000, NULL, 121, 7.48, 171.12, 79.99, 211.1),
(15, 'realme C55', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/301603/realme-c35-vang-thumb-600x600.jpg', 'This is a realme C55 phone model with a price of 4790000.', 13, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 4790000, NULL, 38, 8.93, 182.74, 95.45, 160.88),
(16, 'Samsung Galaxy S23 Ultra 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/249948/samsung-galaxy-s23-ultra-thumb-xanh-600x600.jpg', 'This is a Samsung Galaxy S23 Ultra 5G phone model with a price of 25990000.', 2, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 25990000, NULL, 187, 7.02, 174.45, 79.16, 228.25),
(17, 'Samsung Galaxy A34 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/303583/samsung-galaxy-a34-thumb-bac-600x600.jpg', 'This is a Samsung Galaxy A34 5G phone model with a price of 7790000.', 2, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 7790000, NULL, 152, 8.97, 181.32, 94.36, 217.62),
(18, 'iPhone 14', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/240259/iphone-14-128gb-vang-thumbnew-600x600.jpeg', 'This is a iPhone 14 phone model with a price of 19990000.', 1, 2, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 19990000, NULL, 71, 7.06, 188.67, 87.98, 245.87),
(19, 'Vivo Y16', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/291697/vivo-y16-vang-thumb-600x600.jpg', 'This is a Vivo Y16 phone model with a price of 3590000.', 5, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 3590000, NULL, 142, 8.81, 171.13, 97.32, 195.93),
(20, 'realme C30s', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/290877/Realme-c30s-xanh-temp-600x600.jpg', 'This is a realme C30s phone model with a price of 2390000.', 13, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2390000, NULL, 133, 7.1, 169.42, 93.42, 224.4),
(21, 'Samsung Galaxy S23+ 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/290829/samsung-galaxy-s23-plus-600x600.jpg', 'This is a Samsung Galaxy S23+ 5G phone model with a price of 23990000.', 2, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 23990000, NULL, 101, 8.84, 178.73, 85.85, 234.87),
(22, 'iPhone 14 Plus', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/245545/iPhone-14-plus-thumb-den-600x600.jpg', 'This is a iPhone 14 Plus phone model with a price of 21990000.', 1, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 21990000, NULL, 139, 7.7, 185.81, 78.3, 155.71),
(23, 'Vivo Y22s', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/291696/vivo-y22s-vang-thumb-1-2-600x600.jpeg', 'This is a Vivo Y22s phone model with a price of 4790000.', 5, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 4790000, NULL, 4, 8.57, 169.89, 87.21, 191.21),
(24, 'Samsung Galaxy Z Fold4 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/250625/samsung-galaxy-z-fold4-kem-256gb-600x600.jpg', 'This is a Samsung Galaxy Z Fold4 5G phone model with a price of 30990000.', 2, 5, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 30990000, NULL, 67, 8.36, 177.33, 94.05, 208.66),
(25, 'Xiaomi 12T 5G 256GB', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/291623/xiaomi-12t-thumb-600x600.jpg', 'This is a Xiaomi 12T 5G 256GB phone model with a price of 11490000.', 4, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 11490000, NULL, 4, 7.59, 188.81, 77.16, 234.42),
(26, 'Xiaomi Redmi A1', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/286702/Xiaomi-Redmi-A1-thumb-xanh-duong-600x600.jpg', 'This is a Xiaomi Redmi A1 phone model with a price of 1990000.', 4, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 1990000, NULL, 196, 8.3, 177.8, 80.72, 159.01),
(27, 'OPPO Reno8 Pro', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/260546/oppo-reno8-pro-thumb-xanh-1-600x600.jpg', 'This is a OPPO Reno8 pro phone model with a price of 16990000.', 3, 12, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 16990000, NULL, 9, 8.36, 181.19, 91.7, 181.74),
(28, 'Vivo Y02s', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/285032/vivo-y02s-thumb-1-2-3-600x600.jpg', 'This is a Vivo Y02s phone model with a price of 2890000.', 5, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2890000, NULL, 129, 7.39, 188.64, 94.17, 152.11),
(29, 'OPPO A55', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/249944/oppo-a55-4g-thumb-new-600x600.jpg', 'This is a OPPO A55 phone model with a price of 3490000.', 3, 5, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 3490000, NULL, 117, 8.16, 179.57, 93.59, 182.89),
(30, 'iPhone 13 mini 128GB', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/236780/iphone-13-mini-starlight-1-600x600.jpg', 'This is a iPhone 13 mini 128GB phone model with a price of 15990000.', 1, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 15990000, NULL, 25, 7.82, 187.1, 82.92, 200.11),
(31, 'Vivo Y02A', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/304277/vivo-y02a-den-thumb-600x600-1-600x600.jpg', 'This is a Vivo Y02A phone model with a price of 2790000.', 5, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2790000, NULL, 9, 8.91, 181.15, 79.3, 198.21),
(32, 'realme 10', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/292672/realme-10-thumb-1-600x600.jpg', 'This is a realme 10 phone model with a price of 6490000.', 13, 2, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 6490000, NULL, 157, 8.22, 188.89, 88.78, 226.98),
(33, 'Nokia C21 Plus', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/274084/Nokia-C21-Plus-Gray-600x600.jpg', 'This is a Nokia C21 Plus phone model with a price of 2090000.', 11, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2090000, NULL, 158, 8.65, 177.85, 82.39, 183.39),
(34, 'Samsung Galaxy A04s', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/283819/samsung-galaxy-a04s-thumb-den-600x600.jpg', 'This is a Samsung Galaxy A04s phone model with a price of 3490000.', 2, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 3490000, NULL, 79, 7.43, 174, 77.08, 158.94),
(35, 'Vivo V25', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/283148/vivo-v25-5g-vang-thumb-1-1-600x600.jpg', 'This is a Vivo V25 phone model with a price of 9790000.', 5, 11, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 9790000, NULL, 32, 7.75, 176.38, 75.07, 151.58),
(36, 'OPPO Find X5 Pro 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/250622/oppo-find-x5-pro-trang-thumb-1-600x600.jpg', 'This is a OPPO Find X5 Pro 5G phone model with a price of 19990000.', 3, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 19990000, NULL, 54, 7.93, 173.02, 88.09, 229.92),
(37, 'Samsung Galaxy Z Flip4 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/258047/samsung-galaxy-z-flip4-5g-128gb-thumb-tim-600x600.jpg', 'This is a Samsung Galaxy Z Flip4 5G phone model with a price of 18990000.', 2, 5, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 18990000, NULL, 2, 7.34, 189.57, 97.17, 173.68),
(38, 'Xiaomi 13', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/267984/xiaomi-13-thumb-den-600x600.jpg', 'This is a Xiaomi 13 phone model with a price of 18990000.', 4, 10, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 18990000, NULL, 14, 7.72, 175.26, 89.58, 187.84),
(39, 'Samsung Galaxy S22 Ultra 5G 128GB', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/235838/Galaxy-S22-Ultra-Burgundy-600x600.jpg', 'This is a Samsung Galaxy S22 Ultra 5G 128GB phone model with a price of 17990000.', 2, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 17990000, NULL, 117, 8.35, 169.74, 96.57, 221.19),
(40, 'iPhone 13', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/223602/iphone-13-blue-1-600x600.jpg', 'This is a iPhone 13 phone model with a price of 16990000.', 1, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 16990000, NULL, 74, 7.44, 168.24, 91.94, 152.48),
(41, 'Samsung Galaxy S22+ 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/242439/Galaxy-S22-Plus-Green-600x600.jpg', 'This is a Samsung Galaxy S22+ 5G phone model with a price of 16790000.', 2, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 16790000, NULL, 182, 7.62, 180.33, 99.25, 164.56),
(42, 'Samsung Galaxy S23 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/264060/samsung-galaxy-s23-600x600.jpg', 'This is a Samsung Galaxy S23 5G phone model with a price of 15990000.', 2, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 15990000, NULL, 111, 7.89, 182.22, 87.86, 170.73),
(43, 'iPhone 12', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/213031/iphone-12-tim-1-600x600.jpg', 'This is a iPhone 12 phone model with a price of 15490000.', 1, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 15490000, NULL, 41, 7.69, 189.88, 79.51, 237.38),
(44, 'OPPO Reno6 Pro 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/236187/oppo-reno6-pro-grey-600x600.jpg', 'This is a OPPO Reno6 Pro 5G phone model with a price of 13990000.', 3, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 13990000, NULL, 130, 8.15, 173.71, 99.44, 166.81),
(45, 'Vivo V25 Pro 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/282389/vivo-v25-pro-5g-xanh-thumb-1-600x600.jpg', 'This is a Vivo V25 Pro 5G phone model with a price of 12490000.', 5, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 12490000, NULL, 146, 7.77, 183.74, 86.3, 184.27),
(46, 'Samsung Galaxy A73 5G 128GB', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/246195/samsung-galaxy-a73-5g-xanh-thumb-600x600.jpg', 'This is a Samsung Galaxy A73 5G 128GB phone model with a price of 11190000.', 2, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 11190000, NULL, 124, 8.27, 168.45, 85.96, 184.05),
(47, 'Samsung Galaxy S20 FE (8GB/256GB)', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/224859/samsung-galaxy-s20-fan-edition-xanh-la-thumbnew-600x600.jpeg', 'This is a Samsung Galaxy S20 FE (8GB/256GB) phone model with a price of 9490000.', 2, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 9490000, NULL, 146, 8.94, 170.28, 79.65, 206.23),
(48, 'Samsung Galaxy A54 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/303585/samsung-galaxy-a54-thumb-tim-600x600.jpg', 'This is a Samsung Galaxy A54 5G phone model with a price of 9190000.', 2, 2, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 9190000, NULL, 128, 7.44, 177.85, 99.84, 217.13),
(49, 'Xiaomi Redmi Note 12 Pro 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/278886/xiaomi-redmi-note-12-pro-5g-momo-1-600x600.jpg', 'This is a Xiaomi Redmi Note 12 Pro 5G phone model with a price of 8790000.', 4, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 8790000, NULL, 118, 7.43, 187.19, 85.85, 173.13),
(50, 'OPPO Reno8 T', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/299248/oppo-reno8t-4g-den1-thumb-600x600.jpg', 'This is a OPPO Reno8 T phone model with a price of 8490000.', 3, 12, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 8490000, NULL, 105, 8.2, 181.51, 86.37, 173.39),
(51, 'OPPO Reno7 Z 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/271717/oppo-reno7-z-5g-thumb-2-1-600x600.jpg', 'This is a OPPO Reno7 Z 5g phone model with a price of 7490000.', 3, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 7490000, NULL, 186, 8.88, 187.67, 89.54, 238.66),
(52, 'Samsung Galaxy A53 5G 128GB', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/246196/Samsung-Galaxy-A53-xanh-thumb-600x600.jpg', 'This is a Samsung Galaxy A53 5G 128GB phone model with a price of 7190000.', 2, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 7190000, NULL, 60, 8.61, 170.38, 92.99, 210.64),
(53, 'Xiaomi Redmi Note 12 Pro', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/299734/xiaomi-redmi-12-pro-4g-xanh-thumb-600x600.jpg', 'This is a Xiaomi Redmi Note 12 Pro phone model with a price of 6690000.', 4, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 6690000, NULL, 135, 7.64, 187.68, 81.03, 161.35),
(54, 'Samsung Galaxy A33 5G 6GB', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/246199/samsung-galaxy-a33-black-thumbnew-600x600.jpg', 'This is a Samsung Galaxy A33 5G 6GB phone model with a price of 6390000.', 2, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 6390000, NULL, 155, 7.72, 183.72, 97.4, 191.3),
(55, 'OPPO A77s', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/292780/oppo-a77s-den-thumb-1-2-600x600.jpg', 'This is a OPPO A77s phone model with a price of 6290000.', 3, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 6290000, NULL, 179, 8.84, 179.42, 82.46, 200.37),
(56, 'Xiaomi Redmi Note 12S', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/273335/xiaomi-redmi-note12s-den-thumb-600x600.jpg', 'This is a Xiaomi Redmi Note 12S phone model with a price of 6190000.', 4, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 6190000, NULL, 191, 8.94, 183.5, 85.96, 162.75),
(57, 'OPPO A96', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/274381/oppo-a96-den-thumb-1-600x600.jpg', 'This is a OPPO A96 phone model with a price of 6190000.', 3, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 6190000, NULL, 178, 8.02, 184.09, 79.43, 181.9),
(58, 'Vivo Y35', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/286697/vivo-y35-thumb-den-600x600.jpg', 'This is a Vivo Y35 phone model with a price of 5990000.', 5, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 5990000, NULL, 13, 8.54, 176.01, 99.98, 230.91),
(59, 'OPPO A95', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/251703/oppo-a95-4g-black-1-1-2-600x600.jpg', 'This is a OPPO A95 phone model with a price of 5490000.', 3, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 5490000, NULL, 41, 8.56, 181.65, 98.5, 243.88),
(60, 'Vivo Y55', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/278949/vivo-y55-xanh-thumb-600x600.jpg', 'This is a Vivo Y55 phone model with a price of 5340000.', 5, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 5340000, NULL, 145, 7.75, 174.69, 75.11, 205.59),
(61, 'Vivo T1x', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/253137/vivo-t1x-xanh-thumb-600x600.jpg', 'This is a Vivo T1x phone model with a price of 5290000.', 5, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 5290000, NULL, 28, 8.1, 177.94, 94.45, 224.85),
(62, 'OPPO A76', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/270360/OPPO-A76-đen-600x600.jpg', 'This is a OPPO A76 phone model with a price of 5190000.', 3, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 5190000, NULL, 81, 7.48, 168.21, 92.17, 242.49),
(63, 'Samsung Galaxy A23 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/272016/sam-sung-galaxy-a23-5g-den-thumb-600x600.jpg', 'This is a Samsung Galaxy A23 5G phone model with a price of 5190000.', 2, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 5190000, NULL, 99, 7.48, 175.52, 76.73, 159.24),
(64, 'Samsung Galaxy A14 5G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/271721/samsung-galaxy-a14-5g-thumb-nau-600x600.jpg', 'This is a Samsung Galaxy A14 5G phone model with a price of 4890000.', 2, 2, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 4890000, NULL, 181, 8.49, 178.98, 85.84, 173.74),
(65, 'Samsung Galaxy A23', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/262650/samsung-galaxy-a23-cam-thumb-600x600.jpg', 'This is a Samsung Galaxy A23 phone model with a price of 4690000.', 2, 5, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 4690000, NULL, 115, 7.35, 174.41, 90.53, 171.19),
(66, 'realme 9i (6GB/128GB)', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/262649/Realme-9i-xanh-thumb-600x600.jpg', 'This is a realme 9i (6GB/128GB) phone model with a price of 4590000.', 13, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 4590000, NULL, 165, 7.06, 181.09, 83.58, 185.15),
(67, 'OPPO A57', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/282090/oppo-a57-den-thumb-600x600.jpg', 'This is a OPPO A57 phone model with a price of 4090000.', 3, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 4090000, NULL, 80, 8.1, 169.5, 87.25, 211.34),
(68, 'realme C53', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/306785/realme-c53-gold-thumb-1-600x600.jpg', 'This is a realme C53 phone model with a price of 3990000.', 13, 5, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 3990000, NULL, 146, 7.42, 181.26, 87.84, 171.28),
(69, 'Xiaomi Redmi 12', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/307556/xiaomi-redmi-12-bac-thumb-600x600.jpg', 'This is a Xiaomi Redmi 12 phone model with a price of 3990000.', 4, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 3990000, NULL, 5, 7.66, 183.82, 77.86, 161.32),
(70, 'Vivo Y21s', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/250755/vivo-y21s-white-600x600.jpg', 'This is a Vivo Y21s phone model with a price of 4490000.', 5, 8, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 4490000, NULL, 19, 7.79, 187.11, 84.76, 184.31),
(71, 'Samsung Galaxy A13 6GB', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/274360/samsung-galaxy-a13-xanh-thumb-1-600x600.jpg', 'This is a Samsung Galaxy A13 6GB phone model with a price of 3790000.', 2, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 3790000, NULL, 108, 8.35, 175.77, 94.07, 171.1),
(72, 'OPPO A17', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/288401/oppo-a17-den-thumb-600x600.jpg', 'This is a OPPO A17 phone model with a price of 3690000.', 3, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 3690000, NULL, 61, 8.97, 168.02, 95.7, 170.91),
(73, 'Nokia G22', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/303937/nokia-g22-xanh-thumb-1-2-600x600.jpg', 'This is a Nokia G22 phone model with a price of 3690000.', 11, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 3690000, NULL, 13, 7.8, 177.14, 86.72, 231.26),
(74, 'OPPO A17K', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/288404/oppo-a17k-vang-thumb-ă-600x600.jpg', 'This is a OPPO A17K phone model with a price of 2990000.', 3, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2990000, NULL, 129, 7.08, 176.69, 78.22, 165.26),
(75, 'OPPO A16', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/240631/oppo-a16-silver-8-600x600.jpg', 'This is a OPPO A16 phone model with a price of 2790000.', 3, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2790000, NULL, 0, 7.19, 175.85, 97.99, 202.42),
(76, 'Vivo Y02', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/298388/vivo-y02-xanh-thumb-1-2-600x600.jpg', 'This is a Vivo Y02 phone model with a price of 2590000.', 5, 2, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2590000, NULL, 114, 7.8, 180.18, 88.8, 201.13),
(77, 'Samsung Galaxy A04', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/275434/samsung-galaxy-a04-thumb-xanh-600x600.jpg', 'This is a Samsung Galaxy A04 phone model with a price of 2490000.', 2, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2490000, NULL, 13, 7.42, 182.68, 91.13, 160.56),
(78, 'Xiaomi Redmi A2+', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/302655/xiaomi-redmi-note-12-plus-xanh-duong-thumb-600x600.jpg', 'This is a Xiaomi Redmi A2+ phone model with a price of 2490000.', 4, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2490000, NULL, 119, 7.95, 189.45, 89.24, 174.77),
(79, 'realme C33', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/292632/realme-c33-thumb-xanh-600x600.jpg', 'This is a realme C33 phone model with a price of 2440000.', 13, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2440000, NULL, 119, 7.06, 183.18, 96.78, 248.74),
(80, 'Vivo Y01', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/268880/vivi-y01-đen-thumb-600x600.jpg', 'This is a Vivo Y01 phone model with a price of 2390000.', 5, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2390000, NULL, 12, 8.4, 175.37, 96.86, 204.55),
(81, 'Nokia C31 (3GB/32GB)', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/292717/Nokia-C31-Green-thumb-600x600.jpg', 'This is a Nokia C31 (3GB/32GB) phone model with a price of 2190000.', 11, 3, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 2190000, NULL, 141, 8.43, 171.71, 86.28, 187.71),
(82, 'Itel L6502', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/251897/itel-l6502-den-600x600.jpg', 'This is a Itel L6502 phone model with a price of 1590000.', 12, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 1590000, NULL, 101, 7.41, 173.91, 78.19, 171.61),
(83, 'Nokia 8210 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/286060/Nokia 8210-do-thumb-600x600.jpg', 'This is a Nokia 8210 4G phone model with a price of 1590000.', 11, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 1590000, NULL, 60, 8.93, 188.61, 76.5, 244.37),
(84, 'Itel L6006', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/251896/itel-l6006-violet-600x600.jpg', 'This is a Itel L6006 phone model with a price of 1390000.', 11, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 1390000, NULL, 30, 7.19, 184.4, 98.76, 188.23),
(85, 'Nokia 215 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/228366/nokia-215-xanh-ngoc-new-600x600-600x600.jpg', 'This is a Nokia 215 4G phone model with a price of 990000.', 11, 5, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 990000, NULL, 21, 8.55, 186.3, 75.54, 177.9),
(86, 'Mobell Rock 4 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/288631/mobell-rock-4-xanh-duong-thumb-600x600.jpg', 'This is a Mobell Rock 4 4G phone model with a price of 810000.', 1, 5, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 810000, NULL, 174, 7.25, 175.17, 95.29, 201.67),
(87, 'Mobell F309 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/304608/mobell-f309-trang-thumb-600x600.jpg', 'This is a Mobell F309 4G phone model with a price of 760000.', 7, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 760000, NULL, 156, 8.78, 182.03, 95.21, 212.52),
(88, 'Masstel Lux 20 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/285027/masstel-lux-20-xanh-thumb-600x600.jpeg', 'This is a Masstel Lux 20 4G phone model with a price of 750000.', 12, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 750000, NULL, 182, 7.76, 182.96, 94.26, 213.35),
(89, 'Masstel FAMI 60 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/264121/masstel-fami-60-thumb-600x600.jpeg', 'This is a Masstel FAMI 60 4G phone model with a price of 730000.', 12, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 730000, NULL, 81, 8.62, 179.41, 78.5, 162.91),
(90, 'Nokia 110 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/240196/nokia-110-4g-blue-600x600.jpg', 'This is a Nokia 110 4G phone model with a price of 720000.', 11, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 720000, NULL, 157, 7.28, 179.28, 81.56, 166.69),
(91, 'Mobell M539 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/288630/mobell-m539-do-thumb-600x600.jpg', 'This is a Mobell M539 4G phone model with a price of 700000.', 7, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 700000, NULL, 22, 7.6, 185.74, 94.69, 162.95),
(92, 'Itel it9210 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/260146/itel-it9210-black-1-600x600.jpg', 'This is a Itel it9210 4G phone model with a price of 680000.', 3, 5, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 680000, NULL, 149, 7.03, 169.12, 89.9, 211.36),
(93, 'Nokia 105 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/240194/nokia-105-4g-blue-600x600.jpg', 'This is a Nokia 105 4G phone model with a price of 670000.', 11, 2, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 670000, NULL, 54, 8.32, 176.94, 92.62, 189.31),
(94, 'Masstel FAMI 12 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/274016/Masstel-FAMI-12-4G-vang-thumb-600x600.jpg', 'This is a Masstel FAMI 12 4G phone model with a price of 620000.', 12, 7, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 620000, NULL, 157, 7.15, 174.15, 89.87, 205.9),
(95, 'Mobell F209 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/299998/mobell-f209-den-thumb-600x600.jpg', 'This is a Mobell F209 4G phone model with a price of 620000.', 13, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 620000, NULL, 99, 7.95, 175.36, 78.8, 232.54),
(96, 'Masstel IZI 26 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/299610/masstel-izi-26-4g-thum-600x600.jpg', 'This is a Masstel IZI 26 4G phone model with a price of 600000.', 12, 4, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 600000, NULL, 46, 8.9, 179.05, 89.69, 188.81),
(97, 'Itel it9010 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/279401/itel-it9010-thumb-1-2-600x600.jpg', 'This is a Itel it9010 4G phone model with a price of 580000.', 13, 6, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 580000, NULL, 78, 8.39, 170.68, 83.92, 216.5),
(98, 'Masstel Lux 10 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/299611/masstel-lux-10-vang-thumb-600x600.jpg', 'This is a Masstel Lux 10 4G phone model with a price of 570000.', 12, 2, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 570000, NULL, 177, 8.41, 168.44, 81.27, 230.99),
(99, 'Masstel IZI 10 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/265311/masstel-izi-10-4g-xanh-thumb-600x600.jpg', 'This is a Masstel IZI 10 4G phone model with a price of 390000.', 12, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 390000, NULL, 173, 8.54, 175.26, 96.85, 224.64),
(100, 'Mobell M239 4G', '', NULL, '2023-02-11 08:18:44', 'https://cdn.tgdd.vn/Products/Images/42/284122/mobell-m239-do-thumb-1-600x600.jpg', 'This is a Mobell M239 4G phone model with a price of 390000.', 6, 5, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 10:31:12', NULL, b'1', NULL, 390000, NULL, 106, 8.84, 178.85, 82.86, 193.97);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phone_cap`
--

CREATE TABLE IF NOT EXISTS `phone_cap` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `phoneId` int(11) DEFAULT NULL,
  `capId` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `capId` (`capId`) USING BTREE,
  KEY `phoneId` (`phoneId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `phone_cap`
--

INSERT INTO `phone_cap` (`id`, `phoneId`, `capId`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL),
(2, 2, 1, NULL, NULL),
(3, 3, 3, NULL, NULL),
(4, 4, 6, NULL, NULL),
(5, 5, 10, NULL, NULL),
(6, 6, 3, NULL, NULL),
(7, 7, 8, NULL, NULL),
(8, 8, 9, NULL, NULL),
(9, 9, 1, NULL, NULL),
(10, 10, 9, NULL, NULL),
(11, 11, 7, NULL, NULL),
(12, 12, 6, NULL, NULL),
(13, 13, 3, NULL, NULL),
(14, 14, 3, NULL, NULL),
(15, 15, 6, NULL, NULL),
(16, 16, 8, NULL, NULL),
(17, 17, 5, NULL, NULL),
(18, 18, 8, NULL, NULL),
(19, 19, 5, NULL, NULL),
(20, 20, 8, NULL, NULL),
(22, 22, 10, NULL, NULL),
(23, 23, 3, NULL, NULL),
(24, 24, 9, NULL, NULL),
(25, 25, 7, NULL, NULL),
(26, 26, 7, NULL, NULL),
(28, 28, 5, NULL, NULL),
(29, 29, 3, NULL, NULL),
(30, 30, 5, NULL, NULL),
(32, 32, 5, NULL, NULL),
(33, 33, 1, NULL, NULL),
(34, 34, 2, NULL, NULL),
(36, 36, 2, NULL, NULL),
(37, 37, 5, NULL, NULL),
(38, 38, 3, NULL, NULL),
(39, 39, 3, NULL, NULL),
(40, 40, 7, NULL, NULL),
(42, 42, 9, NULL, NULL),
(44, 44, 9, NULL, NULL),
(45, 45, 3, NULL, NULL),
(46, 46, 2, NULL, NULL),
(47, 47, 1, NULL, NULL),
(48, 48, 2, NULL, NULL),
(49, 49, 5, NULL, NULL),
(50, 50, 2, NULL, NULL),
(51, 51, 8, NULL, NULL),
(52, 52, 8, NULL, NULL),
(53, 53, 5, NULL, NULL),
(54, 54, 4, NULL, NULL),
(55, 55, 8, NULL, NULL),
(56, 56, 1, NULL, NULL),
(57, 57, 2, NULL, NULL),
(58, 58, 9, NULL, NULL),
(59, 59, 1, NULL, NULL),
(60, 60, 9, NULL, NULL),
(61, 61, 5, NULL, NULL),
(62, 62, 9, NULL, NULL),
(63, 63, 3, NULL, NULL),
(64, 64, 6, NULL, NULL),
(65, 65, 9, NULL, NULL),
(66, 66, 10, NULL, NULL),
(67, 67, 1, NULL, NULL),
(68, 68, 1, NULL, NULL),
(69, 69, 5, NULL, NULL),
(70, 70, 2, NULL, NULL),
(71, 71, 6, NULL, NULL),
(72, 72, 9, NULL, NULL),
(73, 73, 9, NULL, NULL),
(74, 74, 4, NULL, NULL),
(75, 75, 9, NULL, NULL),
(76, 76, 2, NULL, NULL),
(77, 77, 4, NULL, NULL),
(78, 78, 9, NULL, NULL),
(79, 79, 2, NULL, NULL),
(80, 80, 4, NULL, NULL),
(81, 81, 9, NULL, NULL),
(82, 82, 9, NULL, NULL),
(83, 83, 3, NULL, NULL),
(84, 84, 2, NULL, NULL),
(85, 85, 3, NULL, NULL),
(86, 86, 9, NULL, NULL),
(87, 87, 3, NULL, NULL),
(88, 88, 3, NULL, NULL),
(89, 89, 8, NULL, NULL),
(90, 90, 6, NULL, NULL),
(91, 91, 9, NULL, NULL),
(92, 92, 7, NULL, NULL),
(93, 93, 3, NULL, NULL),
(94, 94, 3, NULL, NULL),
(95, 95, 5, NULL, NULL),
(96, 96, 10, NULL, NULL),
(97, 97, 2, NULL, NULL),
(98, 98, 4, NULL, NULL),
(99, 99, 5, NULL, NULL),
(100, 100, 10, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phone_color`
--

CREATE TABLE IF NOT EXISTS `phone_color` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `colorId` int(11) DEFAULT NULL,
  `phoneId` int(11) DEFAULT NULL,
  `img` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `colorId` (`colorId`) USING BTREE,
  KEY `phone_color_ibfk_1` (`phoneId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `phone_color`
--

INSERT INTO `phone_color` (`id`, `colorId`, `phoneId`, `img`, `created_at`, `updated_at`) VALUES
(1, 4, 1, '/assets/images/phone_images/iphone-14/color/bac.jpg', '2023-04-18 10:56:23', '2023-03-17 10:56:27'),
(2, 7, 1, '/assets/images/phone_images/iphone-14/color/tim.jpg', NULL, NULL),
(3, 13, 1, '/assets/images/phone_images/iphone-14/color/vang.jpg', '2023-04-27 10:56:32', NULL),
(4, 2, 2, '/assets/images/phone_images/samsung-s23/color/kem.jpg', NULL, NULL),
(5, 3, 2, '/assets/images/phone_images/samsung-s23/color/den.jpg', NULL, NULL),
(6, 12, 2, '/assets/images/phone_images/samsung-s23/color/xanh.jpg', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phone_promot`
--

CREATE TABLE IF NOT EXISTS `phone_promot` (
  `promotId` int(11) NOT NULL,
  `phoneId` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`promotId`,`phoneId`) USING BTREE,
  KEY `idphone` (`phoneId`) USING BTREE,
  KEY `idsale` (`promotId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `phone_promot`
--

INSERT INTO `phone_promot` (`promotId`, `phoneId`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, NULL),
(1, 2, NULL, NULL),
(2, 1, NULL, NULL),
(2, 2, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phone_question`
--

CREATE TABLE IF NOT EXISTS `phone_question` (
  `commentId` int(11) NOT NULL,
  `replyId` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`commentId`,`replyId`) USING BTREE,
  KEY `replyId` (`replyId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phone_spec`
--

CREATE TABLE IF NOT EXISTS `phone_spec` (
  `value` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phoneId` int(11) NOT NULL,
  `specId` int(11) NOT NULL,
  PRIMARY KEY (`phoneId`,`specId`) USING BTREE,
  KEY `specId` (`specId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `phone_spec`
--

INSERT INTO `phone_spec` (`value`, `created_at`, `updated_at`, `phoneId`, `specId`) VALUES
('1750 nits', NULL, '2023-01-09 14:11:56', 1, 1),
('Dynamic AMOLED 2X', NULL, NULL, 2, 1),
('2K+ (1440 x 3088 Pixels)', NULL, NULL, 2, 2),
('6.8\" - Tần số quét 120 Hz', NULL, NULL, 2, 3),
('Kính cường lực Corning Gorilla Glass Victus 2', NULL, NULL, 2, 8),
('Chính 200 MP & Phụ 12 MP, 10 MP, 10 MP', NULL, NULL, 2, 13);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `promots`
--

CREATE TABLE IF NOT EXISTS `promots` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `key` varchar(255) DEFAULT NULL,
  `end_at` timestamp NULL DEFAULT NULL,
  `start_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `promots`
--

INSERT INTO `promots` (`id`, `name`, `created_at`, `updated_at`, `key`, `end_at`, `start_at`) VALUES
(1, 'Phiếu mua hàng trị giá 30.000đ áp dụng mua sim có gói của tất cả nhà mạng', NULL, NULL, 'TG0', NULL, NULL),
(2, 'tra gop 100%', NULL, NULL, 'TG100', NULL, NULL),
(3, 'tra gop 50%', NULL, NULL, NULL, NULL, NULL),
(4, 'tra gop 25%', NULL, NULL, NULL, NULL, NULL),
(5, 'tra gop 75%', NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `questions`
--

CREATE TABLE IF NOT EXISTS `questions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userId` int(11) DEFAULT NULL,
  `phoneId` int(11) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `reviewerId` int(11) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `isReply` bit(1) DEFAULT NULL,
  `typeId` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `iduser` (`userId`) USING BTREE,
  KEY `idphone` (`phoneId`) USING BTREE,
  KEY `id` (`id`) USING BTREE,
  KEY `customerId` (`reviewerId`) USING BTREE,
  KEY `typeId` (`typeId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `question_types`
--

CREATE TABLE IF NOT EXISTS `question_types` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `key` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `question_types`
--

INSERT INTO `question_types` (`id`, `name`, `key`, `created_at`, `updated_at`) VALUES
(1, 'hỏi về thông số', NULL, NULL, NULL),
(2, 'hỏi về bảo hành', NULL, NULL, NULL),
(3, 'hỏi về mua bán', NULL, NULL, NULL),
(4, 'hỏi về dịch vụ', NULL, NULL, NULL),
(5, 'hỏi về đổi trả', NULL, NULL, NULL),
(6, 'hỏi về đặt hàng', NULL, NULL, NULL),
(7, 'hỏi về giao hàng', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `reviewers`
--

CREATE TABLE IF NOT EXISTS `reviewers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `gender` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `reviewers`
--

INSERT INTO `reviewers` (`id`, `name`, `email`, `phone`, `created_at`, `updated_at`, `gender`) VALUES
(6, 'tran huu dan', 'dan.tran.dev.2002@gmail.com', '0377162712', '2023-02-22 17:50:49', '2023-02-22 17:50:49', b'0');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `reviews`
--

CREATE TABLE IF NOT EXISTS `reviews` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userId` int(11) DEFAULT NULL,
  `phoneId` int(11) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `star` tinyint(4) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `reviewerId` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `iduser` (`userId`) USING BTREE,
  KEY `idphone` (`phoneId`) USING BTREE,
  KEY `id` (`id`) USING BTREE,
  KEY `customerId` (`reviewerId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sales`
--

CREATE TABLE IF NOT EXISTS `sales` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `desc` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `img` varchar(255) DEFAULT NULL,
  `start_at` timestamp NULL DEFAULT NULL,
  `end_at` timestamp NULL DEFAULT NULL,
  `value` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `sales`
--

INSERT INTO `sales` (`id`, `name`, `desc`, `created_at`, `updated_at`, `img`, `start_at`, `end_at`, `value`) VALUES
(1, 'Galaxy S23 Ultra giảm 9.5 triệu', NULL, NULL, '2023-01-09 11:17:36', '/assets/images/sales/anh1.png', '2022-09-12 01:36:22', '2025-01-10 01:36:38', 41),
(2, 'Reno8 T Series giá chỉ từ 8.490.000Đ', NULL, NULL, '2023-01-09 11:22:33', '/assets/images/sales/anh2.png', '2023-12-30 22:17:33', '2023-12-30 22:17:33', 20),
(3, 'Đặt gạch galaxy Note 10|10+', NULL, NULL, NULL, '/assets/images/sales/anh6.png', '2022-12-06 15:16:53', '2023-12-30 15:17:33', 30),
(4, 'Xiaomi bộ đôi độc quyền', NULL, NULL, NULL, '/assets/images/sales/anh3.png', '2022-12-06 15:16:53', '2023-12-30 15:17:33', 38),
(5, 'Đặt Xiaomi 13 ưu đãi đến 8.99 triệu', NULL, NULL, NULL, '/assets/images/sales/anh4.jpg', '2022-12-06 15:16:53', '2023-12-30 15:17:33', 39),
(6, 'vivo V25 Series giảm ngay 500.000Đ', NULL, NULL, NULL, '/assets/images/sales/anh5.jpg', '2022-12-06 15:16:53', '2023-12-30 15:17:33', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `social_account`
--

CREATE TABLE IF NOT EXISTS `social_account` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userId` int(11) DEFAULT NULL,
  `provider` varchar(255) DEFAULT NULL,
  `providerId` varbinary(255) DEFAULT NULL,
  `access_token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `userId` (`userId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `specs`
--

CREATE TABLE IF NOT EXISTS `specs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `spec_typeId` int(11) NOT NULL,
  PRIMARY KEY (`id`,`name`,`spec_typeId`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE,
  KEY `spec_typeId` (`spec_typeId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `specs`
--

INSERT INTO `specs` (`id`, `name`, `created_at`, `updated_at`, `spec_typeId`) VALUES
(1, 'CPU', NULL, NULL, 1),
(2, 'Tốc độ RAM', NULL, NULL, 1),
(3, 'Công nghệ màn hình:', NULL, NULL, 3),
(4, 'Độ phân giải:', NULL, NULL, 3),
(6, 'Màn hình rộng:', NULL, NULL, 3),
(7, 'Độ sáng tối đa:', NULL, NULL, 3),
(8, 'Mặt kính cảm ứng:', NULL, NULL, 3),
(13, 'Độ phân giả:', NULL, NULL, 4),
(14, 'Đèn Flash:', NULL, NULL, 4),
(16, 'Quay Siêu chậm (Super Slow Motion)\r\n\r\nChuyên nghiệp (Pro)\r\n\r\nTự động lấy nét (AF)\r\n\r\nHDR\r\n\r\nToàn cảnh (Panorama)\r\n\r\nChống rung quang học (OIS)\r\n\r\nẢnh Raw\r\n\r\nBan đêm (Night Mode)\r\n\r\nQuay chậm (Slow Motion)\r\n\r\nTrôi nhanh thời gian (Time Lapse)\r\n\r\nXóa phông', NULL, NULL, 4),
(17, 'Độ phân giải', NULL, NULL, 5),
(19, 'Hệ điều hành:', NULL, NULL, 6),
(20, 'Chip xử lý (CPU):', NULL, NULL, 6),
(21, 'Tốc độ CPU:', NULL, NULL, 6),
(22, 'Chip đồ họa (GPU):', NULL, NULL, 6),
(24, 'Dung lượng lưu trữ:', NULL, NULL, 7),
(25, 'Dung lượng còn lại (khả dụng) khoảng:', NULL, NULL, 7),
(26, 'Danh bạ:', NULL, NULL, 7),
(27, 'Mạng di động:', NULL, NULL, 8),
(28, 'SIM:', NULL, NULL, 8),
(29, 'Wifi:', NULL, NULL, 8),
(30, 'GPS:', NULL, NULL, 8),
(31, 'Bluetooth:', NULL, NULL, 8),
(32, 'Cổng kết nối/sạc:', NULL, NULL, 8),
(33, 'Jack tai nghe:', NULL, NULL, 8),
(34, 'Kết nối khác:', NULL, NULL, 8),
(35, 'Dung lượng pin:', NULL, NULL, 9),
(36, 'Loại pin:', NULL, NULL, 9),
(37, 'Hỗ trợ sạc tối đa:', NULL, NULL, 9),
(38, 'Công nghệ pin:', NULL, NULL, 9),
(39, 'Bảo mật nâng cao:', NULL, NULL, 10),
(43, 'Tính năng đặc biệt:', NULL, NULL, 10),
(44, 'Kháng nước, bụi:', NULL, NULL, 10),
(45, 'Ghi âm:', NULL, NULL, 10),
(46, 'Xem phim:', NULL, NULL, 10),
(47, 'Nghe nhạc:', NULL, NULL, 10),
(48, 'Thiết kế:', NULL, NULL, 11),
(49, 'Chất liệu:', NULL, NULL, 11),
(50, 'Kích thước, khối lượng:', NULL, NULL, 11),
(51, 'Thời điểm ra mắt:', NULL, NULL, 11);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `spec_types`
--

CREATE TABLE IF NOT EXISTS `spec_types` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `spec_types`
--

INSERT INTO `spec_types` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'RAM', NULL, NULL),
(2, 'ROM', NULL, NULL),
(3, 'Màn hình', NULL, NULL),
(4, 'Camera sau', NULL, NULL),
(5, 'Camera trước', NULL, NULL),
(6, 'Hệ điều hành & CPU', NULL, NULL),
(7, 'Bộ nhớ & Lưu trữ', NULL, NULL),
(8, 'Kết nối', NULL, NULL),
(9, 'Pin & Sạc', NULL, NULL),
(10, 'Tiện ích', NULL, NULL),
(11, 'Thông tin chung', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `states`
--

CREATE TABLE IF NOT EXISTS `states` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `table` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`,`name`,`table`) USING BTREE,
  KEY `id` (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `states`
--

INSERT INTO `states` (`id`, `name`, `table`, `created_at`, `updated_at`) VALUES
(1, 'dang giao hang', 'orders', NULL, '0000-00-00 00:00:00'),
(2, 'da giao hang', 'orders', NULL, '0000-00-00 00:00:00'),
(3, 'dang kich hoat', '', NULL, NULL),
(4, 'chua kich hoat', '', NULL, NULL),
(5, 'dang bi khoa', '', NULL, NULL),
(6, 'dang canh cao', '', NULL, NULL),
(7, 'DANG BAN', 'phones', NULL, NULL),
(8, 'CHUA ACTIVE', 'users', NULL, NULL),
(9, 'DANG HOAT DONG', 'users', NULL, NULL),
(10, 'DA XOA', 'users', NULL, NULL),
(11, 'DANG XU LY', 'orders', NULL, NULL),
(12, 'DA XOA', 'phones', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `transports`
--

CREATE TABLE IF NOT EXISTS `transports` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `weight` double DEFAULT NULL,
  `userId` int(11) DEFAULT NULL,
  `delivery_date` timestamp NULL DEFAULT NULL,
  `arrival_date` timestamp NULL DEFAULT NULL,
  `destination` varchar(255) DEFAULT NULL,
  `departure` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `feeship` int(11) DEFAULT NULL,
  `distance` double DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `userId` (`userId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `trashs`
--

CREATE TABLE IF NOT EXISTS `trashs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `table` varchar(255) DEFAULT NULL,
  `record` int(11) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `phone` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `gender` bit(1) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` bit(1) DEFAULT NULL,
  `permission` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `isDelete` bit(1) DEFAULT NULL,
  `restored_by` int(11) DEFAULT NULL,
  `restored_at` timestamp NULL DEFAULT NULL,
  `enable` bit(1) DEFAULT NULL,
  `method_pass` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `phone` (`phone`) USING BTREE,
  KEY `id` (`id`) USING BTREE,
  KEY `permissionId` (`permission`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `phone`, `password`, `name`, `address`, `gender`, `email`, `created_at`, `updated_at`, `active`, `permission`, `avatar`, `isDelete`, `restored_by`, `restored_at`, `enable`, `method_pass`) VALUES
(1, '0377162713', '$2a$10$xAjGGQf/23Gx8RcDZaRnEObKnA1/auGfKxQ7pEn3yQyeFVDZVkK4C', 'TRẦN HỮU DÂN', 'Hồ Chí Minh', b'1', '20130218@st.hcmuaf.edu.vn', NULL, '2023-01-11 08:40:35', b'1', 'ADMIN', '/assets/images/user/348703576-Screenshot-(431).png', b'0', NULL, NULL, b'1', b'1'),
(2, '0377162712', '$2a$10$Flc/WHD4wyj6rjUqc3waIOPIUisLNFW9NlQLXGOGQEkwjO2lpBImm', 'tran huu  123 123 123', 'hjkads123', b'1', '1234@gmail.com', NULL, '2023-02-05 19:06:16', b'1', 'ADMIN', '/assets/images/user/348703576-Screenshot-(431).png', b'0', NULL, NULL, b'1', b'1'),
(62, '03933269582', NULL, 'Phạm Thùy Tiên', 'hcm', b'0', '20130432@st.hcmuaf.edu.vn', '2023-02-28 14:29:40', '2023-02-28 14:29:54', b'1', 'ADMIN', NULL, b'0', NULL, NULL, b'1', b'1');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_voucher`
--

CREATE TABLE IF NOT EXISTS `user_voucher` (
  `userId` int(11) NOT NULL,
  `codeId` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  PRIMARY KEY (`userId`,`codeId`) USING BTREE,
  KEY `user_voucher_ibfk_2` (`codeId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vendors`
--

CREATE TABLE IF NOT EXISTS `vendors` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `vendors`
--

INSERT INTO `vendors` (`id`, `name`, `address`, `phone`, `email`, `created_at`, `updated_at`) VALUES
(1, 'nhà cung cấp iphone', 'USA', '01020102', 'iphone@gmail.com', NULL, NULL),
(2, 'nhà cung cấp iphone', 'USA', '01020102', 'iphone@gmail.com', NULL, NULL),
(3, 'nhà cung cấp samsung', 'china', '023010023020', 'samsung@gmail.com', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vouchers`
--

CREATE TABLE IF NOT EXISTS `vouchers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) DEFAULT NULL,
  `value` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `start_at` timestamp NULL DEFAULT NULL,
  `end_at` timestamp NULL DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `code` (`code`) USING BTREE,
  KEY `type` (`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `voucher_type`
--

CREATE TABLE IF NOT EXISTS `voucher_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `voucher_type`
--

INSERT INTO `voucher_type` (`id`, `name`, `description`, `code`) VALUES
(1, 'Voucher giảm giá phần trăm', ' được sử dụng để giảm giá cho sản phẩm hoặc dịch vụ một cách cụ thể, ví dụ như giảm 10%', 'GG1'),
(2, 'Voucher giảm giá trừ tiền', 'được sử dụng để  giảm 20.000đ', 'GG2'),
(3, 'free ship', NULL, 'FS'),
(4, 'tặng quà', 'khuyến mãi thêm', 'TQ'),
(5, 'tích điểm ', 'cộng thêm điểm', 'TD'),
(6, 'vòng quay', 'vòng quay may mắn', 'VQ'),
(7, 'Voucher miễn phí', 'được cung cấp miễn phí cho khách hàng mua sản phẩm hoặc dịch vụ nhất định.', NULL),
(8, 'Voucher tặng kèm', ' được tặng kèm cho khách hàng mua sản phẩm hoặc dịch vụ nhất định.', NULL),
(9, 'Voucher quà tặng', 'được sử dụng để tặng quà cho khách hàng như phiếu mua hàng, phiếu quà tặng,...', NULL),
(10, 'Voucher sử dụng trong lần mua tiếp theo', 'được sử dụng để khuyến khích khách hàng quay lại mua sản phẩm hoặc dịch vụ lần tiếp theo.', NULL),
(11, 'Voucher giảm giá cho sản phẩm hoặc dịch vụ mới', 'được sử dụng để khuyến khích khách hàng thử sản phẩm hoặc dịch vụ mới của doanh nghiệp', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `warranties`
--

CREATE TABLE IF NOT EXISTS `warranties` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `description` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `userId` int(11) DEFAULT NULL,
  `phoneId` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `finished_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `userId` (`userId`) USING BTREE,
  KEY `phoneId` (`phoneId`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `warranties`
--

INSERT INTO `warranties` (`id`, `description`, `status`, `created_at`, `updated_at`, `userId`, `phoneId`, `title`, `finished_at`) VALUES
(0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `warranty_history`
--

CREATE TABLE IF NOT EXISTS `warranty_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `warrantyId` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `finished_at` timestamp NULL DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `warrantyId` (`warrantyId`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `agencys`
--
ALTER TABLE `agencys`
  ADD CONSTRAINT `agencys_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);

--
-- Các ràng buộc cho bảng `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`),
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`),
  ADD CONSTRAINT `cart_items_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `cart_items_ibfk_4` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`);

--
-- Các ràng buộc cho bảng `confirmationtoken`
--
ALTER TABLE `confirmationtoken`
  ADD CONSTRAINT `confirmationtoken_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);

--
-- Các ràng buộc cho bảng `export_invoice`
--
ALTER TABLE `export_invoice`
  ADD CONSTRAINT `export_invoice_ibfk_1` FOREIGN KEY (`agencyId`) REFERENCES `agencys` (`id`),
  ADD CONSTRAINT `export_invoice_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);

--
-- Các ràng buộc cho bảng `export_invoice_detail`
--
ALTER TABLE `export_invoice_detail`
  ADD CONSTRAINT `export_invoice_detail_ibfk_1` FOREIGN KEY (`export_invoiceId`) REFERENCES `export_invoice` (`id`),
  ADD CONSTRAINT `export_invoice_detail_ibfk_2` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`),
  ADD CONSTRAINT `export_invoice_detail_ibfk_3` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`),
  ADD CONSTRAINT `export_invoice_detail_ibfk_4` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`);

--
-- Các ràng buộc cho bảng `images`
--
ALTER TABLE `images`
  ADD CONSTRAINT `images_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`);

--
-- Các ràng buộc cho bảng `image_color`
--
ALTER TABLE `image_color`
  ADD CONSTRAINT `image_color_ibfk_1` FOREIGN KEY (`phone_colorId`) REFERENCES `phone_color` (`id`);

--
-- Các ràng buộc cho bảng `import_invoice`
--
ALTER TABLE `import_invoice`
  ADD CONSTRAINT `import_invoice_ibfk_1` FOREIGN KEY (`agencyId`) REFERENCES `agencys` (`id`),
  ADD CONSTRAINT `import_invoice_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `import_invoice_ibfk_3` FOREIGN KEY (`vendorId`) REFERENCES `vendors` (`id`);

--
-- Các ràng buộc cho bảng `import_invoice_detail`
--
ALTER TABLE `import_invoice_detail`
  ADD CONSTRAINT `import_invoice_detail_ibfk_1` FOREIGN KEY (`import_invoiceId`) REFERENCES `import_invoice` (`id`),
  ADD CONSTRAINT `import_invoice_detail_ibfk_3` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`),
  ADD CONSTRAINT `import_invoice_detail_ibfk_4` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`),
  ADD CONSTRAINT `import_invoice_detail_ibfk_5` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`);

--
-- Các ràng buộc cho bảng `models`
--
ALTER TABLE `models`
  ADD CONSTRAINT `models_ibfk_1` FOREIGN KEY (`brandId`) REFERENCES `brands` (`id`);

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`customerId`) REFERENCES `customers` (`id`),
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `orders_ibfk_7` FOREIGN KEY (`billerId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `orders_ibfk_8` FOREIGN KEY (`payId`) REFERENCES `pays` (`id`),
  ADD CONSTRAINT `orders_ibfk_9` FOREIGN KEY (`transportId`) REFERENCES `transports` (`id`);

--
-- Các ràng buộc cho bảng `order_detail`
--
ALTER TABLE `order_detail`
  ADD CONSTRAINT `order_detail_ibfk_2` FOREIGN KEY (`orderId`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_detail_ibfk_3` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`),
  ADD CONSTRAINT `order_detail_ibfk_5` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`),
  ADD CONSTRAINT `order_detail_ibfk_6` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`);

--
-- Các ràng buộc cho bảng `order_discount`
--
ALTER TABLE `order_discount`
  ADD CONSTRAINT `order_discount_ibfk_3` FOREIGN KEY (`voucherId`) REFERENCES `vouchers` (`id`),
  ADD CONSTRAINT `order_discount_ibfk_4` FOREIGN KEY (`orderId`) REFERENCES `orders` (`id`);

--
-- Các ràng buộc cho bảng `permission_action`
--
ALTER TABLE `permission_action`
  ADD CONSTRAINT `permission_action_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `permission_action_ibfk_2` FOREIGN KEY (`actionId`) REFERENCES `actions` (`id`);

--
-- Các ràng buộc cho bảng `phones`
--
ALTER TABLE `phones`
  ADD CONSTRAINT `phones_ibfk_10` FOREIGN KEY (`brandId`) REFERENCES `brands` (`id`),
  ADD CONSTRAINT `phones_ibfk_12` FOREIGN KEY (`saleId`) REFERENCES `sales` (`id`),
  ADD CONSTRAINT `phones_ibfk_13` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `phones_ibfk_15` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `phones_ibfk_18` FOREIGN KEY (`modelId`) REFERENCES `models` (`id`);

--
-- Các ràng buộc cho bảng `phone_cap`
--
ALTER TABLE `phone_cap`
  ADD CONSTRAINT `phone_cap_ibfk_1` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`),
  ADD CONSTRAINT `phone_cap_ibfk_2` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`);

--
-- Các ràng buộc cho bảng `phone_color`
--
ALTER TABLE `phone_color`
  ADD CONSTRAINT `phone_color_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`),
  ADD CONSTRAINT `phone_color_ibfk_2` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`);

--
-- Các ràng buộc cho bảng `phone_promot`
--
ALTER TABLE `phone_promot`
  ADD CONSTRAINT `phone_promot_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`),
  ADD CONSTRAINT `phone_promot_ibfk_2` FOREIGN KEY (`promotId`) REFERENCES `promots` (`id`);

--
-- Các ràng buộc cho bảng `phone_question`
--
ALTER TABLE `phone_question`
  ADD CONSTRAINT `phone_question_ibfk_1` FOREIGN KEY (`commentId`) REFERENCES `questions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `phone_question_ibfk_2` FOREIGN KEY (`replyId`) REFERENCES `questions` (`id`);

--
-- Các ràng buộc cho bảng `phone_spec`
--
ALTER TABLE `phone_spec`
  ADD CONSTRAINT `phone_spec_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`),
  ADD CONSTRAINT `phone_spec_ibfk_2` FOREIGN KEY (`specId`) REFERENCES `specs` (`id`);

--
-- Các ràng buộc cho bảng `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `questions_ibfk_2` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`),
  ADD CONSTRAINT `questions_ibfk_3` FOREIGN KEY (`reviewerId`) REFERENCES `reviewers` (`id`),
  ADD CONSTRAINT `questions_ibfk_4` FOREIGN KEY (`typeId`) REFERENCES `question_types` (`id`);

--
-- Các ràng buộc cho bảng `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`),
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`reviewerId`) REFERENCES `reviewers` (`id`);

--
-- Các ràng buộc cho bảng `social_account`
--
ALTER TABLE `social_account`
  ADD CONSTRAINT `social_account_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);

--
-- Các ràng buộc cho bảng `specs`
--
ALTER TABLE `specs`
  ADD CONSTRAINT `specs_ibfk_1` FOREIGN KEY (`spec_typeId`) REFERENCES `spec_types` (`id`);

--
-- Các ràng buộc cho bảng `transports`
--
ALTER TABLE `transports`
  ADD CONSTRAINT `transports_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);

--
-- Các ràng buộc cho bảng `user_voucher`
--
ALTER TABLE `user_voucher`
  ADD CONSTRAINT `user_voucher_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_voucher_ibfk_2` FOREIGN KEY (`codeId`) REFERENCES `vouchers` (`id`);

--
-- Các ràng buộc cho bảng `vouchers`
--
ALTER TABLE `vouchers`
  ADD CONSTRAINT `type` FOREIGN KEY (`type`) REFERENCES `voucher_type` (`id`);

--
-- Các ràng buộc cho bảng `warranties`
--
ALTER TABLE `warranties`
  ADD CONSTRAINT `warranties_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `warranties_ibfk_3` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`);

--
-- Các ràng buộc cho bảng `warranty_history`
--
ALTER TABLE `warranty_history`
  ADD CONSTRAINT `warranty_history_ibfk_1` FOREIGN KEY (`warrantyId`) REFERENCES `warranties` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
