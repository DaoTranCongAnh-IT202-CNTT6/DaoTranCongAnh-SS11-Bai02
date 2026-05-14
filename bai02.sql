CREATE DATABASE ClinicInventory;
USE ClinicInventory;	

CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    quantity INT
);

INSERT INTO Inventory VALUES
(10, 'Khẩu trang y tế', 1000),
(11, 'Găng tay y tế', 500),
(12, 'Kim tiêm', 300);

DELIMITER //

CREATE PROCEDURE AddInventory (IN p_item_id INT, IN p_quantity INT)
BEGIN 
	UPDATE Inventory
    SET quantity = quantity + p_quantity
    WHERE item_id = p_item_id;
END//

DELIMITER ;
CALL AddInventory(10, 100);
-- VÌ HIỆN TẠI THỦ TỤC NÂNG CẤP KO KIỂM TRA SỐ ÂM VÀ CHO PHÉP NHẬP SỐ ÂM VÔ
-- THẾ NÊN TA CÓ THỂ THÊM SỐ ÂM VÀO VÀ TỪ ĐÓ MẤT SỐ LƯỢNG DẢN PHẨM
DROP PROCEDURE AddInventory;

DELIMITER //

CREATE PROCEDURE AddInventory (IN p_item_id INT, IN p_quantity INT)
BEGIN 

	IF p_quantity <= 0 THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than 0';
	ELSE 
		UPDATE Inventory
		SET quantity = quantity + p_quantity
		WHERE item_id = p_item_id;
	END IF;
    
END//

DELIMITER ;