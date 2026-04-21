-- . Giải thích bẫy dữ liệu logic (NOT IN vs NULL)Vấn đề nằm ở cách SQL xử lý giá trị NULL theo logic 3 trị (Three-Valued Logic): True, False,
--  và Unknown.Toán tử NOT IN thực chất là một chuỗi các phép so sánh <> (khác)
--  kết hợp với toán tử AND. Giả sử tập hợp trong bảng Bookings có các ID là {1, 2, NULL}
-- Cách 1: Sửa Subquery (Sử dụng NOT EXISTS)
-- Thay vì dùng NOT IN, ta dùng NOT EXISTS. Toán tử này kiểm tra sự tồn tại của dòng dữ liệu và không bị ảnh hưởng bởi giá trị NULL trong cột được chọn của subquery.

-- Cách 2: Chuyển sang LEFT JOIN + IS NULL
-- Chúng ta nối bảng Rooms với Bookings. Những phòng nào không có lượt đặt tương ứng sẽ có các giá trị từ bảng Bookings là NULL. Ta chỉ cần lọc những dòng này.

SELECT 
    r.room_id, 
    r.room_name
FROM 
    Rooms r
LEFT JOIN 
    Bookings b ON r.room_id = b.room_id
WHERE 
    b.room_id IS NULL;