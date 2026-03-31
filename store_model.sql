-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema sql_store
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema sql_store
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `sql_store` DEFAULT CHARACTER SET utf8mb4 ;
USE `sql_store` ;

-- -----------------------------------------------------
-- Table `sql_store`.`customers`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sql_store`.`customers` (
  `customer_id` INT(11) NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(50) NOT NULL,
  `last_name` VARCHAR(50) NOT NULL,
  `birth_date` DATE NULL DEFAULT NULL,
  `phone` VARCHAR(50) NULL DEFAULT NULL,
  `address` VARCHAR(50) NOT NULL,
  `city` VARCHAR(50) NOT NULL,
  `state` CHAR(2) NOT NULL,
  `points` INT(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`customer_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 12
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sql_store`.`order_item_notes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sql_store`.`order_item_notes` (
  `note_id` INT(11) NOT NULL,
  `order_Id` INT(11) NOT NULL,
  `product_id` INT(11) NOT NULL,
  `note` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`note_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sql_store`.`order_statuses`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sql_store`.`order_statuses` (
  `order_status_id` TINYINT(4) NOT NULL,
  `name` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`order_status_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sql_store`.`shippers`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sql_store`.`shippers` (
  `shipper_id` SMALLINT(6) NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`shipper_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 6
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sql_store`.`orders`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sql_store`.`orders` (
  `order_id` INT(11) NOT NULL AUTO_INCREMENT,
  `customer_id` INT(11) NOT NULL,
  `order_date` DATE NOT NULL,
  `status` TINYINT(4) NOT NULL DEFAULT 1,
  `comments` VARCHAR(2000) NULL DEFAULT NULL,
  `shipped_date` DATE NULL DEFAULT NULL,
  `shipper_id` SMALLINT(6) NULL DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  INDEX `fk_orders_customers_idx` (`customer_id` ASC) VISIBLE,
  INDEX `fk_orders_shippers_idx` (`shipper_id` ASC) VISIBLE,
  INDEX `fk_orders_order_statuses_idx` (`status` ASC) VISIBLE,
  CONSTRAINT `fk_orders_customers`
    FOREIGN KEY (`customer_id`)
    REFERENCES `sql_store`.`customers` (`customer_id`)
    ON UPDATE CASCADE,
  CONSTRAINT `fk_orders_order_statuses`
    FOREIGN KEY (`status`)
    REFERENCES `sql_store`.`order_statuses` (`order_status_id`)
    ON UPDATE CASCADE,
  CONSTRAINT `fk_orders_shippers`
    FOREIGN KEY (`shipper_id`)
    REFERENCES `sql_store`.`shippers` (`shipper_id`)
    ON UPDATE CASCADE)
ENGINE = InnoDB
AUTO_INCREMENT = 11
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sql_store`.`products`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sql_store`.`products` (
  `product_id` INT(11) NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `quantity_in_stock` INT(11) NOT NULL,
  `unit_price` DECIMAL(4,2) NOT NULL,
  PRIMARY KEY (`product_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 11
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sql_store`.`order_items`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sql_store`.`order_items` (
  `order_id` INT(11) NOT NULL AUTO_INCREMENT,
  `product_id` INT(11) NOT NULL,
  `quantity` INT(11) NOT NULL,
  `unit_price` DECIMAL(4,2) NOT NULL,
  PRIMARY KEY (`order_id`, `product_id`),
  INDEX `fk_order_items_products_idx` (`product_id` ASC) VISIBLE,
  CONSTRAINT `fk_order_items_orders`
    FOREIGN KEY (`order_id`)
    REFERENCES `sql_store`.`orders` (`order_id`)
    ON UPDATE CASCADE,
  CONSTRAINT `fk_order_items_products`
    FOREIGN KEY (`product_id`)
    REFERENCES `sql_store`.`products` (`product_id`)
    ON UPDATE CASCADE)
ENGINE = InnoDB
AUTO_INCREMENT = 11
DEFAULT CHARACTER SET = utf8mb4;

USE `sql_store` ;

-- -----------------------------------------------------
-- procedure get_customers
-- -----------------------------------------------------

DELIMITER $$
USE `sql_store`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_customers`()
begin
SELECT 
customer_id,
concat(first_name, " ", last_name) AS Customers,
birth_date,
state
 FROM sql_store.customers
 where year(birth_date) < year(now());
end$$

DELIMITER ;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
