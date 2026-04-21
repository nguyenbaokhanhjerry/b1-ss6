-- Phân tích lỗi
-- Nguyên nhân: Dùng SUM() trong WHERE
-- WHERE chạy trước GROUP BY nên chưa có dữ liệu để tính SUM nên bị lỗi.

SELECT city, SUM(revenue) AS total_revenue
FROM Orders
GROUP BY city
HAVING SUM(revenue) > 0;