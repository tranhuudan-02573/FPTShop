/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 100422 (10.4.22-MariaDB)
 Source Host           : localhost:3306
 Source Schema         : shop_phone

 Target Server Type    : MySQL
 Target Server Version : 100422 (10.4.22-MariaDB)
 File Encoding         : 65001

 Date: 04/05/2023 20:34:29
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for actions
-- ----------------------------
DROP TABLE IF EXISTS `actions`;
CREATE TABLE `actions`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `group` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `code`(`code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of actions
-- ----------------------------
INSERT INTO `actions` VALUES (1, 'USER', NULL, NULL, 'user manage');
INSERT INTO `actions` VALUES (2, 'PHONE', NULL, NULL, 'phone manage');
INSERT INTO `actions` VALUES (3, 'ORDER', NULL, NULL, 'order manage');
INSERT INTO `actions` VALUES (4, 'PHONE_SPEC', NULL, NULL, 'phone spec manage');
INSERT INTO `actions` VALUES (5, 'PHONE_PROMOT', NULL, NULL, 'phone promot manage');
INSERT INTO `actions` VALUES (6, 'PHONE_CAP', NULL, NULL, 'phone cap manage');
INSERT INTO `actions` VALUES (7, 'BRAND', NULL, NULL, 'brand manage');
INSERT INTO `actions` VALUES (8, 'MODEL', NULL, NULL, 'model manage');
INSERT INTO `actions` VALUES (9, 'SALE', NULL, NULL, 'sale manage');
INSERT INTO `actions` VALUES (10, 'PHONE_COLOR', NULL, NULL, 'phone color manage');
INSERT INTO `actions` VALUES (11, 'da', '2023-01-09 08:36:56', '2023-01-09 08:36:56', 'das');
INSERT INTO `actions` VALUES (12, 'dsa', '2023-01-09 08:37:35', '2023-01-09 08:37:35', 'ad');
INSERT INTO `actions` VALUES (13, 'DIFFERENCE', '2023-01-09 08:48:26', '2023-01-09 08:48:26', 'DIFFERENCE');

-- ----------------------------
-- Table structure for agencys
-- ----------------------------
DROP TABLE IF EXISTS `agencys`;
CREATE TABLE `agencys`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userId`(`userId` ASC) USING BTREE,
  CONSTRAINT `agencys_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of agencys
-- ----------------------------
INSERT INTO `agencys` VALUES (1, 1, 'Thủ Đức, TP Hồ Chí Minh', NULL, NULL);
INSERT INTO `agencys` VALUES (2, 2, 'Thành Phố Dĩ An, Tỉnh Bình Dương', NULL, NULL);

-- ----------------------------
-- Table structure for brands
-- ----------------------------
DROP TABLE IF EXISTS `brands`;
CREATE TABLE `brands`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `country` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of brands
-- ----------------------------
INSERT INTO `brands` VALUES (1, 'iphone', '/assets/images/brands/iphone.jpg', NULL, '2023-01-09 17:37:17', 'viet nam');
INSERT INTO `brands` VALUES (2, 'samsung', '/assets/images/brands/samsung.jpg', NULL, NULL, 'viet nam');
INSERT INTO `brands` VALUES (3, 'oppo', '/assets/images/brands/oppo.jpg', NULL, NULL, 'viet nam');
INSERT INTO `brands` VALUES (4, 'xiaomi', '/assets/images/brands/xiaomi.jpg', NULL, NULL, 'viet nam');
INSERT INTO `brands` VALUES (5, 'vivo', '/assets/images/brands/vivo.jpg', NULL, NULL, 'viet nam');
INSERT INTO `brands` VALUES (6, 'asus', '/assets/images/brands/asus.jpg', NULL, NULL, 'viet nam');
INSERT INTO `brands` VALUES (11, 'nokia', '/assets/images/brands/nokia.jpg', NULL, NULL, 'viet nam');
INSERT INTO `brands` VALUES (12, 'masstel', '/assets/images/brands/masstel.jpg', NULL, NULL, 'viet nam');
INSERT INTO `brands` VALUES (13, 'realme', '/assets/images/brands/realme.jpg', NULL, NULL, 'viet nam');
INSERT INTO `brands` VALUES (14, 'tecno', '/assets/images/brands/tecno.jpg', NULL, NULL, 'viet nam');

-- ----------------------------
-- Table structure for caps
-- ----------------------------
DROP TABLE IF EXISTS `caps`;
CREATE TABLE `caps`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `cap` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `cap`(`cap` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of caps
-- ----------------------------
INSERT INTO `caps` VALUES (1, 64, NULL, NULL, 'GB');
INSERT INTO `caps` VALUES (2, 128, NULL, NULL, 'GB');
INSERT INTO `caps` VALUES (3, 256, NULL, '2023-01-09 18:44:30', 'GB');
INSERT INTO `caps` VALUES (5, 512, NULL, NULL, 'GB');
INSERT INTO `caps` VALUES (6, 1000, NULL, NULL, 'GB');
INSERT INTO `caps` VALUES (7, 1, NULL, NULL, 'TB');
INSERT INTO `caps` VALUES (8, 8, NULL, NULL, 'GB');
INSERT INTO `caps` VALUES (9, 12, NULL, NULL, 'GB');
INSERT INTO `caps` VALUES (10, 16, NULL, NULL, 'GB');

-- ----------------------------
-- Table structure for cart_items
-- ----------------------------
DROP TABLE IF EXISTS `cart_items`;
CREATE TABLE `cart_items`  (
  `phoneId` int NOT NULL,
  `colorId` int NOT NULL,
  `quantity` int NULL DEFAULT NULL,
  `isSave` int NULL DEFAULT NULL,
  `userId` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `capId` int NULL DEFAULT NULL,
  PRIMARY KEY (`userId`, `colorId`, `phoneId`) USING BTREE,
  INDEX `phoneId`(`phoneId` ASC) USING BTREE,
  INDEX `colorId`(`colorId` ASC) USING BTREE,
  INDEX `capId`(`capId` ASC) USING BTREE,
  CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `cart_items_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `cart_items_ibfk_4` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cart_items
-- ----------------------------

-- ----------------------------
-- Table structure for colors
-- ----------------------------
DROP TABLE IF EXISTS `colors`;
CREATE TABLE `colors`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of colors
-- ----------------------------
INSERT INTO `colors` VALUES (2, 'xanh', NULL, NULL);
INSERT INTO `colors` VALUES (3, 'đen', NULL, NULL);
INSERT INTO `colors` VALUES (4, 'bạc', NULL, NULL);
INSERT INTO `colors` VALUES (7, 'tím', NULL, NULL);
INSERT INTO `colors` VALUES (8, 'hồng', NULL, NULL);
INSERT INTO `colors` VALUES (9, 'trắng', NULL, NULL);
INSERT INTO `colors` VALUES (10, 'xanh dương', NULL, NULL);
INSERT INTO `colors` VALUES (11, 'xanh lá', NULL, NULL);
INSERT INTO `colors` VALUES (12, 'kem', NULL, NULL);
INSERT INTO `colors` VALUES (13, 'vàng', NULL, NULL);
INSERT INTO `colors` VALUES (14, 'yellow', '2023-04-07 08:36:00', '2023-04-07 08:36:00');
INSERT INTO `colors` VALUES (15, 'teal', '2023-04-07 08:36:01', '2023-04-07 08:36:01');
INSERT INTO `colors` VALUES (16, 'mint green', '2023-04-07 08:36:01', '2023-04-07 08:36:01');
INSERT INTO `colors` VALUES (17, 'olive', '2023-04-07 08:36:01', '2023-04-07 08:36:01');
INSERT INTO `colors` VALUES (18, 'maroon', '2023-04-07 08:36:01', '2023-04-07 08:36:01');
INSERT INTO `colors` VALUES (19, 'blue', '2023-04-07 08:36:01', '2023-04-07 08:36:01');
INSERT INTO `colors` VALUES (20, 'magenta', '2023-04-07 08:36:01', '2023-04-07 08:36:01');

-- ----------------------------
-- Table structure for confirmationtoken
-- ----------------------------
DROP TABLE IF EXISTS `confirmationtoken`;
CREATE TABLE `confirmationtoken`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `expired_at` timestamp NULL DEFAULT NULL,
  `confirmed_at` timestamp NULL DEFAULT NULL,
  `userId` int NULL DEFAULT NULL,
  `method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userId`(`userId` ASC) USING BTREE,
  CONSTRAINT `confirmationtoken_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of confirmationtoken
-- ----------------------------
INSERT INTO `confirmationtoken` VALUES (34, 'df5fb7be-e833-448f-bbea-3de00f8416a6', '2023-02-18 03:51:03', '2023-02-18 04:06:03', '2023-02-18 03:51:23', NULL, NULL);

-- ----------------------------
-- Table structure for customers
-- ----------------------------
DROP TABLE IF EXISTS `customers`;
CREATE TABLE `customers`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `gender` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of customers
-- ----------------------------
INSERT INTO `customers` VALUES (6, 'tran huu dan', 'dan.tran.dev.2002@gmail.com', '0377162712', NULL, '2023-02-23 00:50:49', '2023-02-23 00:50:49', b'0');

-- ----------------------------
-- Table structure for endows
-- ----------------------------
DROP TABLE IF EXISTS `endows`;
CREATE TABLE `endows`  (
  `id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of endows
-- ----------------------------

-- ----------------------------
-- Table structure for export_invoice
-- ----------------------------
DROP TABLE IF EXISTS `export_invoice`;
CREATE TABLE `export_invoice`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `agencyId` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total` int NULL DEFAULT NULL,
  `userId` int NULL DEFAULT NULL,
  `price` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `agencyId`(`agencyId` ASC) USING BTREE,
  INDEX `userId`(`userId` ASC) USING BTREE,
  CONSTRAINT `export_invoice_ibfk_1` FOREIGN KEY (`agencyId`) REFERENCES `agencys` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `export_invoice_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of export_invoice
-- ----------------------------
INSERT INTO `export_invoice` VALUES (1, 1, NULL, NULL, 11, 1, 55000000);

-- ----------------------------
-- Table structure for export_invoice_detail
-- ----------------------------
DROP TABLE IF EXISTS `export_invoice_detail`;
CREATE TABLE `export_invoice_detail`  (
  `export_invoiceId` int NOT NULL,
  `total` int NULL DEFAULT NULL,
  `price` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expiration_date` timestamp NULL DEFAULT NULL,
  `phoneId` int NULL DEFAULT NULL,
  `capId` int NULL DEFAULT NULL,
  `colorId` int NULL DEFAULT NULL,
  PRIMARY KEY (`export_invoiceId`) USING BTREE,
  INDEX `phoneId`(`phoneId` ASC) USING BTREE,
  INDEX `capId`(`capId` ASC) USING BTREE,
  INDEX `colorId`(`colorId` ASC) USING BTREE,
  CONSTRAINT `export_invoice_detail_ibfk_1` FOREIGN KEY (`export_invoiceId`) REFERENCES `export_invoice` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `export_invoice_detail_ibfk_2` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `export_invoice_detail_ibfk_3` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `export_invoice_detail_ibfk_4` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of export_invoice_detail
-- ----------------------------
INSERT INTO `export_invoice_detail` VALUES (1, 11, 5000000, NULL, NULL, '2023-02-25 19:52:21', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for image_color
-- ----------------------------
DROP TABLE IF EXISTS `image_color`;
CREATE TABLE `image_color`  (
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phone_colorId` int NULL DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `image_color_ibfk_1`(`phone_colorId` ASC) USING BTREE,
  CONSTRAINT `image_color_ibfk_1` FOREIGN KEY (`phone_colorId`) REFERENCES `phone_color` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of image_color
-- ----------------------------
INSERT INTO `image_color` VALUES ('/assets/images/phone_images/iphone-14/color/bac.jpg', NULL, NULL, 1, 1);

-- ----------------------------
-- Table structure for images
-- ----------------------------
DROP TABLE IF EXISTS `images`;
CREATE TABLE `images`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `phoneId` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idphone`(`phoneId` ASC) USING BTREE,
  CONSTRAINT `images_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 80 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of images
-- ----------------------------
INSERT INTO `images` VALUES (4, 'https://images.fpt.shop/unsafe/fit-in/585x390/filters:quality(90):fill(white)/fptshop.com.vn/Uploads/Originals/2022/12/6/638059237856756405_iphone-12-xanhla-10.jpg', 2, '2022-12-06 03:40:15', NULL);
INSERT INTO `images` VALUES (5, 'https://images.fpt.shop/unsafe/fit-in/585x390/filters:quality(90):fill(white)/fptshop.com.vn/Uploads/Originals/2022/12/6/638059237856756405_iphone-12-xanhla-9.jpg', 2, NULL, NULL);
INSERT INTO `images` VALUES (68, 'https://images.fpt.shop/unsafe/fit-in/585x390/filters:quality(90):fill(white)/fptshop.com.vn/Uploads/Originals/2022/12/6/638059237856756405_iphone-12-xanhla-8.jpg', 1, '2023-02-06 00:36:12', '2023-02-06 00:36:12');
INSERT INTO `images` VALUES (70, 'https://images.fpt.shop/unsafe/fit-in/585x390/filters:quality(90):fill(white)/fptshop.com.vn/Uploads/Originals/2022/12/6/638059306729960073_iphone-11-den-6.jpg', 1, '2023-02-06 00:41:51', '2023-02-06 18:53:56');

-- ----------------------------
-- Table structure for import_invoice
-- ----------------------------
DROP TABLE IF EXISTS `import_invoice`;
CREATE TABLE `import_invoice`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `agencyId` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total` int NULL DEFAULT NULL,
  `userId` int NULL DEFAULT NULL,
  `price` int NULL DEFAULT NULL,
  `vendorId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `agencyId`(`agencyId` ASC) USING BTREE,
  INDEX `userId`(`userId` ASC) USING BTREE,
  INDEX `import_invoice_ibfk_3`(`vendorId` ASC) USING BTREE,
  CONSTRAINT `import_invoice_ibfk_1` FOREIGN KEY (`agencyId`) REFERENCES `agencys` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `import_invoice_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `import_invoice_ibfk_3` FOREIGN KEY (`vendorId`) REFERENCES `vendors` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of import_invoice
-- ----------------------------

-- ----------------------------
-- Table structure for import_invoice_detail
-- ----------------------------
DROP TABLE IF EXISTS `import_invoice_detail`;
CREATE TABLE `import_invoice_detail`  (
  `import_invoiceId` int NOT NULL,
  `total` int NULL DEFAULT NULL,
  `price` int NULL DEFAULT NULL,
  `date_of` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phoneId` int NULL DEFAULT NULL,
  `capId` int NULL DEFAULT NULL,
  `colorId` int NULL DEFAULT NULL,
  PRIMARY KEY (`import_invoiceId`) USING BTREE,
  INDEX `colorId`(`colorId` ASC) USING BTREE,
  INDEX `capId`(`capId` ASC) USING BTREE,
  INDEX `phoneId`(`phoneId` ASC) USING BTREE,
  CONSTRAINT `import_invoice_detail_ibfk_1` FOREIGN KEY (`import_invoiceId`) REFERENCES `import_invoice` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `import_invoice_detail_ibfk_3` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `import_invoice_detail_ibfk_4` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `import_invoice_detail_ibfk_5` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of import_invoice_detail
-- ----------------------------

-- ----------------------------
-- Table structure for logs
-- ----------------------------
DROP TABLE IF EXISTS `logs`;
CREATE TABLE `logs`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `level` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `userId` int NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `src` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 70 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of logs
-- ----------------------------
INSERT INTO `logs` VALUES (22, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=98A9B0C237BDD0E9A65DDC30F2BB7A03?page=1&different=moi', '2023-02-26 21:44:01', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (23, 'ALERT', NULL, 'http://localhost:8088/home;jsessionid=98A9B0C237BDD0E9A65DDC30F2BB7A03?page=1&different=moi', '2023-02-26 21:44:01', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (24, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=96CAAEA899DAF2E0E74DCD67E7A8AF42?page=1&different=moi', '2023-02-26 23:32:40', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (25, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=94232FED1B444515D2BB697B91D1E93A?page=1&different=moi', '2023-02-26 23:32:42', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (26, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-26 23:32:46', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (27, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=FF838862D9CAB8305B501B7FD9F4ABEB?page=1&different=moi', '2023-02-26 23:33:56', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (28, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=22A6610FF4ED9526D2F6125E672DA3DB?page=1&different=moi', '2023-02-26 23:33:59', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (29, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-26 23:34:00', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (30, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=E530064A63AAD275CD9E0DBD06A0AE6B?page=1&different=moi', '2023-02-27 00:06:48', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (31, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=81A5B1C5F7710C0DB5938E5B46A4B5C5?page=1&different=moi', '2023-02-27 00:06:51', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (32, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 00:06:52', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (33, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 00:07:20', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (34, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=F0AAECEE57F038DDDDAC58D174EA0488?page=1&different=moi', '2023-02-27 19:10:11', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (35, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=B12A4FD26FA689FD93D6E7D1CFD8DF2F?page=1&different=moi', '2023-02-27 19:10:15', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (36, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 19:10:16', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (37, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=E301049E9A903E7C74895405250AF513?page=1&different=moi', '2023-02-27 20:42:07', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (38, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=95C5FA757D8D017D02A049318E06840D?page=1&different=moi', '2023-02-27 20:42:10', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (39, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 20:42:11', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (40, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=4CCE70E65A5F923C73D68C742BCBCC81?page=1&different=moi', '2023-02-27 20:47:07', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (41, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=0E8E26B2998D2F7C1C6C35081ECBE37E?page=1&different=moi', '2023-02-27 20:47:09', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (42, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 20:47:09', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (43, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 20:49:41', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (44, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=tra%20gop', '2023-02-27 20:50:26', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (45, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=tra%20gop', '2023-02-27 20:51:50', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (46, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=tra%20gop', '2023-02-27 20:52:28', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (47, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=9DB7EFEC5517219CD7636DEAB286BB43?page=1&different=moi', '2023-02-27 22:43:21', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (48, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=F6875C4C6032B0371DE1D99A5D97BF26?page=1&different=moi', '2023-02-27 22:43:24', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (49, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-27 22:43:24', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (50, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=0FC5F4A00B4F309FCCACE82B652D685F?page=1&different=moi', '2023-02-28 20:46:39', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (51, 'INFO', NULL, 'http://localhost:8088/home;jsessionid=BFE2A0405396D9AD5926E8315BA72778?page=1&different=moi', '2023-02-28 20:46:41', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '127.0.0.1', NULL, NULL);
INSERT INTO `logs` VALUES (52, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 20:46:42', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (53, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 20:55:29', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (54, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 20:59:41', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (55, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 21:03:14', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (56, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 21:07:42', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (57, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 21:15:00', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (58, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 21:16:01', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (59, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 21:17:07', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (60, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 21:20:46', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (61, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=tra%20gop', '2023-02-28 21:25:47', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (62, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=tra%20gop', '2023-02-28 21:25:56', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (63, 'INFO', 62, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 21:29:54', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (64, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 21:31:40', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (65, 'INFO', 62, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 21:31:48', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (66, 'INFO', NULL, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 21:40:56', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (67, 'INFO', 62, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 21:41:42', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (68, 'INFO', 62, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 22:11:16', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);
INSERT INTO `logs` VALUES (69, 'INFO', 62, 'http://localhost:8088/home?page=1&different=moi', '2023-02-28 22:11:32', 'class vn.edu.hcmuaf.fit.controller.web.Home', 'vn.edu.hcmuaf.fit.controller.web.Home', '0:0:0:0:0:0:0:1', NULL, NULL);

-- ----------------------------
-- Table structure for models
-- ----------------------------
DROP TABLE IF EXISTS `models`;
CREATE TABLE `models`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `brandId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE,
  INDEX `brandId`(`brandId` ASC) USING BTREE,
  CONSTRAINT `models_ibfk_1` FOREIGN KEY (`brandId`) REFERENCES `brands` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of models
-- ----------------------------
INSERT INTO `models` VALUES (1, 'samsung a', NULL, '2023-01-09 19:02:11', '/assets/images/models/samsung-a.jpg', 2);
INSERT INTO `models` VALUES (2, 'samsung s', NULL, NULL, '/assets/images/models/samsung-s.jpg', 2);
INSERT INTO `models` VALUES (3, 'iphone 14', NULL, NULL, '/assets/images/models/iphone-14.jpg', 1);
INSERT INTO `models` VALUES (4, 'iphone 12', NULL, NULL, '/assets/images/models/iphone-12.jpg', 1);
INSERT INTO `models` VALUES (5, 'iphone 13', NULL, NULL, '/assets/images/models/iphone-13.jpg', 1);
INSERT INTO `models` VALUES (6, 'samsung z', '2023-01-09 18:00:50', '2023-01-09 18:00:50', '/assets/images/models/samsung-z.jpg', 2);

-- ----------------------------
-- Table structure for order_detail
-- ----------------------------
DROP TABLE IF EXISTS `order_detail`;
CREATE TABLE `order_detail`  (
  `quantity` int NULL DEFAULT NULL,
  `price` int NULL DEFAULT NULL,
  `orderId` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phoneId` int NULL DEFAULT NULL,
  `colorId` int NULL DEFAULT NULL,
  `capId` int NULL DEFAULT NULL,
  PRIMARY KEY (`orderId`) USING BTREE,
  INDEX `orderId`(`orderId` ASC) USING BTREE,
  INDEX `capId`(`capId` ASC) USING BTREE,
  INDEX `colorId`(`colorId` ASC) USING BTREE,
  INDEX `phoneId`(`phoneId` ASC) USING BTREE,
  CONSTRAINT `order_detail_ibfk_2` FOREIGN KEY (`orderId`) REFERENCES `orders` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `order_detail_ibfk_3` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `order_detail_ibfk_5` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `order_detail_ibfk_6` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order_detail
-- ----------------------------

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NULL DEFAULT NULL,
  `customerId` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `total` int NULL DEFAULT NULL,
  `billerId` int NULL DEFAULT NULL,
  `price` int NULL DEFAULT NULL,
  `discount` int NULL DEFAULT NULL,
  `feeship` int NULL DEFAULT NULL,
  `payId` int NULL DEFAULT NULL,
  `transportId` int NULL DEFAULT NULL,
  `VAT` int NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `customerId`(`customerId` ASC) USING BTREE,
  INDEX `userID`(`userId` ASC) USING BTREE,
  INDEX `billerId`(`billerId` ASC) USING BTREE,
  INDEX `payId`(`payId` ASC) USING BTREE,
  INDEX `transportId`(`transportId` ASC) USING BTREE,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`customerId`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `orders_ibfk_7` FOREIGN KEY (`billerId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `orders_ibfk_8` FOREIGN KEY (`payId`) REFERENCES `pays` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `orders_ibfk_9` FOREIGN KEY (`transportId`) REFERENCES `transports` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders
-- ----------------------------

-- ----------------------------
-- Table structure for pays
-- ----------------------------
DROP TABLE IF EXISTS `pays`;
CREATE TABLE `pays`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `payment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `amount` int NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pays
-- ----------------------------

-- ----------------------------
-- Table structure for permission_action
-- ----------------------------
DROP TABLE IF EXISTS `permission_action`;
CREATE TABLE `permission_action`  (
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `licensed` bit(1) NULL DEFAULT NULL,
  `userId` int NOT NULL,
  `actionId` int NOT NULL,
  PRIMARY KEY (`userId`, `actionId`) USING BTREE,
  INDEX `actionId`(`actionId` ASC) USING BTREE,
  CONSTRAINT `permission_action_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `permission_action_ibfk_2` FOREIGN KEY (`actionId`) REFERENCES `actions` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of permission_action
-- ----------------------------
INSERT INTO `permission_action` VALUES (NULL, NULL, b'1', 62, 2);

-- ----------------------------
-- Table structure for phone_cap
-- ----------------------------
DROP TABLE IF EXISTS `phone_cap`;
CREATE TABLE `phone_cap`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `phoneId` int NULL DEFAULT NULL,
  `capId` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `priceOr` int NULL DEFAULT NULL,
  `priceSale` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `capId`(`capId` ASC) USING BTREE,
  INDEX `phoneId`(`phoneId` ASC) USING BTREE,
  CONSTRAINT `phone_cap_ibfk_1` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phone_cap_ibfk_2` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of phone_cap
-- ----------------------------
INSERT INTO `phone_cap` VALUES (1, 1, 2, NULL, NULL, 2500000, 2000000);
INSERT INTO `phone_cap` VALUES (2, 2, 1, NULL, NULL, 5000000, 4500000);

-- ----------------------------
-- Table structure for phone_color
-- ----------------------------
DROP TABLE IF EXISTS `phone_color`;
CREATE TABLE `phone_color`  (
  `colorId` int NULL DEFAULT NULL,
  `phoneId` int NULL DEFAULT NULL,
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `colorId`(`colorId` ASC) USING BTREE,
  INDEX `phone_color_ibfk_1`(`phoneId` ASC) USING BTREE,
  CONSTRAINT `phone_color_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phone_color_ibfk_2` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of phone_color
-- ----------------------------
INSERT INTO `phone_color` VALUES (4, 1, '/assets/images/phone_images/iphone-14/color/bac.jpg', '2023-04-18 17:56:23', '2023-03-17 17:56:27', 1);
INSERT INTO `phone_color` VALUES (7, 1, '/assets/images/phone_images/iphone-14/color/tim.jpg', NULL, NULL, 2);
INSERT INTO `phone_color` VALUES (13, 1, '/assets/images/phone_images/iphone-14/color/vang.jpg', '2023-04-27 17:56:32', NULL, 3);
INSERT INTO `phone_color` VALUES (2, 2, '/assets/images/phone_images/samsung-s23/color/kem.jpg', NULL, NULL, 4);
INSERT INTO `phone_color` VALUES (3, 2, '/assets/images/phone_images/samsung-s23/color/den.jpg', NULL, NULL, 5);
INSERT INTO `phone_color` VALUES (12, 2, '/assets/images/phone_images/samsung-s23/color/xanh.jpg', NULL, NULL, 6);

-- ----------------------------
-- Table structure for phone_promot
-- ----------------------------
DROP TABLE IF EXISTS `phone_promot`;
CREATE TABLE `phone_promot`  (
  `promotId` int NOT NULL,
  `phoneId` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`promotId`, `phoneId`) USING BTREE,
  INDEX `idphone`(`phoneId` ASC) USING BTREE,
  INDEX `idsale`(`promotId` ASC) USING BTREE,
  CONSTRAINT `phone_promot_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phone_promot_ibfk_2` FOREIGN KEY (`promotId`) REFERENCES `promots` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of phone_promot
-- ----------------------------
INSERT INTO `phone_promot` VALUES (1, 1, NULL, NULL);
INSERT INTO `phone_promot` VALUES (1, 2, NULL, NULL);
INSERT INTO `phone_promot` VALUES (2, 1, NULL, NULL);
INSERT INTO `phone_promot` VALUES (2, 2, NULL, NULL);

-- ----------------------------
-- Table structure for phone_spec
-- ----------------------------
DROP TABLE IF EXISTS `phone_spec`;
CREATE TABLE `phone_spec`  (
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phoneId` int NOT NULL,
  `specId` int NOT NULL,
  PRIMARY KEY (`phoneId`, `specId`) USING BTREE,
  INDEX `specId`(`specId` ASC) USING BTREE,
  CONSTRAINT `phone_spec_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phone_spec_ibfk_2` FOREIGN KEY (`specId`) REFERENCES `specs` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of phone_spec
-- ----------------------------
INSERT INTO `phone_spec` VALUES ('1750 nits', NULL, '2023-01-09 21:11:56', 1, 1);
INSERT INTO `phone_spec` VALUES ('Dynamic AMOLED 2X', NULL, NULL, 2, 1);
INSERT INTO `phone_spec` VALUES ('2K+ (1440 x 3088 Pixels)', NULL, NULL, 2, 2);
INSERT INTO `phone_spec` VALUES ('6.8\" - Tần số quét 120 Hz', NULL, NULL, 2, 3);
INSERT INTO `phone_spec` VALUES ('Chính 200 MP & Phụ 12 MP, 10 MP, 10 MP', NULL, NULL, 2, 4);
INSERT INTO `phone_spec` VALUES ('Kính cường lực Corning Gorilla Glass Victus 2', NULL, NULL, 2, 8);

-- ----------------------------
-- Table structure for phones
-- ----------------------------
DROP TABLE IF EXISTS `phones`;
CREATE TABLE `phones`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `thumbnail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `brandId` int NULL DEFAULT NULL,
  `modelId` int NULL DEFAULT NULL,
  `saleId` int NULL DEFAULT NULL,
  `created_by` int NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  `isNew` bit(1) NULL DEFAULT NULL,
  `isDelete` bit(1) NULL DEFAULT NULL,
  `restored_by` int NULL DEFAULT NULL,
  `restored_at` timestamp NULL DEFAULT NULL,
  `enable` bit(1) NULL DEFAULT NULL,
  `installment` bit(1) NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `priceOr` int NULL DEFAULT NULL,
  `priceSale` int NULL DEFAULT NULL,
  `quantity` int NULL DEFAULT NULL,
  `height` double NULL DEFAULT NULL,
  `length` double NULL DEFAULT NULL,
  `width` double NULL DEFAULT NULL,
  `weight` double NULL DEFAULT NULL,
  `avgstar` double NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `thumbnail`(`thumbnail` ASC) USING BTREE,
  INDEX `id`(`id` ASC) USING BTREE,
  INDEX `brandId`(`brandId` ASC) USING BTREE,
  INDEX `modelId`(`modelId` ASC) USING BTREE,
  INDEX `saleId`(`saleId` ASC) USING BTREE,
  INDEX `createby`(`created_by` ASC) USING BTREE,
  INDEX `updated_by`(`updated_by` ASC) USING BTREE,
  CONSTRAINT `phones_ibfk_10` FOREIGN KEY (`brandId`) REFERENCES `brands` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_12` FOREIGN KEY (`saleId`) REFERENCES `sales` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_13` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_15` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_18` FOREIGN KEY (`modelId`) REFERENCES `models` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 103 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of phones
-- ----------------------------
INSERT INTO `phones` VALUES (1, 'iphone 12', 'điện thoại iphone', NULL, '2023-02-11 15:18:44', 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', 'dien thoai', 1, 4, 1, 1, NULL, b'0', b'0', NULL, NULL, b'1', b'1', NULL, 2000000, 1500000, NULL, NULL, NULL, NULL, NULL, 4.5);
INSERT INTO `phones` VALUES (2, 'samsung', 'điện thoại samsung', NULL, '2023-02-11 15:18:44', 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', 'dssgvfdgxdfhgggggggggggggggggg', 2, 1, 2, 2, NULL, b'0', b'0', NULL, '2023-02-11 17:31:12', b'1', b'0', NULL, 5000000, 4500000, NULL, NULL, NULL, NULL, NULL, 4.5);

-- ----------------------------
-- Table structure for promots
-- ----------------------------
DROP TABLE IF EXISTS `promots`;
CREATE TABLE `promots`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `end_at` timestamp NULL DEFAULT NULL,
  `start_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of promots
-- ----------------------------
INSERT INTO `promots` VALUES (1, 'Phiếu mua hàng trị giá 30.000đ áp dụng mua sim có gói của tất cả nhà mạng', NULL, NULL, 'TG0', NULL, NULL);
INSERT INTO `promots` VALUES (2, 'tra gop 100%', NULL, NULL, 'TG100', NULL, NULL);
INSERT INTO `promots` VALUES (3, 'tra gop 50%', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `promots` VALUES (4, 'tra gop 25%', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `promots` VALUES (5, 'tra gop 75%', NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for reviewers
-- ----------------------------
DROP TABLE IF EXISTS `reviewers`;
CREATE TABLE `reviewers`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `gender` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 62 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of reviewers
-- ----------------------------
INSERT INTO `reviewers` VALUES (57, 'aa', 'dan@gmail.com', '7899999', '2023-05-04 17:27:23', '2023-05-04 17:27:23', NULL);
INSERT INTO `reviewers` VALUES (58, 'pham thuy tien tien tien 123', 'danlathangcho@gmail.com', '1231232134', '2023-05-04 17:37:46', '2023-05-04 17:37:46', NULL);
INSERT INTO `reviewers` VALUES (59, 'pham thuy tien tien tien 123', 'danlathangcho@gmail.com', '1231232134', '2023-05-04 17:38:06', '2023-05-04 17:38:06', NULL);
INSERT INTO `reviewers` VALUES (60, 'pham thuy tien tien tien 123', 'danlathangcho@gmail.com', '1231232134', '2023-05-04 17:38:13', '2023-05-04 17:38:13', NULL);
INSERT INTO `reviewers` VALUES (61, 'tran huu thui', '20130432@st.hcmuaf.edu.vn', '1231232134', '2023-05-04 19:12:39', '2023-05-04 19:12:39', NULL);

-- ----------------------------
-- Table structure for reviews
-- ----------------------------
DROP TABLE IF EXISTS `reviews`;
CREATE TABLE `reviews`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NULL DEFAULT NULL,
  `phoneId` int NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `star` tinyint NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `reviewerId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `iduser`(`userId` ASC) USING BTREE,
  INDEX `idphone`(`phoneId` ASC) USING BTREE,
  INDEX `id`(`id` ASC) USING BTREE,
  INDEX `customerId`(`reviewerId` ASC) USING BTREE,
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`reviewerId`) REFERENCES `reviewers` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 91 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of reviews
-- ----------------------------
INSERT INTO `reviews` VALUES (86, NULL, 1, 'sfd', 3, '2023-05-04 17:27:23', '2023-05-04 17:27:23', 57);
INSERT INTO `reviews` VALUES (87, NULL, 1, 'aaa', 5, '2023-05-04 17:37:46', '2023-05-04 17:37:46', 58);
INSERT INTO `reviews` VALUES (88, NULL, 1, 'aaa', 5, '2023-05-04 17:38:06', '2023-05-04 17:38:06', 59);
INSERT INTO `reviews` VALUES (89, NULL, 1, 'aaa', 5, '2023-05-04 17:38:13', '2023-05-04 17:38:13', 60);
INSERT INTO `reviews` VALUES (90, NULL, 1, 'dsa', 5, '2023-05-04 19:12:39', '2023-05-04 19:12:39', 61);

-- ----------------------------
-- Table structure for sales
-- ----------------------------
DROP TABLE IF EXISTS `sales`;
CREATE TABLE `sales`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `start_at` timestamp NULL DEFAULT NULL,
  `end_at` timestamp NULL DEFAULT NULL,
  `value` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sales
-- ----------------------------
INSERT INTO `sales` VALUES (1, 'Galaxy S23 Ultra giảm 9.5 triệu', NULL, NULL, '2023-01-09 18:17:36', '/assets/images/sales/anh1.png', '2022-09-12 08:36:22', '2025-01-10 08:36:38', 41);
INSERT INTO `sales` VALUES (2, 'Reno8 T Series giá chỉ từ 8.490.000Đ', NULL, NULL, '2023-01-09 18:22:33', '/assets/images/sales/anh2.png', '2023-12-31 05:17:33', '2023-12-31 05:17:33', 20);
INSERT INTO `sales` VALUES (3, 'Đặt gạch galaxy Note 10|10+', NULL, NULL, NULL, '/assets/images/sales/anh6.png', '2022-12-06 22:16:53', '2023-12-30 22:17:33', 30);
INSERT INTO `sales` VALUES (4, 'Xiaomi bộ đôi độc quyền', NULL, NULL, NULL, '/assets/images/sales/anh3.png', '2022-12-06 22:16:53', '2023-12-30 22:17:33', 38);
INSERT INTO `sales` VALUES (5, 'Đặt Xiaomi 13 ưu đãi đến 8.99 triệu', NULL, NULL, NULL, '/assets/images/sales/anh4.jpg', '2022-12-06 22:16:53', '2023-12-30 22:17:33', 39);
INSERT INTO `sales` VALUES (6, 'vivo V25 Series giảm ngay 500.000Đ', NULL, NULL, NULL, '/assets/images/sales/anh5.jpg', '2022-12-06 22:16:53', '2023-12-30 22:17:33', NULL);

-- ----------------------------
-- Table structure for social_account
-- ----------------------------
DROP TABLE IF EXISTS `social_account`;
CREATE TABLE `social_account`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NULL DEFAULT NULL,
  `provider` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `providerId` varbinary(255) NULL DEFAULT NULL,
  `access_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userId`(`userId` ASC) USING BTREE,
  CONSTRAINT `social_account_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of social_account
-- ----------------------------
INSERT INTO `social_account` VALUES (1, 63, 'GOOGLE', NULL, 'ya29.a0Ael9sCPQ0xqvccN5MoVTbi4V-MWr-pnUK6shWhIo4x1n2ejWXxAecttf54V-HNDN--3ZSwm_xMW9kcL2JuwKaTRQGhuFIMQtuc5NkYEYYdSFntVSnDuJNc_9WlAjhc_z0B4ka8jQp980XVCQvKw7rTdoskMwaCgYKAb4SARISFQF4udJhfHLC3kLZYkOFI5YJYwROeA0163', '2023-04-13 23:48:56', '2023-04-13 23:48:56', NULL);
INSERT INTO `social_account` VALUES (2, 63, 'GOOGLE', NULL, 'ya29.a0Ael9sCMFccte6vGjwhNd2mIc2UELQikc8wkxBZiqyI-Z082fiw1Sal-RvOX_rA1oOO9b1fOT0DiRdoqqKNmXqUhIzKkhlrM6KZxxt28YDGXHEhCAiZMt61-IhN1L25r0XSvTXtJcEr1QCrfzn4ODN75ErD6QaCgYKAa4SARISFQF4udJh6YJ3TsVKb2LCk_-wPsX9ug0163', '2023-04-13 23:51:57', '2023-04-13 23:52:02', NULL);
INSERT INTO `social_account` VALUES (3, 63, 'GOOGLE', NULL, 'ya29.a0Ael9sCPXfeid49j_8exCCmibco80AkvCgvPUteYR5MyOq1AOBMgW6_4AtPK-h3r0txSODT330B3b5CARCM29KIY3eHiIsEBD7PFyA9mC9tm-8N4e5bKsmIK5Dj1FZLcaVo5XzS9i7ZFTmTv3sl63kSFXWWtXaCgYKAfQSARISFQF4udJhvCQQg9KCUXq1aAAmzWJegA0163', '2023-04-13 23:53:00', '2023-04-13 23:53:09', NULL);
INSERT INTO `social_account` VALUES (4, 63, 'GOOGLE', NULL, 'ya29.a0Ael9sCOKKvH8GunTaF3qZG9924bhV7YuHfUBODsmHq9tH-5fwU2qNSls1mFpOKl_Gwk51rhEe2Bk6kGgz4j_fCrNt2t_3lSqX6ZTuR7vhWLxH_q9SNV15597i1oxe8cbpylA3vUN1UfPTfmFGFB75RgdacJfaCgYKAeYSARISFQF4udJhdxp3MyVXhBS0e_9jzy8L3g0163', '2023-04-13 23:53:21', '2023-04-13 23:53:21', NULL);

-- ----------------------------
-- Table structure for spec_types
-- ----------------------------
DROP TABLE IF EXISTS `spec_types`;
CREATE TABLE `spec_types`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of spec_types
-- ----------------------------
INSERT INTO `spec_types` VALUES (1, 'RAM', NULL, NULL);
INSERT INTO `spec_types` VALUES (2, 'ROM', NULL, NULL);
INSERT INTO `spec_types` VALUES (3, 'Màn hình', NULL, NULL);
INSERT INTO `spec_types` VALUES (4, 'Camera sau', NULL, NULL);
INSERT INTO `spec_types` VALUES (5, 'Camera trước', NULL, NULL);
INSERT INTO `spec_types` VALUES (6, 'Hệ điều hành & CPU', NULL, NULL);
INSERT INTO `spec_types` VALUES (7, 'Bộ nhớ & Lưu trữ', NULL, NULL);
INSERT INTO `spec_types` VALUES (8, 'Kết nối', NULL, NULL);
INSERT INTO `spec_types` VALUES (9, 'Pin & Sạc', NULL, NULL);
INSERT INTO `spec_types` VALUES (10, 'Tiện ích', NULL, NULL);
INSERT INTO `spec_types` VALUES (11, 'Thông tin chung', NULL, NULL);

-- ----------------------------
-- Table structure for specs
-- ----------------------------
DROP TABLE IF EXISTS `specs`;
CREATE TABLE `specs`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `spec_typeId` int NOT NULL,
  PRIMARY KEY (`id`, `name`, `spec_typeId`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE,
  INDEX `spec_typeId`(`spec_typeId` ASC) USING BTREE,
  CONSTRAINT `specs_ibfk_1` FOREIGN KEY (`spec_typeId`) REFERENCES `spec_types` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 52 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of specs
-- ----------------------------
INSERT INTO `specs` VALUES (1, 'CPU', NULL, NULL, 1);
INSERT INTO `specs` VALUES (2, 'màn hình', NULL, NULL, 1);
INSERT INTO `specs` VALUES (3, 'pin', NULL, NULL, 3);
INSERT INTO `specs` VALUES (4, 'bộ nhớ', NULL, NULL, 3);
INSERT INTO `specs` VALUES (6, 'Màn hình rộng:', NULL, NULL, 3);
INSERT INTO `specs` VALUES (7, 'Độ sáng tối đa:', NULL, NULL, 3);
INSERT INTO `specs` VALUES (8, 'RAM', NULL, NULL, 3);
INSERT INTO `specs` VALUES (13, 'Độ phân giả:', NULL, NULL, 4);
INSERT INTO `specs` VALUES (14, 'Đèn Flash:', NULL, NULL, 4);
INSERT INTO `specs` VALUES (16, 'Quay Siêu chậm (Super Slow Motion)\r\n\r\nChuyên nghiệp (Pro)\r\n\r\nTự động lấy nét (AF)\r\n\r\nHDR\r\n\r\nToàn cảnh (Panorama)\r\n\r\nChống rung quang học (OIS)\r\n\r\nẢnh Raw\r\n\r\nBan đêm (Night Mode)\r\n\r\nQuay chậm (Slow Motion)\r\n\r\nTrôi nhanh thời gian (Time Lapse)\r\n\r\nXóa phông', NULL, NULL, 4);
INSERT INTO `specs` VALUES (17, 'Độ phân giải', NULL, NULL, 5);
INSERT INTO `specs` VALUES (19, 'Hệ điều hành:', NULL, NULL, 6);
INSERT INTO `specs` VALUES (20, 'Chip xử lý (CPU):', NULL, NULL, 6);
INSERT INTO `specs` VALUES (21, 'Tốc độ CPU:', NULL, NULL, 6);
INSERT INTO `specs` VALUES (22, 'Chip đồ họa (GPU):', NULL, NULL, 6);
INSERT INTO `specs` VALUES (24, 'Dung lượng lưu trữ:', NULL, NULL, 7);
INSERT INTO `specs` VALUES (25, 'Dung lượng còn lại (khả dụng) khoảng:', NULL, NULL, 7);
INSERT INTO `specs` VALUES (26, 'Danh bạ:', NULL, NULL, 7);
INSERT INTO `specs` VALUES (27, 'Mạng di động:', NULL, NULL, 8);
INSERT INTO `specs` VALUES (28, 'SIM:', NULL, NULL, 8);
INSERT INTO `specs` VALUES (29, 'Wifi:', NULL, NULL, 8);
INSERT INTO `specs` VALUES (30, 'GPS:', NULL, NULL, 8);
INSERT INTO `specs` VALUES (31, 'Bluetooth:', NULL, NULL, 8);
INSERT INTO `specs` VALUES (32, 'Cổng kết nối/sạc:', NULL, NULL, 8);
INSERT INTO `specs` VALUES (33, 'Jack tai nghe:', NULL, NULL, 8);
INSERT INTO `specs` VALUES (34, 'Kết nối khác:', NULL, NULL, 8);
INSERT INTO `specs` VALUES (35, 'Dung lượng pin:', NULL, NULL, 9);
INSERT INTO `specs` VALUES (36, 'Loại pin:', NULL, NULL, 9);
INSERT INTO `specs` VALUES (37, 'Hỗ trợ sạc tối đa:', NULL, NULL, 9);
INSERT INTO `specs` VALUES (38, 'Công nghệ pin:', NULL, NULL, 9);
INSERT INTO `specs` VALUES (39, 'Bảo mật nâng cao:', NULL, NULL, 10);
INSERT INTO `specs` VALUES (43, 'Tính năng đặc biệt:', NULL, NULL, 10);
INSERT INTO `specs` VALUES (44, 'Kháng nước, bụi:', NULL, NULL, 10);
INSERT INTO `specs` VALUES (45, 'Ghi âm:', NULL, NULL, 10);
INSERT INTO `specs` VALUES (46, 'Xem phim:', NULL, NULL, 10);
INSERT INTO `specs` VALUES (47, 'Nghe nhạc:', NULL, NULL, 10);
INSERT INTO `specs` VALUES (48, 'Thiết kế:', NULL, NULL, 11);
INSERT INTO `specs` VALUES (49, 'Chất liệu:', NULL, NULL, 11);
INSERT INTO `specs` VALUES (50, 'Kích thước, khối lượng:', NULL, NULL, 11);
INSERT INTO `specs` VALUES (51, 'Thời điểm ra mắt:', NULL, NULL, 11);

-- ----------------------------
-- Table structure for states
-- ----------------------------
DROP TABLE IF EXISTS `states`;
CREATE TABLE `states`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`, `name`, `table`) USING BTREE,
  INDEX `id`(`id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of states
-- ----------------------------
INSERT INTO `states` VALUES (1, 'dang giao hang', 'orders', NULL, '0000-00-00 00:00:00');
INSERT INTO `states` VALUES (2, 'da giao hang', 'orders', NULL, '0000-00-00 00:00:00');
INSERT INTO `states` VALUES (3, 'dang kich hoat', '', NULL, NULL);
INSERT INTO `states` VALUES (4, 'chua kich hoat', '', NULL, NULL);
INSERT INTO `states` VALUES (5, 'dang bi khoa', '', NULL, NULL);
INSERT INTO `states` VALUES (6, 'dang canh cao', '', NULL, NULL);
INSERT INTO `states` VALUES (7, 'DANG BAN', 'phones', NULL, NULL);
INSERT INTO `states` VALUES (8, 'CHUA ACTIVE', 'users', NULL, NULL);
INSERT INTO `states` VALUES (9, 'DANG HOAT DONG', 'users', NULL, NULL);
INSERT INTO `states` VALUES (10, 'DA XOA', 'users', NULL, NULL);
INSERT INTO `states` VALUES (11, 'DANG XU LY', 'orders', NULL, NULL);
INSERT INTO `states` VALUES (12, 'DA XOA', 'phones', NULL, NULL);

-- ----------------------------
-- Table structure for transports
-- ----------------------------
DROP TABLE IF EXISTS `transports`;
CREATE TABLE `transports`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `weight` double NULL DEFAULT NULL,
  `userId` int NULL DEFAULT NULL,
  `delivery_date` timestamp NULL DEFAULT NULL,
  `arrival_date` timestamp NULL DEFAULT NULL,
  `destination` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `departure` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `feeship` int NULL DEFAULT NULL,
  `distance` double NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userId`(`userId` ASC) USING BTREE,
  CONSTRAINT `transports_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of transports
-- ----------------------------

-- ----------------------------
-- Table structure for trashs
-- ----------------------------
DROP TABLE IF EXISTS `trashs`;
CREATE TABLE `trashs`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `record` int NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of trashs
-- ----------------------------

-- ----------------------------
-- Table structure for user_voucher
-- ----------------------------
DROP TABLE IF EXISTS `user_voucher`;
CREATE TABLE `user_voucher`  (
  `userId` int NOT NULL,
  `codeId` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total` int NULL DEFAULT NULL,
  PRIMARY KEY (`userId`, `codeId`) USING BTREE,
  INDEX `user_voucher_ibfk_2`(`codeId` ASC) USING BTREE,
  CONSTRAINT `user_voucher_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `user_voucher_ibfk_2` FOREIGN KEY (`codeId`) REFERENCES `vouchers` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_voucher
-- ----------------------------

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `gender` bit(1) NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` bit(1) NULL DEFAULT NULL,
  `permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `isDelete` bit(1) NULL DEFAULT NULL,
  `restored_by` int NULL DEFAULT NULL,
  `restored_at` timestamp NULL DEFAULT NULL,
  `enable` bit(1) NULL DEFAULT NULL,
  `method_pass` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `phone`(`phone` ASC) USING BTREE,
  INDEX `id`(`id` ASC) USING BTREE,
  INDEX `permissionId`(`permission` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 64 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, '0377162713', '$2a$10$xAjGGQf/23Gx8RcDZaRnEObKnA1/auGfKxQ7pEn3yQyeFVDZVkK4C', 'TRẦN HỮU DÂN123', 'Hồ Chí Minh', b'1', '20130218@st.hcmuaf.edu.vn', NULL, '2023-04-14 12:06:19', b'1', 'ADMIN', '/assets/images/user/348703576-Screenshot-(431).png', b'0', NULL, NULL, b'1', b'1');
INSERT INTO `users` VALUES (2, '0377162712', '$2a$10$Flc/WHD4wyj6rjUqc3waIOPIUisLNFW9NlQLXGOGQEkwjO2lpBImm', 'tran huu  123 123 123', 'hjkads123', b'1', '1234@gmail.com', NULL, '2023-02-06 02:06:16', b'1', 'ADMIN', '/assets/images/user/348703576-Screenshot-(431).png', b'0', NULL, NULL, b'1', b'1');
INSERT INTO `users` VALUES (62, '03933269582', NULL, 'Phạm Thùy Tiên', 'hcm', b'0', '20130432@st.hcmuaf.edu.vn', '2023-02-28 21:29:40', '2023-02-28 21:29:54', b'1', 'ADMIN', NULL, b'0', NULL, NULL, b'1', b'1');
INSERT INTO `users` VALUES (63, NULL, NULL, 'dan tran', NULL, b'0', 'danbanbanhbeo@gmail.com', '2023-04-13 23:48:56', '2023-04-13 23:53:21', b'1', 'USER', 'https://lh3.googleusercontent.com/a/AGNmyxajIzom_iw-qTQEvkiDhrxzSB2023GQ46DHo5SF=s96-c', b'0', NULL, NULL, NULL, b'0');

-- ----------------------------
-- Table structure for vendors
-- ----------------------------
DROP TABLE IF EXISTS `vendors`;
CREATE TABLE `vendors`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of vendors
-- ----------------------------
INSERT INTO `vendors` VALUES (1, 'nhà cung cấp iphone', 'USA', '01020102', 'iphone@gmail.com', NULL, NULL);
INSERT INTO `vendors` VALUES (2, 'nhà cung cấp iphone', 'USA', '01020102', 'iphone@gmail.com', NULL, NULL);
INSERT INTO `vendors` VALUES (3, 'nhà cung cấp samsung', 'china', '023010023020', 'samsung@gmail.com', NULL, NULL);

-- ----------------------------
-- Table structure for voucher_type
-- ----------------------------
DROP TABLE IF EXISTS `voucher_type`;
CREATE TABLE `voucher_type`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of voucher_type
-- ----------------------------
INSERT INTO `voucher_type` VALUES (1, 'Voucher giảm giá phần trăm', ' được sử dụng để giảm giá cho sản phẩm hoặc dịch vụ một cách cụ thể, ví dụ như giảm 10%', 'GG1');
INSERT INTO `voucher_type` VALUES (2, 'Voucher giảm giá trừ tiền', 'được sử dụng để  giảm 20.000đ', 'GG2');
INSERT INTO `voucher_type` VALUES (3, 'free ship', NULL, 'FS');
INSERT INTO `voucher_type` VALUES (4, 'tặng quà', 'khuyến mãi thêm', 'TQ');
INSERT INTO `voucher_type` VALUES (5, 'tích điểm ', 'cộng thêm điểm', 'TD');
INSERT INTO `voucher_type` VALUES (6, 'vòng quay', 'vòng quay may mắn', 'VQ');
INSERT INTO `voucher_type` VALUES (7, 'Voucher miễn phí', 'được cung cấp miễn phí cho khách hàng mua sản phẩm hoặc dịch vụ nhất định.', NULL);
INSERT INTO `voucher_type` VALUES (8, 'Voucher tặng kèm', ' được tặng kèm cho khách hàng mua sản phẩm hoặc dịch vụ nhất định.', NULL);
INSERT INTO `voucher_type` VALUES (9, 'Voucher quà tặng', 'được sử dụng để tặng quà cho khách hàng như phiếu mua hàng, phiếu quà tặng,...', NULL);
INSERT INTO `voucher_type` VALUES (10, 'Voucher sử dụng trong lần mua tiếp theo', 'được sử dụng để khuyến khích khách hàng quay lại mua sản phẩm hoặc dịch vụ lần tiếp theo.', NULL);
INSERT INTO `voucher_type` VALUES (11, 'Voucher giảm giá cho sản phẩm hoặc dịch vụ mới', 'được sử dụng để khuyến khích khách hàng thử sản phẩm hoặc dịch vụ mới của doanh nghiệp', NULL);

-- ----------------------------
-- Table structure for vouchers
-- ----------------------------
DROP TABLE IF EXISTS `vouchers`;
CREATE TABLE `vouchers`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `value` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `start_at` timestamp NULL DEFAULT NULL,
  `end_at` timestamp NULL DEFAULT NULL,
  `total` int NULL DEFAULT NULL,
  `type` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `code`(`code` ASC) USING BTREE,
  INDEX `type`(`type` ASC) USING BTREE,
  CONSTRAINT `type` FOREIGN KEY (`type`) REFERENCES `voucher_type` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of vouchers
-- ----------------------------

-- ----------------------------
-- Table structure for warranties
-- ----------------------------
DROP TABLE IF EXISTS `warranties`;
CREATE TABLE `warranties`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `userId` int NULL DEFAULT NULL,
  `phoneId` int NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `finished_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userId`(`userId` ASC) USING BTREE,
  INDEX `phoneId`(`phoneId` ASC) USING BTREE,
  CONSTRAINT `warranties_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `warranties_ibfk_3` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of warranties
-- ----------------------------
INSERT INTO `warranties` VALUES (3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for warranty_history
-- ----------------------------
DROP TABLE IF EXISTS `warranty_history`;
CREATE TABLE `warranty_history`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `warrantyId` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `finished_at` timestamp NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `warrantyId`(`warrantyId` ASC) USING BTREE,
  CONSTRAINT `warranty_history_ibfk_1` FOREIGN KEY (`warrantyId`) REFERENCES `warranties` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of warranty_history
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
