-- loi
-- where price = (select price from courses where instructor_id = 5)
-- subquery tra ve nhieu dong nen bi loi more than 1 row
-- dung cach 1
-- dung in de so sanh nhieu gia tri
select title, price
from courses
where price in (
    select price 
    from courses 
    where instructor_id = 5
);
-- dung cach 2
-- dung join
select c1.title, c1.price
from courses c1
join courses c2
on c1.price = c2.price
and c2.instructor_id = 5;
