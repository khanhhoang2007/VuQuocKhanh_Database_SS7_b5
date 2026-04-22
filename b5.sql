-- giải pháp kiến trúc
-- scalar subquery là subquery trả về 1 giá trị duy nhất
-- đặt trong select => giá trị đó được tính 1 lần và dùng cho từng dòng
-- vì không dùng group by nên:
-- vẫn giữ được chi tiết từng khóa học
-- đồng thời lấy được giá trị tổng quan (avg toàn bảng)
-- => giải được bài toán: chi tiết + tổng hợp cùng lúc

-- sql hoàn chỉnh nè:
select 
    title,
    price,
    price - (
        select avg(price)
        from courses
    ) as price_difference
from courses;

/*kết luận   
scalar subquery trong select => dùng để “gắn” giá trị tổng hợp vào từng dòng
không làm mất dữ liệu chi tiết như group by
phù hợp các bài toán: so sánh với trung bình, max, min toàn hệ thống
*/