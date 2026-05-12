create database `demo`;

use demo;

create table products(
id int auto_increment primary key,
productCode varchar(50),
productName varchar(255),
productPrice float,
productAmount int,
productDescription text,
productStatus tinyint
);

INSERT INTO products (productCode, productName, productPrice, productAmount, productDescription, productStatus)
VALUES 
('KBD01', 'Bàn phím cơ Custom 65%', 120.00, 10, 'Bàn phím cơ layout 65% siêu bền', 1),
('MOU01', 'Chuột Razer Basilisk Ultimate', 150.00, 5, 'Chuột gaming cao cấp', 1),
('GAME01', 'Đĩa game Elden Ring', 59.99, 50, 'Game hành động nhập vai', 1),
('LAP01', 'Laptop Dell XPS 13', 1200.00, 8, 'Laptop mỏng nhẹ', 1),
('MON01', 'Màn hình Dell UltraSharp 27', 400.00, 15, 'Màn hình đồ họa chuyên nghiệp', 1),
('VGA01', 'Card màn hình RTX 4090', 1600.00, 2, 'Card đồ họa cao cấp', 0),
('CPU01', 'Vi xử lý Intel Core i9', 550.00, 20, 'CPU thế hệ mới nhất', 1),
('RAM01', 'RAM Corsair 32GB', 150.00, 30, 'RAM DDR5 tốc độ cao', 1),
('SSD01', 'Ổ cứng SSD Samsung 1TB', 100.00, 40, 'Ổ cứng thể rắn NVMe', 1),
('PSU01', 'Nguồn Corsair 850W', 130.00, 12, 'Nguồn máy tính chuẩn 80 Plus Gold', 1);

create unique index idx_productCode on products(productCode);
create index idx_name_price on products(productName, productPrice);
show index from products;
explain select * from products where productCode = 'KBD01';
explain select * from products where productName = 'Đĩa game Elden Ring' and productPrice = 59.99;

create view product_info_view as
select productCode, productName, productPrice, productStatus
from products;
create or replace view product_info_view as
SELECT productCode, productName, productPrice, productAmount, productStatus
FROM products;
select * from product_info_view;
drop view product_info_view;

DELIMITER //
create procedure getAllProducts()
begin
    select * from products;
end //
DELIMITER ;
call getAllProducts();
DELIMITER //
create procedure addProduct(
    in p_code varchar(50),
    in p_name varchar(255),
    in p_price float,
    in p_amount int,
    in p_description text,
    in p_status tinyint
)
begin
    insert into products (productCode, productName, productPrice, productAmount, productDescription, productStatus)
    values (p_code, p_name, p_price, p_amount, p_description, p_status);
end //
DELIMITER ;
call addProduct('MSI01', 'Chuột MSI Gaming', 45.0, 10, 'Chuột có LED RGB', 1);
DELIMITER //
create procedure updateProductById(
    in p_id int,
    in p_name varchar(255),
    in p_price float
)
begin
    update products 
    set productName = p_name, productPrice = p_price
    where id = p_id;
end //
DELIMITER ;
call updateProductById(1, 'Bàn phím cơ Custom v2', 130.0);
DELIMITER //
create procedure deleteProductById(in p_id int)
begin
    delete from products where id = p_id;
end //
DELIMITER ;
call deleteProductById(10);
show procedure status where Db = 'demo';