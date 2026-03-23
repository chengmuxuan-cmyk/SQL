/*
 Navicat Premium Dump SQL

 Source Server         : mysql_docker
 Source Server Type    : MySQL
 Source Server Version : 80030 (8.0.30)
 Source Host           : 192.168.120.67:13306
 Source Schema         : emqx_mqtt

 Target Server Type    : MySQL
 Target Server Version : 80030 (8.0.30)
 File Encoding         : 65001

 Date: 23/03/2026 09:58:53
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for mqtt_acl
-- ----------------------------
DROP TABLE IF EXISTS `mqtt_acl`;
CREATE TABLE `mqtt_acl`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '关联用户名',
  `topic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '支持+/#通配符',
  `action` enum('publish','subscribe','all') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '1=订阅 2=发布 3=订阅+发布',
  `permission` enum('allow','deny') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'allow' COMMENT '默认设备权限',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_user_topic`(`username` ASC, `topic` ASC) USING BTREE,
  INDEX `idx_topic`(`topic`(32) ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1962443895382564867 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'MQTT权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of mqtt_acl
-- ----------------------------
INSERT INTO `mqtt_acl` VALUES (1955472735356923905, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/#', 'subscribe', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735356923906, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/order/server', 'subscribe', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735356923907, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/event/server', 'subscribe', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735356923908, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/state/server', 'subscribe', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735356923909, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/config/server', 'subscribe', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735356923910, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/ota/server', 'subscribe', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735356923911, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/ntp/server', 'subscribe', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735356923912, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/order/client', 'publish', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735356923913, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/event/client', 'publish', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735356923914, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/state/client', 'publish', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735419838466, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/config/client', 'publish', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735419838467, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/ota/client', 'publish', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1955472735419838468, '61ufY9S9WV1', 'thing/1955457180524687362/61ufY9S9WV1/ntp/client', 'publish', 'allow', '2025-08-13 11:33:25');
INSERT INTO `mqtt_acl` VALUES (1957990765114789889, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/#', 'subscribe', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789890, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/order/server', 'subscribe', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789891, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/event/server', 'subscribe', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789892, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/state/server', 'subscribe', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789893, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/config/server', 'subscribe', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789894, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/ota/server', 'subscribe', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789895, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/ntp/server', 'subscribe', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789896, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/order/client', 'publish', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789897, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/event/client', 'publish', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789898, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/state/client', 'publish', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789899, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/config/client', 'publish', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789900, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/ota/client', 'publish', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1957990765114789901, '1ufY9Sa5y1', 'thing/kthkoqaE3k/1ufY9Sa5y1/ntp/client', 'publish', 'allow', '2025-08-20 10:19:10');
INSERT INTO `mqtt_acl` VALUES (1958031554792480769, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/#', 'subscribe', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480770, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/order/server', 'subscribe', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480771, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/event/server', 'subscribe', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480772, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/state/server', 'subscribe', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480773, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/config/server', 'subscribe', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480774, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/ota/server', 'subscribe', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480775, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/ntp/server', 'subscribe', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480776, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/order/client', 'publish', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480777, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/event/client', 'publish', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480778, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/state/client', 'publish', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480779, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/config/client', 'publish', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480780, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/ota/client', 'publish', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958031554792480781, '7ufY9S9Uk1', 'thing/Ntfn6TgUD1/7ufY9S9Uk1/ntp/client', 'publish', 'allow', '2025-08-20 13:01:15');
INSERT INTO `mqtt_acl` VALUES (1958073815127384066, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/#', 'subscribe', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815127384067, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/order/server', 'subscribe', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815127384068, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/event/server', 'subscribe', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815127384069, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/state/server', 'subscribe', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815127384070, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/config/server', 'subscribe', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815127384071, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/ota/server', 'subscribe', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815127384072, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/ntp/server', 'subscribe', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815127384073, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/order/client', 'publish', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815194492930, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/event/client', 'publish', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815194492931, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/state/client', 'publish', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815194492932, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/config/client', 'publish', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815194492933, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/ota/client', 'publish', 'allow', '2025-08-20 15:49:11');
INSERT INTO `mqtt_acl` VALUES (1958073815194492934, '6ufY9S9WV1', 'thing/pt1G8aYNep/6ufY9S9WV1/ntp/client', 'publish', 'allow', '2025-08-20 15:49:11');

-- ----------------------------
-- Table structure for mqtt_user
-- ----------------------------
DROP TABLE IF EXISTS `mqtt_user`;
CREATE TABLE `mqtt_user`  (
  `id` bigint NOT NULL,
  `username` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名格式: 产品Key_设备名 或 云账号',
  `password` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'SHA256加密密码',
  `salt` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '密码盐值',
  `is_superuser` tinyint(1) NULL DEFAULT 0 COMMENT '1=云端超级用户',
  `product_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '设备所属产品Key',
  `device_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '设备名称',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` int NOT NULL DEFAULT 1 COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_product`(`username` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'MQTT用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mqtt_user
-- ----------------------------
INSERT INTO `mqtt_user` VALUES (1, 'bocoo', 'a79fe3dcfc93d22b05eaafb0595163bcb1a6453d2906c7e565194859fefeefe8', NULL, 1, NULL, NULL, '2025-08-06 09:43:23', 1);
INSERT INTO `mqtt_user` VALUES (2, 'X001wsd', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', NULL, 0, 'X001', 'wsd', '2025-08-06 10:25:55', 0);
INSERT INTO `mqtt_user` VALUES (3, 'bocoo1', 'a79fe3dcfc93d22b05eaafb0595163bcb1a6453d2906c7e565194859fefeefe8', NULL, 1, NULL, NULL, '2025-08-06 09:43:23', 1);
INSERT INTO `mqtt_user` VALUES (4, '6ufY9S9WV1', 'aa35b5e2c06bca84ab05a850913be63b54e3ce8cd0ac96edf502402d242b49d1', NULL, 0, 'pt1G8aYNep', '温湿度', '2025-09-08 14:28:36', 1);
INSERT INTO `mqtt_user` VALUES (1955460147072020481, '61ufY9S22229WV1', 'aa35b5e2c06bca84ab05a850913be63b54e3ce8cd0ac96edf502402d242b49d1', NULL, 0, 'pt1G8aYNep', '温湿度', '2025-08-13 10:43:24', 1);
INSERT INTO `mqtt_user` VALUES (1957986375825993729, '1ufY9Sa5y1', '8584715b400dd5ac81ae1176cdb362c409e74beb195ed6634a8e96884f8f4e4a', NULL, 0, 'kthkoqaE3k', '智能空调遥控器', '2025-09-05 13:12:15', 0);
INSERT INTO `mqtt_user` VALUES (1959859286841069570, '7ufY9S9Uk1', '06de9b693424c8c27402bc9bc9cd6689e44d83f891f8770f2808266f0d54a528', NULL, 0, 'Ntfn6TgUD1', '智能语音壁挂音箱', '2025-08-25 14:04:03', 0);

SET FOREIGN_KEY_CHECKS = 1;
