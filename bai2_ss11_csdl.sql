-- Bài 2

DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
UPDATE Inventory
SET stock_quantity = stock_quantity + p_quantity
WHERE item_id = p_item_id;
END //

DELIMITER ;

-- Phần A: Phân tích

-- Viết một câu lệnh CALL tái hiện lại chính xác thao tác gõ nhầm số âm của nhân viên cho mã vật tư item_id = 10.
CALL AddInventory(10, -500);

-- Giải thích ngắn gọn (1–2 dòng) lý do lệnh UPDATE hiện tại lại gây mất hàng trong kho.
-- Vì PROCEDURE hiện tại chưa có cách kiểm tra số lượng nhập hàng vào kho
-- nên khi nhập số âm sẽ làm trừ số lượng hàng có trong kho


-- Phần B: Sửa chữa mã nguồn

-- Viết lệnh DROP để xóa thủ tục cũ.
DROP PROCEDURE AddInventory

-- Viết lệnh CREATE tạo lại thủ tục AddInventory mới. Cấu trúc mã phải đảm bảo: Chỉ thực hiện cộng kho nếu dữ liệu truyền vào hợp lệ theo đúng quy tắc hệ thống.
DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT, OUT p_message VARCHAR(100))
BEGIN
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
        
        SET p_message = 'Nhập kho thành công';
    ELSE
        SET p_message = 'Số lượng phải > 0';
    END IF;
END //

DELIMITER ;