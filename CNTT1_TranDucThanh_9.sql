create database if not exists HKT;
use HKT;
-- Phần I
-- khách hàng
create table Passengers (
	passenger_id VARCHAR(5) primary key,
	full_name VARCHAR(100),
	email VARCHAR(100) unique,
	phone VARCHAR(15) unique
);
-- hãng hàng không
create table Airlines (
	airline_id VARCHAR(5) primary key,
	airline_name VARCHAR(100) unique
);
-- chuyến bay
create table Flights (
	flight_id VARCHAR(5) primary key,
	route_name VARCHAR(100) UNIQUE,
	airline_id VARCHAR(5),
    foreign key (airline_id) references Airlines(airline_id),
	ticket_price DECIMAL(10, 2),
	available_seats INT
);
-- đặt chỗ
create table Bookings (
	booking_id INT primary key auto_increment,
	passenger_id VARCHAR(5),
    foreign key (passenger_id) references Passengers(passenger_id),
	flight_id VARCHAR(5),
    foreign key (flight_id) references Flights(flight_id),
	status VARCHAR(20),
	booking_date DATE
);
-- dl Passengers
insert into Passengers(passenger_id, full_name, email, phone)
values 
	('P01', 'Trần Văn Bình', 'binh.tv@gmail.com', 0981111111),
    ('P02', 'Lê Thị Hoa', 'hoa.lt@gmail.com', 0982222222),
    ('P03', 'Nguyễn Trọng Tuấn', 'tuan.nt@gmail.com', 0983333333),
    ('P04', 'Hoàng Minh Châu', 'chau.hm@gmail.com', 0984444444),
    ('P05', 'Đinh Kiều Oanh', 'oanh.dk@gmail.com', 0985555555);
-- dl Airlines
insert into Airlines(airline_id, airline_name)
values
	('A01', 'Vietnam Airlines'),
    ('A02', 'VietJet Air'),
    ('A03', 'Bamboo Airways'),
    ('A04', 'Pacific Airlines');
-- dl Flights
insert into Flights(flight_id, route_name, airline_id, ticket_price, available_seats)
values 
	('F01', 'HN-HCM', 'A01', 2500000.00, 50),
    ('F02', 'HN-DN', 'A01', 1500000.00, 30),
    ('F03', 'HCM-DN', 'A02', 1200000.00, 40),
    ('F04', 'HN-PQ', 'A03', 3000000.00, 20),
    ('F05', 'HCM-DL', 'A04', 1000000.00, 15);
-- dl Bookings
insert into Bookings(passenger_id, flight_id, status, booking_date)
values
	('P01', 'F01', 'Booked', '2025-10-01'),
    ('P02', 'F03', 'Boarded', '2025-10-02'),
    ('P01', 'F02', 'Boarded', '2025-10-03'),
    ('P04', 'F05', 'Cancelled', '2025-10-04'),
    ('P05', 'F01', 'Booked', '2025-10-05');
-- 3
update Flights
set ticket_price = ticket_price * 1.05, available_seats = available_seats + 10
where route_name ='HN-PQ';
select * from Flights;
-- 4
update Passengers
set phone = '0999999999'
where passenger_id = 'P03';
select * from Passengers;
-- 5
delete from Bookings 
where status = 'Cancelled'and booking_date < '2025-10-03';
select * from Bookings;

-- Phần II
-- 6
select flight_id, route_name, ticket_price from flights
where ticket_price between 1200000 and 2500000 and available_seats > 0;
-- 7
select full_name, email from passengers
where full_name like 'Trần%';
-- 8
select booking_id, passenger_id, booking_date from bookings
order by booking_date desc;
-- 9
select * from flights
order by ticket_price desc
limit 3;
-- 10
select route_name, available_seats from Flights
limit 2 offset 2;

-- Phần 3
-- 11
select booking_id, full_name from bookings as b
join passengers as p
on p.passenger_id = b.passenger_id
where status = 'Booked';
-- 12
select * airlines

