CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    total_orders INT
);

INSERT INTO Users (user_id, user_name, total_orders) VALUES
(1, 'Nguyễn Văn An', 650),
(2, 'Trần Thị Bé', 250),
(3, 'Lê Văn Cường', 80),
(4, 'Phạm Thị Dung', NULL),
(5, 'Hoàng Văn Em', 550),
(6, 'Đặng Thị Fương', 120),
(7, 'Bùi Văn Giang', NULL),
(8, 'Võ Thị Hằng', 50),
(9, 'Trương Văn Ích', 700),
(10, 'Lý Thị Khanh', 90),
(11, 'Phan Văn Long', 450),
(12, 'Mai Thị My', 300),
(13, 'Nguyễn Văn Nam', 150),
(14, 'Lâm Thị Oanh', 85),
(15, 'Trịnh Văn Phú', NULL),
(16, 'Đỗ Thị Quang', 500),
(17, 'Hồ Văn Sơn', 200),
(18, 'Dương Thị Thủy', 75),
(19, 'Nguyễn Văn Út', 600),
(20, 'Lê Thị Vy', 10);

SELECT
    user_name AS Ten_Khach_Hang,
    total_orders AS So_Luong_Don_Hang,
    CASE
        WHEN total_orders IS NULL THEN 'Mới'
        WHEN total_orders >= 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM
    Users;