CREATE DATABASE OrderTracking;
USE OrderTracking;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    order_status VARCHAR(50),
    fail_reason VARCHAR(50)
);

INSERT INTO Orders VALUES
(1, 'Nguyen Van A', 'FAILED', 'KHACH_HUY'),
(2, 'Tran Thi B', 'FAILED', 'QUAN_DONG_CUA'),
(3, 'Le Van C', 'FAILED', 'KHONG_CO_TAI_XE'),
(4, 'Pham Thi D', 'SUCCESS', NULL),
(5, 'Hoang Van E', 'FAILED', 'BOM_HANG');

SELECT *
FROM Orders
WHERE fail_reason = 'KHACH_HUY'
   OR fail_reason = 'QUAN_DONG_CUA'
   OR fail_reason = 'KHONG_CO_TAI_XE'
   OR fail_reason = 'BOM_HANG';

SELECT *
FROM Orders
WHERE fail_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);