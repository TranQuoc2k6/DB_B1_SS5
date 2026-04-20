create database sale_randum;
use sale_randum;

create table restaurants (
	restaurant_id int primary key auto_increment,
	restaurant_name varchar(100) not null,
    address varchar(100) not null,
    rating float check (rating between 0 and 5)
);

insert into restaurants (restaurant_name, address, rating)
values
	('Chó 7 món', 'Quận 2', 4.3),
	('Bún đậu mắm tôm', 'Quận 3', 4.9),
	('Nem nướng Nha Trang', 'Quận 1', 2.1),
	('Mỳ cay seoul', 'Quận 1', 4.4),
	('Gà rán kfc', 'Quận 3', 5.0);
    
    
select restaurant_name, address, rating
from restaurants
where (address = 'Quận 1' or address = 'Quận 3') and rating > 4.0;