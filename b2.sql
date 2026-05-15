-- Phần A: Phân tích
-- 1. Câu lệnh UPDATE để tái hiện lỗi
UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;
-- Nếu Trigger cũ kiểm tra bằng NEW.status = 'Completed' thì câu lệnh trên sẽ bị chặn dù đây là cập nhật hợp lệ.

-- 2. Giải thích
-- Phải dùng OLD.status vì đây là trạng thái cũ đang tồn tại trong database trước khi cập nhật. Chỉ khi trạng thái cũ đã là 'Completed' thì mới không cho phép thay đổi tiếp.

-- Phần B: Sửa chữa mã nguồn
-- 1. Xóa Trigger cũ
DROP TRIGGER IF EXISTS PreventStatusRevert;
-- 2. Tạo lại Trigger đúng logic
DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE
ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong duoc thay doi lich kham da hoan thanh';
    END IF;
END //

DELIMITER ;