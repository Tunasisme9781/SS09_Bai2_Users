CREATE SCHEMA ss9_bai2;

-- Bảng Users
CREATE TABLE ss9_bai2.users (
                                user_id SERIAL PRIMARY KEY,
                                email VARCHAR(100) NOT NULL,
                                username VARCHAR(50) NOT NULL
);

-- Thêm 100 bản ghi
INSERT INTO ss9_bai2.users(email, username)
SELECT
    'user' || i || '@gmail.com',
    'username_' || i
FROM generate_series(1,100) AS i;

-- Tạo Hash Index trên cột email
CREATE INDEX idx_users_email_hash
    ON ss9_bai2.users
    USING HASH(email);

-- Tra cứu người dùng theo email
SELECT *
FROM ss9_bai2.users
WHERE email = 'user50@gmail.com';

-- Kiểm tra kế hoạch thực thi
EXPLAIN
SELECT *
FROM ss9_bai2.users
WHERE email = 'user50@gmail.com';

-- Kiểm tra chi tiết hơn
EXPLAIN ANALYZE
SELECT *
FROM ss9_bai2.users
WHERE email = 'user50@gmail.com';