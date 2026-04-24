create database hackathon;

use hackathon;
-- Tao bang customer
create table Customer(
	customer_id varchar(5) primary key,
    customer_name varchar(100) not null,
    customer_email varchar(100) not null unique,
    customer_phone varchar(15) not NULL UNIQUE,
    customer_address varchar(255) not null
);

-- Tao bang Product
create table Product(
	product_id varchar(5) primary key,
    product_name varchar(50) not null,
    product_price decimal(10,2) not null check(product_price > 0),
    category varchar(20) not null,
    stock_quanity int not null
);

-- tao bang Orders
create table Orders(
	order_id int primary key,
    customer_id varchar(5) not null,
    product_id varchar(5) not null,
    order_date date not null,
    order_quanity int not null,
    total_amount decimal(10, 2) not null check(total_amount > 0),
    
    foreign key (customer_id) references customer(customer_id),
    foreign key (product_id) references product(product_id)
);

-- tao bang Payment
create table Payment(
	payment_id int primary key auto_increment,
    order_id int not null,
    payment_menthod varchar(50) not null,
    payment_date date not null,
    payment_status varchar(50) not null,
    
    foreign key (order_id) references orders(order_id)
);

--  Chèn dữ liệu
-- Customer
insert into customer(customer_id, customer_name, customer_email, customer_phone, customer_address)
values
('C001', 'Nguyen Anh Tu', 'tu.nguyen@example.com', 0987654321, 'Hanoi' ),
('C002', 'Tran Thi Mai', 'mai.tran@example.com', 0987654322, 'Ho Chi Minh' ),
('C003', 'Le Minh Hoang', 'hoang.le@example.com', 0987654323, 'Danang' ),
('C004', 'Pham Hoang Nam', 'nam.pham@example.com', 0987654324, 'Hue' ),
('C005', 'Vu Minh Thu', 'thu.vu@example.com', 0987654325, 'Hai Phong' );

-- Product
insert into product(product_id, product_name, category, product_price, stock_quanity)
values
('P001', 'Laptop Dell', 'Electronics', 15000, 10),
('P002', 'iPhone 15', 'Electronics', 20000, 5),
('P003', 'T-Shirt', 'Clothing', 200, 50),
('P004', 'Running Shoes', 'Footwear', 1500, 20),
('P005', 'Table Lamp', 'Furniture', 500, 15);


-- Orders
insert into Orders(order_id, customer_id, product_id, order_date, order_quanity, total_amount)
values	
(1, 'C001', 'P001', '2025-06-01', 1, 15000),
(2, 'C002', 'P003', '2025-06-02', 2, 400),
(3, 'C003', 'P002', '2025-06-03', 1, 20000),
(4, 'C001', 'P004', '2025-06-03', 1, 1500),
(5, 'C005', 'P001', '2025-06-04', 2, 30000);

-- Payment
insert into Payment(payment_id, order_id, payment_date, payment_menthod, payment_status)
values
(1, 1, '2025-06-01', 'Banking', 'Paid'),
(2, 2, '2025-06-02', 'Cash', 'Paid'),
(3, 3, '2025-06-03', 'Credit Card', 'Paid'),
(4, 4, '2025-06-04', 'Banking', 'Pending'),
(5, 5, '2025-06-05', 'Credit Card', 'Paid');

-- Truy vấn dữ liệu cơ bản
 update customer
 set customer_phone = 0999888777
 where customer_id = 'C001';
 -- Thay đổi kho hàng
 update product
 set `stock_quanity` = `stock_quanity` + 50
 where product_id = 'P003';
 
 update product
 set `product_price` = `product_price` + (`product_price` * 0.1)
 where product_id = 'P003';
 -- xóa tất cả các bản ghi trong bảng Payment có payment_status là "Pending" và phương thức thanh toán là "Banking"
 delete from  Payment
 where  payment_status = "Pending" ;
 
 delete from payment
 where payment_menthod = 'Banking';
 
 -- Liệt kê danh sách sản phẩm 
 
 select  product_id, product_name, product_price
 from product 
 where category = 'Electronics' and product_price > 10000;
 
 -- Lay thong tin cua nhung khach hang co ho la Nguyen
 select customer_name, customer_email, customer_address
 from customer 
 where customer_name like 'Nguyen%';
 
 -- Hiển thị danh sách tất cả các đơn hàng
 select order_id, order_date, total_amount
 from orders 
 order by total_amount desc;
 
 -- Lấy thông tin 3 bản ghi thanh toán mới nhất
 select *
 from payment
 order by payment_date asc;
 
 select product_id, product_name 
 from product 
 limit 3
 offset 2;
 
-- Truy vấn dữ liệu nâng cao
-- Cau 11
select  o.order_id, c.customer_name , p.product_name, o.total_amount
from orders o
join customer c on o.customer_id = c.customer_id
join product p on o.product_id = p.product_id
where o.total_amount > 1000;

-- Liệt kê tất cả các sản phẩm trong hệ thống gồm: product_id, product_name và order_id tương ứng (nếu có)
-- . Kết quả phải bao gồm cả những sản phẩm chưa từng được đặt hàng. (5 điểm)

select p.product_id, p.product_name, o.order_id
from product p
join orders o on p.product_id = o.product_id;

-- Tính tổng danh thu cho từng loại sản phẩm. Kết quả hiển thị 2 cột: category và Total_Revenue. (5 điểm)

 select category,
	sum(product_price) as Total_Revenue
from product
group by category;

-- Thống kê số lượng đơn hàng của mỗi khách hàng. Hiển thị customer_name và Order_Count. 
-- Chỉ hiện những khách hàng đã đặt từ 2 đơn trở lên.(5 điểm)
select c.customer_name,
	count(order_quanity) as Order_Count
from orders o
join customer c on o.customer_id = c.customer_id
group by c.customer_name
having count(order_quanity) >= 2;

-- Lấy thông tin chi tiết các đơn hàng (order_id, customer_name, total_amount) 
-- có giá trị đơn hàng cao hơn giá trị trung bình của tất cả các đơn hàng trong bảng Order.(5 điểm)

select  o.order_id, c.customer_name , o.total_amount
from orders o
join customer c on o.customer_id = c.customer_id
where total_amount > (select avg(total_amount) from orders)

	







