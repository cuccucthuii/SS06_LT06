CREATE TABLE Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(10, 2)
);

INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
   (1, '2025-11-10', 500.00),
   (2, '2025-11-10', 1250.50),
   (3, '2025-11-11', 80.25),
   (1, '2025-11-12', 340.00),
   (5, '2025-11-13', 99.99);

-- Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn
-- (dùng SUM, COUNT, AVG) - Đặt bí danh cột lần lượt là total_revenue, total_orders, average_order_value
    select sum(total_amount) as total_revenue, count(id) as total_orders, avg(total_amount) as average_order_value
        from orders;

-- Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm (GROUP BY EXTRACT(YEAR FROM order_date))
select extract(YEAR from order_date) as date, sum(total_amount) as total
    from orders
group by date;

-- Chỉ hiển thị các năm có doanh thu trên 50 triệu (HAVING)
select extract(YEAR from order_date) as date, sum(total_amount) as total
from orders
group by date
having sum(total_amount) > 50000;

-- Hiển thị 5 đơn hàng có giá trị cao nhất (dùng ORDER BY + LIMIT)
select id, customer_id, order_date, total_amount
    from orders
order by total_amount desc
limit 5;