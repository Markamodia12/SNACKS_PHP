SET NAMES utf8mb4;
SET time_zone = '+00:00';
DROP VIEW IF EXISTS `v_orders_detailed`;
DROP TABLE IF EXISTS `orders`;
DROP TABLE IF EXISTS `items`;
CREATE TABLE `items` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `slug` VARCHAR(64) NOT NULL,
  `name` VARCHAR(128) NOT NULL,
  `price` DECIMAL(10,2) NOT NULL,
  `image_url` VARCHAR(512) DEFAULT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_items_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
INSERT INTO `items` (`slug`, `name`, `price`, `image_url`) VALUES
('ri_chee', 'Ri-Chee', 10.00, 'https://akabanebussan.com/wp-content/uploads/2018/09/72315-01-202105.jpg'),
('nooda_crunch', 'Nooda Crunch', 3.00, 'https://ph.all.biz/img/ph/catalog/10588.jpeg'),
('nissin_choco_wafer', 'Nissin Choco Wafer', 5.00, 'https://images.deliveryhero.io/image/darsktores-ph/food/4807770120213.png?height=480');
CREATE TABLE `orders` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `item_id` INT UNSIGNED NOT NULL,
  `quantity` INT UNSIGNED NOT NULL,
  `unit_price` DECIMAL(10,2) NOT NULL,
  `total` DECIMAL(10,2) NOT NULL,
  `cash` DECIMAL(10,2) NOT NULL,
  `change_amount` DECIMAL(10,2) NOT NULL,
  `status` ENUM('success','error') NOT NULL,
  `error_message` VARCHAR(255) DEFAULT NULL,
  `client_ip` VARCHAR(45) DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_orders_item_id` (`item_id`),
  CONSTRAINT `fk_orders_item` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE VIEW `v_orders_detailed` AS
SELECT o.id,
       o.created_at,
       i.slug,
       i.name,
       o.quantity,
       o.unit_price,
       o.total,
       o.cash,
       o.change_amount,
       o.status,
       o.error_message,
       o.client_ip
FROM orders o
JOIN items i ON i.id = o.item_id;


