--  LỖI SAI 
-- Derived Table (subquery trong FROM) bắt buộc phải có ALIAS
-- Thiếu alias ⇒ MySQL lỗi

-- Sửa :
SELECT SUM(total_spent)
FROM (
SELECT user_id, SUM(amount) AS total_spent
FROM Orders
GROUP BY user_id
HAVING SUM(amount) > 10000000
) AS vip_users;