--  create functions

create function cus_count () returns int language sql as $$
select count(*) from customers;
  $$
select
  cus_count ()
select
  *
from
  customers
create function customer_row2 () returns setof customers language sql as $$
  select * from customers
  $$
select
  *
from
  customer_row ();

create table products (
  id serial primary key,
  product_name varchar(50),
  product_category varchar(50),
  product_price decimal(10, 2)
);

insert into
  products (product_name, product_category, product_price)
values
  ('potato', 'confectionary', 100),
  ('chanachur', 'confectionary', 200),
  ('biscuits', 'confectionary', 300),
  ('juice', 'drink', 400),
  ('pepsi', 'drink', 500),
  ('cocacola', 'drink', 600),
  ('red bull', 'drink', 700);

create function delete_products (prod_id int) returns void language sql as $$
  delete from products where id = prod_id
$$
select
  delete_products (5)


-- create procedure 
  
create procedure delete_prod (prod_id int) language plpgsql as $$
begin
  delete from products where id = prod_id;
  end;
$$
create procedure increase_price_category (category varchar(50)) language plpgsql as $$
  declare avg_price int;
  begin
  select avg(product_price) into avg_price from products where product_category = category;
  update products set product_price = product_price * 1.1 where product_category = category and product_price < avg_price;
  end;
  $$


call increase_price_category('drink')