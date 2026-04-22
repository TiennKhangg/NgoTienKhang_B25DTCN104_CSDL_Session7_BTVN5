SELECT 
	course_title, 
	course_price,
    course_price - (SELECT AVG(course_price) FROM courses ) AS price_diference
FROM Courses;
/* Scalar Subquery trả về 1 giá trị, nó giải quyết được bài toán này vì 
SS trộn thông tin toàn cục từng bản ghi mà không phá cấu trúc mảng
nếu dùng GROUP BY thì sẽ bioj mất dữ liệu .

*/