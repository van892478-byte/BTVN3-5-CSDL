SELECT * 
FROM students 
WHERE birth_date > (
    SELECT birth_date FROM students WHERE id = 'SV001'
);

-- 2. Tìm thủ khoa môn "Tiếng Anh Giao Tiếp"
-- Tư duy: Tìm mức điểm cao nhất của môn này trước, sau đó lọc những người đạt mức điểm đó
SELECT 
    s.full_name AS Ten_SV, 
    s.id AS Ma_SV, 
    e.score AS Diem_Thi
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
  AND e.score = (
      SELECT MAX(e2.score) 
      FROM enrollments e2 
      JOIN courses c2 ON e2.course_id = c2.id 
      WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
  );

-- 3. Tìm Sinh viên CHƯA đăng ký bất kỳ khóa học nào
-- Tư duy: Lọc những mã sinh viên KHÔNG NẰM TRONG (NOT IN) danh sách đã đăng ký
SELECT * 
FROM students 
WHERE id NOT IN (
    SELECT student_id FROM enrollments
);

-- 4. Hủy khóa học "Triết học" an toàn (Không bị lỗi khóa ngoại)
-- Tư duy: Phải xóa dữ liệu ở bảng con (enrollments) trước, rồi mới xóa ở bảng cha (courses)

-- Bước 4.1: Xóa toàn bộ sinh viên đã đăng ký môn "Triết học" khỏi bảng điểm
DELETE FROM enrollments 
WHERE course_id = (
    SELECT id FROM courses WHERE course_name = 'Triết học'
);

-- Bước 4.2: Xóa khóa học "Triết học" khỏi danh sách môn học
DELETE FROM courses 
WHERE course_name = 'Triết học';