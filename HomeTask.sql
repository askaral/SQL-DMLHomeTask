select brand, model, price from cars;
select count(*) as total_cars from cars;
select * from cars where brand = 'Hyundai';
select * from cars where color in ('Blue', 'Red');
select * from cars where year_of_issue between 2000 and 2010;
select count(*) as total from cars where brand = 'Chevrolet';
select round(avg(year_of_issue)) from cars;
select * from cars where brand in ('Audi', 'Toyota', 'Kia', 'Ford');
select * from cars where model like 'T%';
select * from cars where model like '%e';
select * from cars where length(brand) = 5;
select * from cars where length(model) = (
    select max(length(model)) from cars);
select sum(price) as total_price from cars where brand = 'Mercedes-Benz';
select * from cars where price = (select max(price) from cars) or
                         price = (select min(price) from cars);
select * from cars where not brand = 'Toyota';
select * from cars order by price desc limit 10;
select * from cars order by year_of_issue desc limit 10 offset 5;
select * from cars where year_of_issue not between 1995 and 2005;
select color, count(*) as total_color from cars group by color
                       order by total_color desc limit 1;
