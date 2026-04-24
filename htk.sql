create database maneger_movies;
use maneger_movies;

create table Movies (
	movie_id varchar(5) primary key,
    title varchar(100) not null unique,
    duration int not null check (duration > 0),
    category varchar(50) not null 
);

create table Showtimes (
	show_id varchar(5) primary key ,
    movie_id varchar(5) not null ,
    foreign key (movie_id) references Movies (movie_id),
    room_name varchar(50) not null ,
    start_time datetime not null ,
    tiket_price decimal(10,2) not null check(tiket_price >= 0)
);

create table Customers(
	 customer_id varchar(5) primary key ,
     full_name varchar(100) not null ,
     email varchar(100) not null unique,
     phone varchar(15) unique not null
);

create table Tickets (
	ticket_id int primary key auto_increment,
    show_id varchar(5) not null ,
    customer_id varchar(5) not null,
    seat_number varchar(10) not null,
    status enum('Booked' , 'Cancelled'),
    foreign key (show_id) references Showtimes (show_id),
    foreign key (customer_id) references Customers (customer_id),
    unique (show_id,customer_id)
);

insert into Movies(movie_id , title, duration, category)
values
('M01','Avatar 2',190,'Hành động'),
('M02','Joker',120,'Tâm lý'),
('M03','Toy Story 4',100,'Hoạt hình'),
('M04','Interstellar',169,'Khoa học');

insert into Showtimes (show_id,movie_id,room_name,start_time,tiket_price)
values 
('S01','M01','Cinema 01','2025-10-01 19:00:00',120000),
('S02','M02','Cinema 02','2025-10-01 20:00:00',90000),
('S03','M03','Cinema 03','2025-10-02 09:00:00',80000),
('S04','M04','Cinema 04','2025-10-02 14:00:00',150000);

insert into Customers (customer_id,full_name,email,phone)
values 
('C01','Nguyễn Văn An','an.nv@gmail.com','0911111111'),
('C02','Nguyễn Thị Mai','mai.nt@gmail.com','0922222222'),
('C03','Trần Quang Hải','hai.tq@gmail.com','0933333333');

insert into Tickets (show_id,customer_id,seat_number,status)
values
('S01','C01','A01','Booked'),
('S02','C02','B05','Booked'),
('S01','C03','A02','Cancelled'),
('S04','C01','C10','Booked'),
('S03','C02','D01','Booked');

-- 3
UPDATE Showtimes 
SET tiket_price = tiket_price*1.1
WHERE show_id = 'S01';
SET SQL_SAFE_UPDATES = 0;
-- 4
UPDATE Customers 
SET phone = '0988888888'
WHERE full_name = 'Nguyễn Văn An';
-- 5
DELETE FROM Tickets 
WHERE status = 'Cancelled';

-- 6 
SELECT 
title,
duration
FROM  Movies
WHERE duration > 120;

-- 7 
SELECT 
full_name,
email
FROM Customers
WHERE full_name like '%Mai%';

-- 8
SELECT 
show_id,
room_name,
start_time
FROM Showtimes
ORDER BY start_time DESC;

-- 9 
SELECT 
show_id,
tiket_price
FROM Showtimes
ORDER BY tiket_price DESC
LIMIT 3;

-- 10
SELECT 
title, duration
FROM Movies
LIMIT 2 
OFFSET 1;

-- 11
SELECT 
t.ticket_id ,
c.full_name,
m.title,
t.seat_number
FROM Tickets t
inner join Customers c
on t.customer_id = c.customer_id
inner join Showtimes s
on t.show_id = s.show_id 
inner join Movies m 
on s.movie_id = m.movie_id
WHERE t.status = 'Booked'
;

-- 12
SELECT 
m.title ,
s.start_time
FROM Movies m
left join Showtimes s
on m.movie_id = s.movie_id;
-- 13 
SELECT 
status,
count(ticket_id) as 'Total_ticket'
FROM Tickets
group by status ;
-- 14
SELECT 
c.full_name 
from Tickets t 
inner join Customers c
on t.customer_id = c.customer_id
group by c.full_name 
having count(t.customer_id) >= 2 ;

-- 15 
SELECT 
show_id,
room_name,
tiket_price
from Showtimes
where tiket_price > (
	select avg(tiket_price)
    from Showtimes
);
-- 16
SELECT
full_name ,
phone 
from Customers 
where customer_id in (
	select customer_id 
    from Tickets
    where show_id in (
	select 
    show_id
    from Showtimes 
    where movie_id in (
		select 
		movie_id 
		from Movies
		where title = 'Avatar 2'
    )
)
);




