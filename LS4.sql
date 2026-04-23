-- Biểu thức NOT IN (1,2,NULL)
-- Giả xử viết WHERE X NOT IN (1,2,NULL) thì x != 1 hoặc x !=2 hoặc x != NULL
-- Nhưng trong SQL khi so sánh với NULL luôn trả về UNKOWN
-- Mà trong WHERE chỉ nhận giá trị TRUE 
-- Từ đó dẫn đến việc toàn bộ truy vấn bên ngoài bị sụp đổ

SELECT * FROM Courses
WHERE id NOT IN( SELECT course_id FROM Enrollments WHERE course_id IS NOT NULL)