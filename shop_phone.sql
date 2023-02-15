/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 100422
 Source Host           : localhost:3306
 Source Schema         : shop_phone

 Target Server Type    : MySQL
 Target Server Version : 100422
 File Encoding         : 65001

 Date: 15/02/2023 10:21:29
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
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `group` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `code`(`code`) USING BTREE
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
-- Table structure for brands
-- ----------------------------
DROP TABLE IF EXISTS `brands`;
CREATE TABLE `brands`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `country` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of brands
-- ----------------------------
INSERT INTO `brands` VALUES (1, 'samsung2', 'https://images.fpt.shop/unsafe/fit-in/108x40/filters:quality(90):fill(white)/fptshop.com.vn/Uploads/Originals/2020/8/26/637340491304997311_Oppo@2x.jpg', NULL, '2023-01-09 17:37:17', 'korea');
INSERT INTO `brands` VALUES (2, 'iphone', 'https://images.fpt.shop/unsafe/fit-in/108x40/filters:quality(90):fill(white)/fptshop.com.vn/Uploads/Originals/2020/8/26/637340491304997311_Oppo@2x.jpg', NULL, NULL, 'usa');
INSERT INTO `brands` VALUES (3, 'das', 'https://images.fpt.shop/unsafe/fit-in/108x40/filters:quality(90):fill(white)/fptshop.com.vn/Uploads/Originals/2020/8/26/637340491304997311_Oppo@2x.jpg', NULL, NULL, NULL);
INSERT INTO `brands` VALUES (4, '321321', 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL);
INSERT INTO `brands` VALUES (5, 'ajkshldj', 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL);
INSERT INTO `brands` VALUES (6, 'kjdasn', 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL);
INSERT INTO `brands` VALUES (7, 'alkdihas', 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL);
INSERT INTO `brands` VALUES (8, 'loiahosd', 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL);
INSERT INTO `brands` VALUES (9, 'dhasoidl', 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for caps
-- ----------------------------
DROP TABLE IF EXISTS `caps`;
CREATE TABLE `caps`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `cap` int NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `cap`(`cap`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of caps
-- ----------------------------
INSERT INTO `caps` VALUES (1, 128, NULL, NULL, 'gb');
INSERT INTO `caps` VALUES (2, 256, NULL, NULL, 'gb');
INSERT INTO `caps` VALUES (3, 5000, NULL, '2023-01-09 18:44:30', 'gb');

-- ----------------------------
-- Table structure for cart_items
-- ----------------------------
DROP TABLE IF EXISTS `cart_items`;
CREATE TABLE `cart_items`  (
  `phoneId` int NOT NULL,
  `colorId` int NOT NULL,
  `quantity` int NULL DEFAULT NULL,
  `price` int NULL DEFAULT NULL,
  `isSave` int NULL DEFAULT NULL,
  `userId` int NOT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`userId`, `colorId`, `phoneId`) USING BTREE,
  INDEX `phoneId`(`phoneId`) USING BTREE,
  INDEX `colorId`(`colorId`) USING BTREE,
  CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `cart_items_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cart_items
-- ----------------------------
INSERT INTO `cart_items` VALUES (1, 1, 1, 1998, 1, 1, '2023-01-10 19:16:51', '2023-01-10 19:16:51');

-- ----------------------------
-- Table structure for codes
-- ----------------------------
DROP TABLE IF EXISTS `codes`;
CREATE TABLE `codes`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `value` int NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `start_at` timestamp(0) NULL DEFAULT NULL,
  `end_at` timestamp(0) NULL DEFAULT NULL,
  `unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `code`(`code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of codes
-- ----------------------------
INSERT INTO `codes` VALUES (1, 'ahdias', 0, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `codes` VALUES (2, 'asdsad`', 132, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for colors
-- ----------------------------
DROP TABLE IF EXISTS `colors`;
CREATE TABLE `colors`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of colors
-- ----------------------------
INSERT INTO `colors` VALUES (1, 'do', '2022-11-29 22:10:27', NULL, NULL);
INSERT INTO `colors` VALUES (2, 'xanh', NULL, NULL, NULL);
INSERT INTO `colors` VALUES (3, 'tim', NULL, NULL, NULL);
INSERT INTO `colors` VALUES (4, 'vang', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for confirmationtoken
-- ----------------------------
DROP TABLE IF EXISTS `confirmationtoken`;
CREATE TABLE `confirmationtoken`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `expired_at` timestamp(0) NULL DEFAULT NULL,
  `confirmed_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of confirmationtoken
-- ----------------------------
INSERT INTO `confirmationtoken` VALUES (1, 'beab6b93-745a-4dd9-91be-02d0d441d16c', '2023-01-06 01:09:29', '2023-01-07 01:09:29', NULL);
INSERT INTO `confirmationtoken` VALUES (2, '118e9248-1456-43b1-9d98-0db59f2be87a', '2023-01-06 01:36:31', '2023-01-07 01:36:31', NULL);
INSERT INTO `confirmationtoken` VALUES (3, '123', '2023-01-06 15:55:26', '2023-01-06 16:10:26', NULL);
INSERT INTO `confirmationtoken` VALUES (4, 'bc72d6bc-273d-4cbd-992b-f21f0cab848c', '2023-01-06 15:56:12', '2023-01-06 16:11:12', NULL);
INSERT INTO `confirmationtoken` VALUES (5, 'a521cfd9-a620-49d9-ae67-13353a8d25f1', '2023-01-06 15:59:09', '2023-01-06 16:14:09', NULL);
INSERT INTO `confirmationtoken` VALUES (6, 'f28a79ce-4d88-4cdb-8c1c-4878ba3d2a23', '2023-01-06 16:02:20', '2023-01-06 16:17:20', NULL);
INSERT INTO `confirmationtoken` VALUES (7, 'ce03160c-b856-4f56-b1c6-6ff3b5259e34', '2023-01-06 16:04:25', '2023-01-06 16:19:25', NULL);
INSERT INTO `confirmationtoken` VALUES (8, '3e386637-c671-49d2-a21a-bfa9d0f1c6cb', '2023-01-06 16:11:17', '2023-01-06 16:26:17', NULL);
INSERT INTO `confirmationtoken` VALUES (9, 'dbc04083-3c76-4b49-88b3-03023e6b79c6', '2023-01-06 16:21:00', '2023-01-06 16:36:00', NULL);
INSERT INTO `confirmationtoken` VALUES (10, 'e7b80d33-9ad3-4dea-a8fe-c8b6617bb27a', '2023-01-06 16:26:20', '2023-01-06 16:41:20', NULL);
INSERT INTO `confirmationtoken` VALUES (11, '844dd7cf-94ec-4992-adaf-186995e722ee', '2023-01-06 17:29:38', '2023-01-06 17:44:38', '2023-01-06 17:29:52');
INSERT INTO `confirmationtoken` VALUES (12, 'ad9b5e0d-74c5-43f1-aa01-5ab6b81fe220', '2023-01-06 21:42:21', '2023-01-06 21:57:21', '2023-01-06 21:42:49');
INSERT INTO `confirmationtoken` VALUES (13, '66485da5-e531-4b69-a8b3-44df1a82d355', '2023-01-06 22:00:48', '2023-01-06 22:15:48', NULL);
INSERT INTO `confirmationtoken` VALUES (14, '26dcd019-b0ff-4545-a5b7-a9e1c23580c7', '2023-01-07 02:19:55', '2023-01-07 02:34:55', NULL);
INSERT INTO `confirmationtoken` VALUES (15, 'db65ed14-3f7c-4de3-9205-c3f347833b72', '2023-01-07 02:56:59', '2023-01-07 03:11:59', NULL);
INSERT INTO `confirmationtoken` VALUES (16, 'f8638af3-333f-4a24-b3a5-4389e775a6e3', '2023-01-07 02:57:34', '2023-01-07 03:12:34', NULL);
INSERT INTO `confirmationtoken` VALUES (17, '6456604a-5274-41eb-a0c4-479cb17bedba', '2023-01-07 02:58:02', '2023-01-07 03:13:02', NULL);
INSERT INTO `confirmationtoken` VALUES (18, 'dab07a95-4902-4bf2-afc6-9cdf72cf63d7', '2023-01-10 06:28:51', '2023-01-10 06:43:51', '2023-01-10 06:29:02');
INSERT INTO `confirmationtoken` VALUES (19, 'dd8590a7-d5b6-4bd8-99f6-a037f025dd2a', '2023-01-10 06:32:08', '2023-01-10 06:47:08', NULL);
INSERT INTO `confirmationtoken` VALUES (20, 'f1124cf3-3e3a-4438-ba89-8067b978a3c8', '2023-01-10 06:36:03', '2023-01-10 06:51:03', NULL);
INSERT INTO `confirmationtoken` VALUES (21, '96ee5f44-e1de-493e-929b-4195e3d20e74', '2023-01-10 06:39:14', '2023-01-10 06:54:14', NULL);
INSERT INTO `confirmationtoken` VALUES (22, '6e7fba3e-738b-4cf9-96da-ef0b6083adc3', '2023-01-10 06:41:19', '2023-01-10 06:56:19', NULL);
INSERT INTO `confirmationtoken` VALUES (23, '12bc939d-4c8c-4192-8221-549dc5febfb3', '2023-01-10 06:42:22', '2023-01-10 06:57:22', '2023-01-10 06:42:33');
INSERT INTO `confirmationtoken` VALUES (24, 'aab22b0c-bf37-41a2-9404-cf6d2a62030f', '2023-01-10 06:49:32', '2023-01-10 07:04:32', '2023-01-10 06:49:41');
INSERT INTO `confirmationtoken` VALUES (25, 'ce9f49d7-f390-4378-ae79-ef3d0d150411', '2023-01-10 12:07:28', '2023-01-10 12:22:28', NULL);
INSERT INTO `confirmationtoken` VALUES (26, '2ee166b0-dcd2-4900-94b2-87d007d4a7d1', '2023-01-10 14:03:27', '2023-01-10 14:18:27', NULL);
INSERT INTO `confirmationtoken` VALUES (27, '19eca7b3-6ece-4347-ac45-28b142fbc929', '2023-01-11 14:44:30', '2023-01-11 14:59:30', '2023-01-11 14:44:56');
INSERT INTO `confirmationtoken` VALUES (28, '5a7235bf-9e1f-4843-b84f-884c2207d6fc', '2023-01-11 15:30:58', '2023-01-11 15:45:58', '2023-01-11 15:31:11');
INSERT INTO `confirmationtoken` VALUES (29, 'fc9dfd7b-be03-4ab4-8ec5-46edfdbccd44', '2023-01-11 15:31:53', '2023-01-11 15:46:53', '2023-01-11 15:32:39');
INSERT INTO `confirmationtoken` VALUES (30, '5795c9a9-7fe1-4f3d-9845-27bb5ef004bc', '2023-02-04 15:35:48', '2023-02-04 15:50:48', NULL);
INSERT INTO `confirmationtoken` VALUES (31, 'be22d2cb-bfa9-4921-bcc0-4c3d27b7f893', '2023-02-10 22:07:24', '2023-02-10 22:22:24', NULL);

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
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `gender` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of customers
-- ----------------------------
INSERT INTO `customers` VALUES (1, 'tran  huu dan', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `customers` VALUES (2, 'tran huu dan dan', 'dandandan@gmail.com', '03030303', NULL, '2023-01-03 20:31:41', '2023-01-03 20:31:41', NULL);
INSERT INTO `customers` VALUES (3, 'dan nha', 'danne@gmail.com', '01010101', NULL, '2023-01-03 22:08:07', '2023-01-03 22:08:07', NULL);
INSERT INTO `customers` VALUES (4, 'ljk', 'danlathangcho@gmail.com', '789', NULL, '2023-02-10 15:25:05', '2023-02-10 15:25:05', b'0');
INSERT INTO `customers` VALUES (5, 'jkl', 'danlathangcho@gmail.com', '789', NULL, '2023-02-10 15:29:43', '2023-02-10 15:29:43', b'0');

-- ----------------------------
-- Table structure for images
-- ----------------------------
DROP TABLE IF EXISTS `images`;
CREATE TABLE `images`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `phoneId` int NULL DEFAULT NULL,
  `created_at` datetime(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idphone`(`phoneId`) USING BTREE,
  CONSTRAINT `images_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 80 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of images
-- ----------------------------
INSERT INTO `images` VALUES (4, '/images/dienthoai.jpg', 'dsad', 1, '2022-12-06 03:40:15', NULL);
INSERT INTO `images` VALUES (5, '/images/dienthoai.jpg', 'Dsa', 1, NULL, NULL);
INSERT INTO `images` VALUES (8, 'dsad', NULL, 2, NULL, NULL);
INSERT INTO `images` VALUES (10, 'em be thui', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (11, 'em be thui 2', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (12, 'em be thui', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (13, 'em be thui 2', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (15, 'dannnn', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (16, 'dannnn', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (18, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (19, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (20, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (21, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (22, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (23, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (24, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (25, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (26, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (27, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (28, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (29, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (30, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (31, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (32, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (33, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (34, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (35, 'em be thui', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (36, 'em be thui', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (37, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (38, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (39, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (40, 'em besssss', NULL, NULL, NULL, NULL);
INSERT INTO `images` VALUES (41, 'em be thui', NULL, 34, NULL, NULL);
INSERT INTO `images` VALUES (42, 'em be thui 2', NULL, 34, NULL, NULL);
INSERT INTO `images` VALUES (43, 'em be thui', NULL, 35, NULL, NULL);
INSERT INTO `images` VALUES (44, 'em be thui 2', NULL, 35, NULL, NULL);
INSERT INTO `images` VALUES (45, 'em be thui', NULL, 36, NULL, NULL);
INSERT INTO `images` VALUES (46, 'em be thui 2', NULL, 36, NULL, NULL);
INSERT INTO `images` VALUES (47, 'em be thui', NULL, 37, NULL, NULL);
INSERT INTO `images` VALUES (48, 'em be thui 2', NULL, 37, NULL, NULL);
INSERT INTO `images` VALUES (49, 'em be thui 2 anh 2 ', NULL, 38, NULL, NULL);
INSERT INTO `images` VALUES (50, 'em be thui iphone ma kim cuong', NULL, 38, NULL, NULL);
INSERT INTO `images` VALUES (51, NULL, 'abc', 46, '2022-12-06 00:53:50', '2022-12-06 00:53:50');
INSERT INTO `images` VALUES (52, NULL, 'abc', 54, '2022-12-06 01:44:28', '2022-12-06 01:44:28');
INSERT INTO `images` VALUES (53, NULL, 'abc', 55, '2022-12-06 01:45:33', '2022-12-06 01:45:33');
INSERT INTO `images` VALUES (55, NULL, 'dasdas', 1, '2023-01-09 21:55:17', '2023-01-09 21:55:17');
INSERT INTO `images` VALUES (56, NULL, '123456y123', 1, '2023-01-09 22:07:49', '2023-01-09 22:09:43');
INSERT INTO `images` VALUES (68, '/assets/images/phone/Screenshot (431).png', '1', 1, '2023-02-06 00:36:12', '2023-02-06 00:36:12');
INSERT INTO `images` VALUES (70, '/assets/images/phone/Screenshot (433).png', '136', 1, '2023-02-06 00:41:51', '2023-02-06 18:53:56');
INSERT INTO `images` VALUES (78, '/assets/images/phone/568355204-Screenshot-(429).png', '6', 1, '2023-02-06 18:55:18', '2023-02-06 18:55:18');
INSERT INTO `images` VALUES (79, '/assets/images/phone/Screenshot (440).png', '8', 1, '2023-02-06 18:58:26', '2023-02-06 18:58:26');

-- ----------------------------
-- Table structure for models
-- ----------------------------
DROP TABLE IF EXISTS `models`;
CREATE TABLE `models`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `brandId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE,
  INDEX `brandId`(`brandId`) USING BTREE,
  CONSTRAINT `models_ibfk_1` FOREIGN KEY (`brandId`) REFERENCES `brands` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of models
-- ----------------------------
INSERT INTO `models` VALUES (1, 'IPHONE12', NULL, '2023-01-09 19:02:11', NULL, 1);
INSERT INTO `models` VALUES (2, 'samsung', NULL, NULL, '5246yu5', 1);
INSERT INTO `models` VALUES (3, 'opppo', NULL, NULL, '4324', 1);
INSERT INTO `models` VALUES (4, 'xiaomi', NULL, NULL, '213', 4);
INSERT INTO `models` VALUES (5, 'lenovo', NULL, NULL, '3567453', 2);
INSERT INTO `models` VALUES (6, 'das', '2023-01-09 18:00:50', '2023-01-09 18:00:50', NULL, 3);

-- ----------------------------
-- Table structure for order_detail
-- ----------------------------
DROP TABLE IF EXISTS `order_detail`;
CREATE TABLE `order_detail`  (
  `quantity` int NULL DEFAULT NULL,
  `price` int NULL DEFAULT NULL,
  `discount` int NULL DEFAULT NULL,
  `phoneId` int NOT NULL,
  `orderId` int NOT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `colorId` int NOT NULL,
  PRIMARY KEY (`phoneId`, `orderId`, `colorId`) USING BTREE,
  INDEX `orderId`(`orderId`) USING BTREE,
  CONSTRAINT `order_detail_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `order_detail_ibfk_2` FOREIGN KEY (`orderId`) REFERENCES `orders` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order_detail
-- ----------------------------
INSERT INTO `order_detail` VALUES (2, 123, 10, 1, 1, '2022-12-27 10:32:34', NULL, 1);
INSERT INTO `order_detail` VALUES (14, 0, 0, 1, 2, '2022-12-18 10:32:39', NULL, 2);
INSERT INTO `order_detail` VALUES (14, 0, 0, 2, 1, '2022-12-14 10:32:46', NULL, 3);
INSERT INTO `order_detail` VALUES (1, 0, 0, 2, 2, '2022-12-23 10:32:50', NULL, 4);
INSERT INTO `order_detail` VALUES (4, 23, 2, 2, 3, '2022-12-21 10:32:42', NULL, 5);
INSERT INTO `order_detail` VALUES (1, 2000, NULL, 2, 12, '2023-01-11 15:37:33', '2023-01-11 15:37:33', 2);

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NULL DEFAULT NULL,
  `customerId` int NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `payment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `total` int NULL DEFAULT NULL,
  `codeId` int NULL DEFAULT NULL,
  `order_stateId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `customerId`(`customerId`) USING BTREE,
  INDEX `userID`(`userId`) USING BTREE,
  INDEX `codeId`(`codeId`) USING BTREE,
  INDEX `order_stateId`(`order_stateId`) USING BTREE,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`customerId`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `orders_ibfk_5` FOREIGN KEY (`codeId`) REFERENCES `codes` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `orders_ibfk_6` FOREIGN KEY (`order_stateId`) REFERENCES `states` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (1, 1, NULL, '2023-01-25 10:30:46', NULL, 'qua the', 1, NULL, 11);
INSERT INTO `orders` VALUES (2, 2, NULL, '2022-12-01 10:30:41', NULL, 'lay hang', 1, NULL, 11);
INSERT INTO `orders` VALUES (3, 1, NULL, '2022-12-15 10:30:37', NULL, 'thanh toan qua the', 2, 1, 11);
INSERT INTO `orders` VALUES (4, 1, NULL, '2022-12-13 10:30:33', NULL, 'thanh toan qua the', 3, 1, 11);
INSERT INTO `orders` VALUES (5, 1, NULL, '2022-12-05 10:30:54', NULL, 'thanh toan qua the', 4, 1, 11);
INSERT INTO `orders` VALUES (6, 1, NULL, NULL, NULL, NULL, NULL, NULL, 11);
INSERT INTO `orders` VALUES (7, 1, NULL, NULL, NULL, 'das', NULL, NULL, 11);
INSERT INTO `orders` VALUES (8, 1, NULL, NULL, NULL, 'das', 2, NULL, 11);
INSERT INTO `orders` VALUES (11, 1, NULL, NULL, NULL, 'dsa', 20, 2, 11);
INSERT INTO `orders` VALUES (12, 26, NULL, '2023-01-11 15:37:33', '2023-01-11 15:37:33', NULL, 2000, NULL, 11);

-- ----------------------------
-- Table structure for permission_action
-- ----------------------------
DROP TABLE IF EXISTS `permission_action`;
CREATE TABLE `permission_action`  (
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `licensed` bit(1) NULL DEFAULT NULL,
  `userId` int NOT NULL,
  `actionId` int NOT NULL,
  PRIMARY KEY (`userId`, `actionId`) USING BTREE,
  INDEX `actionId`(`actionId`) USING BTREE,
  CONSTRAINT `permission_action_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `permission_action_ibfk_2` FOREIGN KEY (`actionId`) REFERENCES `actions` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of permission_action
-- ----------------------------
INSERT INTO `permission_action` VALUES ('2023-01-08 19:30:58', '2023-01-09 00:01:16', b'0', 1, 3);
INSERT INTO `permission_action` VALUES ('2023-01-08 11:13:14', '2023-01-08 11:13:14', b'1', 1, 4);
INSERT INTO `permission_action` VALUES ('2023-01-08 13:47:56', '2023-01-08 13:47:56', b'1', 1, 8);
INSERT INTO `permission_action` VALUES ('2023-01-08 11:15:23', '2023-01-08 11:15:23', b'0', 1, 9);
INSERT INTO `permission_action` VALUES ('2023-01-08 11:13:46', '2023-01-08 11:13:46', b'0', 1, 10);
INSERT INTO `permission_action` VALUES (NULL, NULL, b'1', 2, 1);
INSERT INTO `permission_action` VALUES (NULL, NULL, b'1', 2, 2);
INSERT INTO `permission_action` VALUES (NULL, NULL, b'1', 2, 3);
INSERT INTO `permission_action` VALUES ('2023-01-09 08:48:51', '2023-01-09 08:48:51', b'1', 2, 13);
INSERT INTO `permission_action` VALUES ('2023-01-08 09:26:29', '2023-01-08 09:26:29', b'1', 3, 4);
INSERT INTO `permission_action` VALUES ('2023-01-08 07:56:19', '2023-01-08 07:56:19', b'1', 5, 1);
INSERT INTO `permission_action` VALUES ('2023-01-08 08:00:33', '2023-01-08 08:00:33', b'0', 5, 2);
INSERT INTO `permission_action` VALUES ('2023-01-08 08:14:54', '2023-01-08 08:14:54', b'0', 5, 3);

-- ----------------------------
-- Table structure for phone_cap
-- ----------------------------
DROP TABLE IF EXISTS `phone_cap`;
CREATE TABLE `phone_cap`  (
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `phoneId` int NOT NULL,
  `capId` int NOT NULL,
  `phone_capId` int NULL DEFAULT NULL,
  PRIMARY KEY (`capId`, `phoneId`) USING BTREE,
  INDEX `phoneId`(`phoneId`) USING BTREE,
  INDEX `phone_capId`(`phone_capId`) USING BTREE,
  CONSTRAINT `phone_cap_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phone_cap_ibfk_2` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phone_cap_ibfk_3` FOREIGN KEY (`phone_capId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of phone_cap
-- ----------------------------
INSERT INTO `phone_cap` VALUES (NULL, NULL, 1, 1, 3);
INSERT INTO `phone_cap` VALUES ('2023-01-09 19:36:18', '2023-01-09 19:36:35', 2, 1, 3);
INSERT INTO `phone_cap` VALUES (NULL, NULL, 3, 1, 1);
INSERT INTO `phone_cap` VALUES (NULL, '2023-01-09 20:05:24', 1, 2, 7);
INSERT INTO `phone_cap` VALUES (NULL, NULL, 2, 2, 6);
INSERT INTO `phone_cap` VALUES (NULL, NULL, 3, 2, 2);
INSERT INTO `phone_cap` VALUES (NULL, '2023-01-09 19:37:14', 2, 3, 4);
INSERT INTO `phone_cap` VALUES (NULL, NULL, 3, 3, 6);

-- ----------------------------
-- Table structure for phone_color
-- ----------------------------
DROP TABLE IF EXISTS `phone_color`;
CREATE TABLE `phone_color`  (
  `colorId` int NOT NULL,
  `phoneId` int NOT NULL,
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `total` int NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`phoneId`, `colorId`) USING BTREE,
  INDEX `colorId`(`colorId`) USING BTREE,
  CONSTRAINT `phone_color_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phone_color_ibfk_2` FOREIGN KEY (`colorId`) REFERENCES `colors` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of phone_color
-- ----------------------------
INSERT INTO `phone_color` VALUES (1, 1, NULL, 222, NULL, '2023-01-09 20:02:25');
INSERT INTO `phone_color` VALUES (2, 1, '/images/dienthoai.jpg', NULL, NULL, NULL);
INSERT INTO `phone_color` VALUES (1, 2, '', NULL, NULL, NULL);
INSERT INTO `phone_color` VALUES (2, 2, '/images/dienthoai.jpg', NULL, NULL, NULL);
INSERT INTO `phone_color` VALUES (3, 2, '/images/dienthoai.jpg', NULL, NULL, NULL);
INSERT INTO `phone_color` VALUES (4, 2, NULL, NULL, NULL, NULL);
INSERT INTO `phone_color` VALUES (1, 4, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for phone_promot
-- ----------------------------
DROP TABLE IF EXISTS `phone_promot`;
CREATE TABLE `phone_promot`  (
  `promotId` int NOT NULL,
  `phoneId` int NOT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `end_at` timestamp(0) NULL DEFAULT NULL,
  `start_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`promotId`, `phoneId`) USING BTREE,
  INDEX `idphone`(`phoneId`) USING BTREE,
  INDEX `idsale`(`promotId`) USING BTREE,
  CONSTRAINT `phone_promot_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phone_promot_ibfk_2` FOREIGN KEY (`promotId`) REFERENCES `promots` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of phone_promot
-- ----------------------------
INSERT INTO `phone_promot` VALUES (1, 1, NULL, '2023-01-09 20:07:05', '2023-02-11 05:17:33', '2022-10-31 21:16:57');
INSERT INTO `phone_promot` VALUES (1, 3, NULL, '2022-12-06 22:16:53', '2022-12-30 22:17:33', '2022-12-06 22:16:53');
INSERT INTO `phone_promot` VALUES (2, 2, NULL, '2022-12-06 22:16:53', '2022-12-30 22:17:33', '2022-12-06 22:16:53');
INSERT INTO `phone_promot` VALUES (2, 3, NULL, '2022-12-06 22:16:53', '2022-12-30 22:17:33', '2022-12-06 22:16:53');
INSERT INTO `phone_promot` VALUES (3, 4, NULL, '2022-12-06 22:16:53', '2022-12-30 22:17:33', '2022-12-06 22:16:53');
INSERT INTO `phone_promot` VALUES (4, 4, NULL, '2022-12-06 22:16:53', '2022-12-30 22:17:33', '2022-12-06 22:16:53');

-- ----------------------------
-- Table structure for phone_review
-- ----------------------------
DROP TABLE IF EXISTS `phone_review`;
CREATE TABLE `phone_review`  (
  `commentId` int NOT NULL,
  `replyId` int NOT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`commentId`, `replyId`) USING BTREE,
  INDEX `replyId`(`replyId`) USING BTREE,
  CONSTRAINT `phone_review_ibfk_1` FOREIGN KEY (`commentId`) REFERENCES `reviews` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `phone_review_ibfk_2` FOREIGN KEY (`replyId`) REFERENCES `reviews` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of phone_review
-- ----------------------------
INSERT INTO `phone_review` VALUES (10, 22, '2023-01-10 02:45:48', '2023-01-10 02:45:48');
INSERT INTO `phone_review` VALUES (10, 23, '2023-01-10 02:47:16', '2023-01-10 02:47:16');
INSERT INTO `phone_review` VALUES (10, 24, '2023-01-10 02:48:50', '2023-01-10 02:48:50');
INSERT INTO `phone_review` VALUES (10, 25, '2023-01-10 02:50:24', '2023-01-10 02:50:24');
INSERT INTO `phone_review` VALUES (11, 4, NULL, NULL);
INSERT INTO `phone_review` VALUES (12, 5, NULL, NULL);

-- ----------------------------
-- Table structure for phone_spec
-- ----------------------------
DROP TABLE IF EXISTS `phone_spec`;
CREATE TABLE `phone_spec`  (
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `phoneId` int NOT NULL,
  `specId` int NOT NULL,
  PRIMARY KEY (`phoneId`, `specId`) USING BTREE,
  INDEX `specId`(`specId`) USING BTREE,
  CONSTRAINT `phone_spec_ibfk_1` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phone_spec_ibfk_2` FOREIGN KEY (`specId`) REFERENCES `specs` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of phone_spec
-- ----------------------------
INSERT INTO `phone_spec` VALUES ('dá', NULL, NULL, 2, 1);
INSERT INTO `phone_spec` VALUES ('ừagsh', NULL, NULL, 2, 2);
INSERT INTO `phone_spec` VALUES ('13tw4rgh', NULL, NULL, 2, 3);
INSERT INTO `phone_spec` VALUES ('Màn hình lớn 6,5', NULL, '2023-01-09 21:11:56', 2, 4);

-- ----------------------------
-- Table structure for phones
-- ----------------------------
DROP TABLE IF EXISTS `phones`;
CREATE TABLE `phones`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `typeId` int NULL DEFAULT NULL,
  `price` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `total` int NULL DEFAULT NULL,
  `thumbnail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `brandId` int NULL DEFAULT NULL,
  `modelId` int NULL DEFAULT NULL,
  `saleId` int NULL DEFAULT NULL,
  `created_by` int NULL DEFAULT NULL,
  `capId` int NULL DEFAULT NULL,
  `updated_by` int NULL DEFAULT NULL,
  `deleted_at` timestamp(0) NULL DEFAULT NULL,
  `deleted_by` int NULL DEFAULT NULL,
  `phone_stateId` int NULL DEFAULT NULL,
  `isNew` bit(1) NULL DEFAULT NULL,
  `isDelete` bit(1) NULL DEFAULT NULL,
  `restored_by` int NULL DEFAULT NULL,
  `restored_at` timestamp(0) NULL DEFAULT NULL,
  `enable` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `thumbnail`(`thumbnail`) USING BTREE,
  INDEX `idtype`(`typeId`) USING BTREE,
  INDEX `id`(`id`) USING BTREE,
  INDEX `brandId`(`brandId`) USING BTREE,
  INDEX `modelId`(`modelId`) USING BTREE,
  INDEX `saleId`(`saleId`) USING BTREE,
  INDEX `createby`(`created_by`) USING BTREE,
  INDEX `capId`(`capId`) USING BTREE,
  INDEX `updated_by`(`updated_by`) USING BTREE,
  INDEX `deleted_by`(`deleted_by`) USING BTREE,
  INDEX `phone_stateId`(`phone_stateId`) USING BTREE,
  CONSTRAINT `phones_ibfk_10` FOREIGN KEY (`brandId`) REFERENCES `brands` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_12` FOREIGN KEY (`saleId`) REFERENCES `sales` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_13` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_14` FOREIGN KEY (`capId`) REFERENCES `caps` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_15` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_16` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_18` FOREIGN KEY (`modelId`) REFERENCES `models` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_19` FOREIGN KEY (`phone_stateId`) REFERENCES `states` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `phones_ibfk_6` FOREIGN KEY (`typeId`) REFERENCES `types` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 103 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of phones
-- ----------------------------
INSERT INTO `phones` VALUES (1, '123hkalsd', NULL, '1998', 'dien thoai', NULL, '2023-02-11 15:18:44', 2, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', 'dien thoai', 2, 3, 1, 1, 2, 2, NULL, 1, 7, b'0', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (2, 'dien thoai 12112121212', NULL, '2000', '12321dsa', NULL, '2023-02-11 15:18:44', 23, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', 'dssgvfdgxdfhgggggggggggggggggg', 1, 3, 2, 2, 1, 2, '2023-02-11 19:11:33', 2, 7, b'0', b'1', NULL, '2023-02-11 17:31:12', NULL);
INSERT INTO `phones` VALUES (3, 'dien thoai 2dien thoai 2dien thoai 2dien thoai 2dien thoai 2dien thoai 2dien thoai 2dien thoai 2', NULL, '111', NULL, NULL, '2023-02-11 15:18:44', 1, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 3, 3, 3, 1, 2, '2022-12-09 22:29:14', 3, 7, b'0', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (4, 'dien thoai 5', NULL, '111', NULL, NULL, '2023-02-11 15:18:44', 1, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 3, 2, 2, 3, 2, NULL, 2, 7, b'1', b'0', 2, '2023-02-11 18:03:55', NULL);
INSERT INTO `phones` VALUES (6, 'dien thoai 5', NULL, '111', NULL, NULL, '2023-02-11 15:18:44', 1, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 4, 3, 1, 2, 2, NULL, 1, 7, b'1', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (7, 'dien thoai 1', NULL, '123', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 4, 1, 2, 1, 2, NULL, 2, 7, b'1', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (8, 'dien thoai 1', NULL, '3', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 4, 2, 1, 2, 2, NULL, 1, 7, b'0', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (9, 'dien thoai 1', NULL, '2', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 4, 3, 3, 1, 2, NULL, 3, 7, b'0', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (11, 'dien thoai 1', NULL, '2000', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, NULL, 1, 2, 2, 2, NULL, 2, 7, b'1', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (12, 'dien thoai 1', NULL, '2', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 3, 1, 1, 1, 2, NULL, 1, 7, b'1', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (13, 'dien thoai 1', NULL, '4', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 3, 2, 2, 2, 2, NULL, 2, 7, b'1', b'0', 2, '2023-02-11 18:14:39', NULL);
INSERT INTO `phones` VALUES (14, 'dt', NULL, '6', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 2, 3, 2, 3, 1, 2, NULL, 3, 7, b'0', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (15, 'dt123', NULL, '435', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 3, NULL, 3, 3, 2, 2, NULL, 3, 7, b'1', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (16, 'dt123', NULL, '2000', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 4, 3, NULL, 2, 1, 2, NULL, 2, 7, b'0', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (17, 'dt123', NULL, '7654', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 5, NULL, NULL, 1, 2, 2, NULL, 1, 7, b'1', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (18, 'dt123', NULL, '234365', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 6, 3, NULL, 2, 1, 2, NULL, 2, 7, b'0', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (19, 'dt123', NULL, '564', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 7, 4, NULL, 3, 2, 2, NULL, 3, 7, b'1', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (22, 'dnaksld', NULL, '2345', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 8, 4, NULL, 2, 1, 2, NULL, 2, 7, b'0', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (25, NULL, NULL, '13242', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 2, 1, 2, 2, NULL, 1, 7, b'1', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (26, NULL, NULL, '342', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 2, 2, 1, 2, NULL, 2, 7, b'0', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (27, NULL, NULL, '765', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 3, 3, 2, 2, NULL, 3, 7, b'0', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (28, NULL, NULL, '2314', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 3, 1, 1, 2, NULL, 1, 7, b'1', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (29, NULL, NULL, '2000', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 1, 2, 2, 2, NULL, 2, 7, b'1', b'1', NULL, NULL, NULL);
INSERT INTO `phones` VALUES (30, NULL, NULL, '2000', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 1, 1, 1, 2, NULL, 1, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (31, NULL, NULL, '111', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 3, 2, 1, 2, NULL, 2, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (32, NULL, NULL, '111', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 2, 3, 2, 2, NULL, 3, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (33, NULL, NULL, '111', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 1, 2, 1, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (34, NULL, NULL, '123', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 3, 1, 1, 2, NULL, 1, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (35, NULL, NULL, '3', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 2, 2, 2, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (36, NULL, NULL, '2', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 1, 3, 1, 2, NULL, 3, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (37, NULL, NULL, '2000', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 1, 1, 3, 2, 2, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (38, NULL, NULL, '2', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, 2, NULL, 2, 1, 1, 2, NULL, 1, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (39, 'kkk', NULL, '4', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 2, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (40, 'iphone 15', NULL, '6', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 1, 1, 2, NULL, 1, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (41, 'kkk1', NULL, '435', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 3, 1, 2, NULL, 3, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (42, 'kkk12', NULL, '2000', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (43, 'kkk123', NULL, '7654', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 1, 2, 2, NULL, 1, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (44, 'iphone 16', NULL, '234365', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (45, 'kkkk', NULL, '564', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 3, 2, 2, NULL, 3, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (46, 'kkkk', NULL, '2345', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 3, 1, 2, NULL, 3, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (47, 'iphone 19', NULL, '13242', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 2, 2, NULL, 2, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (48, 'iphone 19', NULL, '342', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 1, 1, 2, NULL, 1, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (49, 'iphone 20', NULL, '765', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 2, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (50, 'iphone 20', NULL, '2314', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 3, 1, 2, NULL, 3, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (51, 'iphone 25', NULL, '2000', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 2, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (52, 'iphone 28', NULL, '2000', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 1, 1, 2, NULL, 1, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (53, 'iphone 29', NULL, '111', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 2, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (54, 'kkkk', NULL, '111', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 3, 1, 2, NULL, 3, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (55, 'kkkk', NULL, '111', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 1, 2, 2, NULL, 1, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (56, 'kkkk121', NULL, '123', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (57, 'iphone 30', NULL, '3', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 1, 2, 2, NULL, 1, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (58, 'iphone 30', NULL, '2', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 1, 1, 2, NULL, 1, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (59, 'kkkk121', NULL, '2000', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (60, 'kkkk121', NULL, '2', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 3, 2, 2, NULL, 3, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (61, 'kkkk121', NULL, '4', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (62, 'iphone 31', NULL, '6', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 1, 2, 2, NULL, 1, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (63, 'iphone 33', NULL, '435', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (64, 'iphone 33', NULL, '2000', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 1, 2, 2, NULL, 1, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (65, 'iphone 35', NULL, '7654', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 3, 1, 2, NULL, 3, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (66, 'iphone 36', NULL, '234365', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 2, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (67, 'iphone 37', NULL, '564', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 1, 1, 2, NULL, 1, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (68, 'iphone 38', NULL, '2345', NULL, NULL, '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 2, 2, NULL, 2, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (70, 'kkkk121', NULL, '13242', NULL, '2022-12-09 19:03:48', '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 3, 1, 2, NULL, 3, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (71, 'kkkk121', NULL, '342', NULL, '2022-12-09 19:06:11', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 3, 2, 2, NULL, 3, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (72, 'kkkk121', NULL, '765', NULL, '2022-12-09 19:07:31', '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (73, 'kkkk121', NULL, '2314', NULL, '2022-12-09 19:08:03', '2023-02-11 15:18:44', NULL, 'https://cdn.tgdd.vn/Products/Images/42/210652/iphone-11-pro-512gb-white-600x600.jpg', NULL, NULL, NULL, NULL, 1, 2, 2, NULL, 1, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (74, 'kkkk121', NULL, '2000', NULL, '2022-12-09 19:09:46', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (75, 'kkkk121', NULL, '2000', NULL, '2022-12-09 19:10:22', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 3, 2, 2, NULL, 3, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (76, 'kkkk121', NULL, '111', NULL, '2022-12-09 19:11:38', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (77, 'kkkk121', NULL, '111', NULL, '2022-12-09 19:12:29', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 1, 2, 2, NULL, 1, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (78, 'be em thui', NULL, '111', NULL, '2022-12-09 19:54:37', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (79, 'be em thui2', NULL, '123', NULL, '2022-12-09 20:00:43', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 3, 1, 2, NULL, 3, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (80, 'be em thui22', NULL, '3', NULL, '2022-12-09 20:01:09', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 1, 2, 2, NULL, 1, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (81, 'kkk123123', NULL, '2', NULL, '2022-12-09 20:03:17', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (82, 'be em thui22', NULL, '2000', NULL, '2022-12-09 20:04:04', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 2, NULL, 1, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (83, 'be em thui22', NULL, '2', NULL, '2022-12-09 20:44:24', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (84, 'be em thui22', NULL, '4', NULL, '2022-12-09 20:46:17', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, 1, 1, 1, 2, NULL, 1, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (85, 'be em thui22', NULL, '6', NULL, '2022-12-09 20:48:16', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, 1, 2, 2, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (86, 'be em thui22', NULL, '435', NULL, '2022-12-09 21:47:35', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, 1, 3, 1, 2, NULL, 3, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (87, 'be em thui232', NULL, '2000', NULL, '2022-12-09 21:49:07', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, 1, 2, 2, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (88, 'be em thui232', NULL, '7654', NULL, '2022-12-09 21:51:14', '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, 1, 1, 2, 2, NULL, 1, 7, b'0', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (90, NULL, NULL, '234365', NULL, NULL, '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 2, 1, 2, NULL, 2, 7, b'1', NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (91, NULL, NULL, '564', NULL, NULL, '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 2, NULL, 1, 7, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (92, NULL, NULL, '2345', NULL, NULL, '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 3, 2, 2, NULL, 3, 7, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (93, NULL, NULL, '13242', NULL, NULL, '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 2, NULL, 2, 7, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (94, NULL, NULL, '342', NULL, NULL, '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 2, NULL, 1, 7, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (95, NULL, NULL, '765', NULL, NULL, '2023-02-11 15:18:44', NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 2, NULL, 2, 7, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (97, 'dien thoai 1', 2, '12345', 'dien thoai 3 nay dep lam', '2023-01-08 14:55:43', '2023-02-11 15:18:44', 23, NULL, '11111111111111111111111111111111111111111111111111111', 3, NULL, NULL, 2, 2, 2, NULL, NULL, 7, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (98, 'sandkvjas', NULL, '123', '123', '2023-01-08 15:05:04', '2023-02-11 15:18:44', 123, 'C:\\fakepath\\WIN_20230107_16_17_42_Pro.jpg', '123', NULL, NULL, NULL, 2, 1, 2, NULL, NULL, 7, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (99, 'tran huu naskld dmjikasb dasm;lda 123 213', 1, '321312', '13', '2023-01-11 14:52:59', '2023-02-11 15:18:44', 12, NULL, '123456y', 1, 1, 1, 2, 1, 2, NULL, NULL, 7, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `phones` VALUES (100, '7', 2, '12', '', '2023-01-11 14:55:42', '2023-02-11 15:18:44', 12, '/assets/images/phone/Screenshot (460).png', '12', 1, 1, 3, 2, 1, 2, NULL, NULL, 7, b'0', NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for promots
-- ----------------------------
DROP TABLE IF EXISTS `promots`;
CREATE TABLE `promots`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of promots
-- ----------------------------
INSERT INTO `promots` VALUES (1, 'tra gop 0%', NULL, NULL, 'TG0');
INSERT INTO `promots` VALUES (2, 'tra gop 100%', NULL, NULL, 'TG100');
INSERT INTO `promots` VALUES (3, 'tra gop 50%', NULL, NULL, NULL);
INSERT INTO `promots` VALUES (4, 'tra gop 25%', NULL, NULL, NULL);
INSERT INTO `promots` VALUES (5, 'tra gop 75%', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for question_types
-- ----------------------------
DROP TABLE IF EXISTS `question_types`;
CREATE TABLE `question_types`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of question_types
-- ----------------------------
INSERT INTO `question_types` VALUES (1, 'hoi ve thong so', NULL, NULL, NULL);
INSERT INTO `question_types` VALUES (2, 'hoi ve bao hanh', NULL, NULL, NULL);
INSERT INTO `question_types` VALUES (3, 'hoi ve mua ban', NULL, NULL, NULL);
INSERT INTO `question_types` VALUES (4, 'hoi ve dich vu', NULL, NULL, NULL);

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
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `customerId` int NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `isQuestion` bit(1) NULL DEFAULT NULL,
  `isReply` bit(1) NULL DEFAULT NULL,
  `typeId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `iduser`(`userId`) USING BTREE,
  INDEX `idphone`(`phoneId`) USING BTREE,
  INDEX `id`(`id`) USING BTREE,
  INDEX `customerId`(`customerId`) USING BTREE,
  INDEX `typeId`(`typeId`) USING BTREE,
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`phoneId`) REFERENCES `phones` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`customerId`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `reviews_ibfk_4` FOREIGN KEY (`typeId`) REFERENCES `question_types` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of reviews
-- ----------------------------
INSERT INTO `reviews` VALUES (1, 2, 2, 'ạkldhaskjd', NULL, NULL, NULL, NULL, NULL, b'0', b'1', NULL);
INSERT INTO `reviews` VALUES (2, 1, 2, 'dssssss', NULL, NULL, NULL, NULL, NULL, b'0', b'1', NULL);
INSERT INTO `reviews` VALUES (3, 3, 2, 'dsadas', NULL, NULL, NULL, NULL, NULL, b'0', b'1', NULL);
INSERT INTO `reviews` VALUES (4, 3, 2, 'dqdasdasd', NULL, NULL, NULL, NULL, NULL, b'0', b'1', NULL);
INSERT INTO `reviews` VALUES (5, 2, 2, 'adawdawdsad', NULL, NULL, NULL, NULL, NULL, b'0', b'1', NULL);
INSERT INTO `reviews` VALUES (6, 3, 2, 'em be bu', NULL, NULL, NULL, NULL, NULL, b'0', b'1', NULL);
INSERT INTO `reviews` VALUES (9, 3, 2, 'cau hoi 1', NULL, NULL, NULL, NULL, NULL, b'1', b'0', 4);
INSERT INTO `reviews` VALUES (10, 3, 2, 'cau hoi 2', NULL, NULL, NULL, NULL, NULL, b'1', b'0', 3);
INSERT INTO `reviews` VALUES (11, 1, 2, 'cau hoi 3', NULL, NULL, NULL, NULL, NULL, b'1', b'0', 2);
INSERT INTO `reviews` VALUES (12, 2, 2, 'cau hoi 4', NULL, NULL, NULL, NULL, NULL, b'1', b'0', 2);
INSERT INTO `reviews` VALUES (14, 1, 2, 'san pham qua te', 2, '2023-01-03 20:30:10', '2023-01-03 20:30:10', NULL, NULL, b'0', b'0', NULL);
INSERT INTO `reviews` VALUES (15, NULL, 2, 'minh la khach hang moi', 2, '2023-01-03 20:31:42', '2023-01-03 20:31:42', 2, NULL, b'0', b'0', NULL);
INSERT INTO `reviews` VALUES (16, 1, 2, 'thong so nay choi game dc ko', NULL, '2023-01-03 21:35:02', '2023-01-03 21:35:02', NULL, NULL, b'1', b'0', NULL);
INSERT INTO `reviews` VALUES (17, NULL, 2, 'abc la gi', NULL, '2023-01-03 22:08:07', '2023-01-03 22:08:07', 3, NULL, b'1', b'0', NULL);
INSERT INTO `reviews` VALUES (19, 22, 2, 'hlbdwvk\r\n', 5, '2023-01-06 21:49:28', '2023-01-06 21:49:28', NULL, NULL, b'0', b'0', NULL);
INSERT INTO `reviews` VALUES (20, 22, 2, 'jlihk\r\n', 1, '2023-01-06 21:49:37', '2023-01-06 21:49:37', NULL, NULL, b'0', b'0', NULL);
INSERT INTO `reviews` VALUES (21, 2, 2, NULL, NULL, '2023-01-10 02:44:30', '2023-01-10 02:44:30', NULL, NULL, b'0', b'1', NULL);
INSERT INTO `reviews` VALUES (22, 2, 2, NULL, NULL, '2023-01-10 02:45:47', '2023-01-10 02:45:47', NULL, NULL, b'0', b'1', NULL);
INSERT INTO `reviews` VALUES (23, 2, 2, NULL, NULL, '2023-01-10 02:47:16', '2023-01-10 02:47:16', NULL, NULL, b'0', b'1', NULL);
INSERT INTO `reviews` VALUES (24, 2, 2, NULL, NULL, '2023-01-10 02:48:50', '2023-01-10 02:48:50', NULL, NULL, b'0', b'1', NULL);
INSERT INTO `reviews` VALUES (25, 2, 2, NULL, NULL, '2023-01-10 02:50:24', '2023-01-10 02:50:24', NULL, NULL, b'0', b'1', NULL);
INSERT INTO `reviews` VALUES (26, NULL, 1, 'jkl', NULL, '2023-02-10 15:25:05', '2023-02-10 15:25:05', 4, NULL, b'1', b'0', NULL);
INSERT INTO `reviews` VALUES (27, NULL, 1, 'jl', 5, '2023-02-10 15:29:43', '2023-02-10 15:29:43', 5, NULL, b'0', b'0', NULL);
INSERT INTO `reviews` VALUES (28, 2, 1, 'fhj', NULL, '2023-02-11 12:19:13', '2023-02-11 12:19:13', NULL, NULL, b'1', b'0', NULL);
INSERT INTO `reviews` VALUES (29, 48, 1, 'bjkkjj', 3, '2023-02-13 19:27:17', '2023-02-13 19:27:17', NULL, NULL, b'0', b'0', NULL);

-- ----------------------------
-- Table structure for sales
-- ----------------------------
DROP TABLE IF EXISTS `sales`;
CREATE TABLE `sales`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `start_at` timestamp(0) NULL DEFAULT NULL,
  `end_at` timestamp(0) NULL DEFAULT NULL,
  `value` int NULL DEFAULT NULL,
  `unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sales
-- ----------------------------
INSERT INTO `sales` VALUES (1, 'dafdsghfj', NULL, NULL, '2023-01-09 18:17:36', '/assets/images/anh2.png', '2022-09-12 08:36:22', '2025-01-10 08:36:38', 41, '%');
INSERT INTO `sales` VALUES (2, 'wd', NULL, NULL, '2023-01-09 18:22:33', '/assets/images/anh2.png', '2023-12-31 05:17:33', '2023-12-31 05:17:33', 20, '%');
INSERT INTO `sales` VALUES (3, 'Đặt gạch galaxy Note 10|10+', NULL, NULL, NULL, '/assets/images/anh2.png', '2022-12-06 22:16:53', '2023-12-30 22:17:33', 30, '%');
INSERT INTO `sales` VALUES (4, 'Xiaomi bộ đôi độc quyền', NULL, NULL, NULL, '/assets/images/anh3.png\r\n', '2022-12-06 22:16:53', '2023-12-30 22:17:33', 38, '%');
INSERT INTO `sales` VALUES (5, 'ádasdsa', NULL, NULL, NULL, '/assets/images/anh4.jpg', '2022-12-06 22:16:53', '2023-12-30 22:17:33', 39, '%\n');
INSERT INTO `sales` VALUES (6, 'sadsad', NULL, NULL, NULL, '/assets/images/anh5.jpg', '2022-12-06 22:16:53', '2023-12-30 22:17:33', NULL, 'vnd');

-- ----------------------------
-- Table structure for spec_types
-- ----------------------------
DROP TABLE IF EXISTS `spec_types`;
CREATE TABLE `spec_types`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of spec_types
-- ----------------------------
INSERT INTO `spec_types` VALUES (1, 'RAM', NULL, NULL, NULL);
INSERT INTO `spec_types` VALUES (2, 'ROM', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for specs
-- ----------------------------
DROP TABLE IF EXISTS `specs`;
CREATE TABLE `specs`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `spec_typeId` int NULL DEFAULT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE,
  INDEX `spec_typeId`(`spec_typeId`) USING BTREE,
  CONSTRAINT `specs_ibfk_1` FOREIGN KEY (`spec_typeId`) REFERENCES `spec_types` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of specs
-- ----------------------------
INSERT INTO `specs` VALUES (1, 'Loại RAM', NULL, NULL, 1, 'LR');
INSERT INTO `specs` VALUES (2, 'Tốc độ RAM', NULL, NULL, 1, 'TDR');
INSERT INTO `specs` VALUES (3, 'da', NULL, NULL, 1, NULL);
INSERT INTO `specs` VALUES (4, 'sadas', NULL, NULL, 2, NULL);

-- ----------------------------
-- Table structure for states
-- ----------------------------
DROP TABLE IF EXISTS `states`;
CREATE TABLE `states`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`, `name`, `table`) USING BTREE,
  INDEX `id`(`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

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
-- Table structure for types
-- ----------------------------
DROP TABLE IF EXISTS `types`;
CREATE TABLE `types`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of types
-- ----------------------------
INSERT INTO `types` VALUES (1, 'người già', NULL, NULL);
INSERT INTO `types` VALUES (2, 'trend', NULL, NULL);
INSERT INTO `types` VALUES (3, 'rẻ', NULL, NULL);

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
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `active` bit(1) NULL DEFAULT NULL,
  `permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `user_stateId` int NULL DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `isDelete` bit(1) NULL DEFAULT NULL,
  `restored_by` int NULL DEFAULT NULL,
  `restored_at` timestamp(0) NULL DEFAULT NULL,
  `deleted_at` timestamp(0) NULL DEFAULT NULL,
  `deleted_by` int NULL DEFAULT NULL,
  `enable` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `phone`(`phone`) USING BTREE,
  UNIQUE INDEX `email`(`email`) USING BTREE,
  INDEX `id`(`id`) USING BTREE,
  INDEX `permissionId`(`permission`) USING BTREE,
  INDEX `user_stateId`(`user_stateId`) USING BTREE,
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`user_stateId`) REFERENCES `states` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, '0377162712123', '$2a$10$xAjGGQf/23Gx8RcDZaRnEObKnA1/auGfKxQ7pEn3yQyeFVDZVkK4C', 'pham thuy 123', 'gvhbmn', b'1', '123@gmail.com', NULL, '2023-01-11 15:40:35', b'1', 'USER', 1, NULL, '1', b'1', NULL, NULL, NULL, 1, NULL);
INSERT INTO `users` VALUES (2, '127398', '$2a$10$Flc/WHD4wyj6rjUqc3waIOPIUisLNFW9NlQLXGOGQEkwjO2lpBImm', 'tran huu  123 123 123', 'hjkads123', b'1', '1234@gmail.com', NULL, '2023-02-06 02:06:16', b'1', 'ADMIN', NULL, '/assets/images/user/348703576-Screenshot-(431).png', 'PASS', b'1', NULL, NULL, NULL, 2, NULL);
INSERT INTO `users` VALUES (3, '123123', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'tran huu dan', '12312dsad', b'0', '123123dafd', NULL, NULL, b'1', 'USER', NULL, NULL, '1', b'1', NULL, NULL, NULL, 4, NULL);
INSERT INTO `users` VALUES (5, '45', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'tran huu dan', 'Dasd', b'1', NULL, NULL, NULL, b'0', '4', NULL, NULL, '1', b'1', NULL, NULL, NULL, 4, NULL);
INSERT INTO `users` VALUES (6, '0377162712', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'pham thuy tien', 'Dasd', b'1', NULL, NULL, NULL, b'0', '5', NULL, NULL, '1', b'1', NULL, NULL, NULL, 1, NULL);
INSERT INTO `users` VALUES (7, '123', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'tran huu dan', '123', b'0', 'qwe', '2023-01-06 01:09:29', NULL, b'0', 'user', NULL, NULL, '1', b'1', NULL, NULL, NULL, 2, NULL);
INSERT INTO `users` VALUES (9, NULL, '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'pham thuy tien tien tien 123', 'gvhbmn', b'0', '', '2023-01-06 15:45:02', '2023-01-06 15:45:02', b'0', 'USER', NULL, NULL, '1', b'1', NULL, NULL, NULL, 2, NULL);
INSERT INTO `users` VALUES (10, '123123123', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'pham thuy tien tien tien 123', 'gvhbmn', b'0', 'asd', '2023-01-06 15:51:35', '2023-01-06 15:51:35', b'0', 'USER', NULL, NULL, '1', b'1', NULL, NULL, NULL, 3, NULL);
INSERT INTO `users` VALUES (11, 'sad', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'pham thuy tien tien tien 123', 'gvhbmn', b'0', 'dsa', '2023-01-06 15:56:09', '2023-01-06 15:56:09', b'0', 'USER', NULL, NULL, '1', b'1', NULL, NULL, NULL, 3, NULL);
INSERT INTO `users` VALUES (13, 's', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'pham thuy tien tien tien 123', 'gvhbmn', b'0', 'a', '2023-01-06 16:02:16', '2023-01-06 16:02:16', b'0', 'USER', NULL, NULL, '1', b'1', NULL, NULL, NULL, 3, NULL);
INSERT INTO `users` VALUES (15, '123123213421', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'pham thuy tien tien tien 123', 'gvhbmn', b'0', 'sa', '2023-01-06 16:11:12', '2023-01-06 16:11:12', b'1', 'USER', NULL, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (17, '11', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'pham thuy tien tien tien 123', 'gvhbmn', b'0', 's2', '2023-01-06 16:20:56', '2023-01-06 16:20:56', b'0', 'USER', NULL, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (20, '1231235', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'pham thuy tien tien tien 1234', 'gvhbmn', b'1', 'qw', '2023-01-06 16:26:17', '2023-01-06 21:35:55', b'1', 'USER', NULL, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (22, '12341234', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'tran huu thui', '42/4 nguyễn thái học p3 tp.tuy hòa tỉnh phú yên', b'0', 'as', '2023-01-06 21:42:16', '2023-01-06 21:42:16', b'1', 'USER', NULL, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (23, '123123321', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'tran huu thui', '42/4 nguyễn thái học p3 tp.tuy hòa tỉnh phú yên', b'0', 'dsad', '2023-01-07 02:19:50', '2023-01-07 02:19:50', b'1', 'USER', NULL, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (24, '123123511', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'tran huu thui223rtgeherwessadfvfb', 'gvhbmndna', b'1', 'sad', '2023-01-07 02:56:54', '2023-01-10 00:55:38', b'1', 'USER', NULL, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (25, '09986', '$2a$10$SeG7OGzO2d7HPrTFyELS3OpprmSz5HSvzTRMyQ9onYrhLLx63Kapq', 'tran huu thui2', 'gvhbmn', b'0', 'danlatha32ngcho@gmail.com', '2023-01-08 14:22:08', '2023-01-08 14:22:08', b'0', 'USER', 3, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (26, '123123213422131', '$2a$10$K4uwqE4JWVJ6s3k3wkPmF.UutvYLxBLlBkBHn5abzfcBYEqMTcNn2', 'tran huu naskld dmjikasb dasm;lda 123 213', 'gvhbmn', b'0', '20130218@st.hcmuaf.edu.vn', '2023-01-10 06:42:18', '2023-01-10 06:42:18', b'1', 'USER', 1, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (27, '123211145', '$2a$10$0F6gtmVH834NExRuRAFFo.BAezMwARKy/1lNWeLNmW5hPGnlDKIl6', 'tran huu naskld dmjikasb dasm;lda 123 213', 'gvhbmn', b'0', 'danlathangcho@gmail.com', '2023-01-11 14:44:26', '2023-01-11 14:44:26', b'1', 'USER', 1, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (28, '21', '$2a$10$xAjGGQf/23Gx8RcDZaRnEObKnA1/auGfKxQ7pEn3yQyeFVDZVkK4C', 'tran huu thui2', 'gvhbmn', b'0', 'danlathangcho@gmail.co', '2023-02-04 15:35:44', '2023-02-04 15:35:44', b'1', 'ADMIN', 1, NULL, '1', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (44, '0987', '$2a$10$YmjXmr8GYajWYsbzL1DaiOadMwrkFKHsdBAPlO0bb/VpTTFPhQ1hO', 'Dân Trần', 'nlkjb', b'0', 'huudantran123@gmail.com', '2023-02-10 11:57:54', '2023-02-10 11:57:59', b'0', 'USER', 1, NULL, 'GOOGLE', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (45, '789132', '$2a$10$Flc/WHD4wyj6rjUqc3waIOPIUisLNFW9NlQLXGOGQEkwjO2lpBImm', 'jkl', 'dmas,', b'0', 'danlathang123cho@gmail.com', '2023-02-10 22:07:17', '2023-02-10 22:07:17', b'0', 'USER', 1, NULL, 'PASS', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (46, '5876', '$2a$10$40Z0dsrbpXyR/nAol6Cw5e1vfSYl/c7ypfhgGXL266friOy4x76gO', 'Dân Trần', 'fhjf', b'0', 'huudantran7@gmail.com', '2023-02-11 12:17:05', '2023-02-11 12:17:29', b'0', 'USER', 8, NULL, 'GOOGLE', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (48, '789', '$2a$10$92EGrwv88/gNqk2W9EPYzekSYVPlyXPH9gGA/aUjFO1gend0LCxfG', 'Phạm Thùy Tiên', 'f', b'0', '20130432@st.hcmuaf.edu.vn', '2023-02-12 02:38:11', '2023-02-12 02:38:16', b'1', 'USER', 8, NULL, 'GOOGLE', NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for votes
-- ----------------------------
DROP TABLE IF EXISTS `votes`;
CREATE TABLE `votes`  (
  `userId` int NOT NULL,
  `commentId` int NOT NULL,
  `like` int NOT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`userId`, `commentId`, `like`) USING BTREE,
  INDEX `commentId`(`commentId`) USING BTREE,
  CONSTRAINT `votes_ibfk_1` FOREIGN KEY (`commentId`) REFERENCES `reviews` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `votes_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of votes
-- ----------------------------
INSERT INTO `votes` VALUES (1, 2, -1, NULL, NULL);
INSERT INTO `votes` VALUES (1, 2, 0, NULL, NULL);
INSERT INTO `votes` VALUES (1, 6, 1, NULL, NULL);
INSERT INTO `votes` VALUES (1, 9, 1, '2023-01-04 16:53:49', '2023-01-04 16:53:49');
INSERT INTO `votes` VALUES (1, 14, 0, '2023-01-04 16:46:41', '2023-01-04 16:46:41');
INSERT INTO `votes` VALUES (1, 15, 0, '2023-01-04 16:40:24', '2023-01-04 16:40:24');
INSERT INTO `votes` VALUES (1, 15, 1, '2023-01-04 16:40:18', '2023-01-04 16:40:18');
INSERT INTO `votes` VALUES (1, 29, -1, '2023-02-13 19:41:26', '2023-02-13 19:41:26');
INSERT INTO `votes` VALUES (2, 2, 1, NULL, NULL);
INSERT INTO `votes` VALUES (3, 2, 1, NULL, NULL);
INSERT INTO `votes` VALUES (22, 4, 0, '2023-01-06 21:51:37', '2023-01-06 21:51:37');
INSERT INTO `votes` VALUES (22, 15, 1, '2023-01-06 21:47:52', '2023-01-06 21:47:52');
INSERT INTO `votes` VALUES (48, 27, -1, '2023-02-14 00:39:55', '2023-02-14 00:39:55');
INSERT INTO `votes` VALUES (48, 28, -1, '2023-02-14 00:40:10', '2023-02-14 00:40:10');
INSERT INTO `votes` VALUES (48, 29, 1, '2023-02-14 00:39:49', '2023-02-14 00:39:49');

-- ----------------------------
-- Table structure for warranty
-- ----------------------------
DROP TABLE IF EXISTS `warranty`;
CREATE TABLE `warranty`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of warranty
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
