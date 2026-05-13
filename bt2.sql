DELIMITER //
CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
        SELECT 'Nhap kho thanh cong' AS Message;
    ELSE
        SELECT 'So luong nhap phai lon hon 0' AS Message;
    END IF;
END //
DELIMITER ;