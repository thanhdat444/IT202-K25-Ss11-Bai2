CREATE DATABASE RikkeiClinicDB;

USE RikkeiClinicDB;

-- 6. Bảng Kho Vật tư Y tế (Inventory)
CREATE TABLE IF NOT EXISTS Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

-- Chèn Vật tư 
INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);

DELIMITER \\
CREATE PROCEDURE AddInventory(p_item_id INT, p_quantity INT)
BEGIN
	UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;
END \\
DELIMITER ;

CALL AddInventory(10, -500);
-- Khi ta Update mà ta set cái giá của bảng nó cộng với cái số mình cần cộng 
-- nhưng mình không check cho nó > 0 nên nó có lỡ mình ghi số âm thì nó sẽ trừ

DROP PROCEDURE IF EXISTS AddInventory;

DELIMITER \\
CREATE PROCEDURE AddInventory(p_item_id INT, p_quantity INT)
BEGIN
	UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id
    AND p_quantity > 0;
END \\
DELIMITER ;

CALL AddInventory(10 , 500);