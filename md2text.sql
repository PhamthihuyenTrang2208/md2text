-- tạo cơ sở dữ liệu
create database md2_csdl;
use md2_csdl;
-- tao bang
 
create table customer(customer_id varchar(5) primary key ,
customer_full_name varchar(100) not null,
customer_email varchar(100) not null unique,
customer_phone varchar(15) not null ,
customer_address varchar(255) not null
);


create table Room (
room_id varchar(5) primary key,
room_type varchar(50) not null,
room_price decimal(10,2)  not null,
room_status varchar(20) not null,
room_area int not null );

create table Booking(
booking_id int primary key auto_increment,
customer_id varchar(5) not null,
room_id varchar(5) not null,
check_in_date date not null,
check_out_date date not null,
total_amount decimal(10,2),
foreign key (customer_id) references customer(customer_id),
foreign key (room_id) references room(room_id)  );
create table payment(
payment_id int primary key auto_increment,
booking_id int not null,
payment_method varchar(50) not null,
payment_date date not null,
payment_amount decimal(10,2) not null,
foreign key (booking_id) references booking(booking_id) );
-- insert du lieu
insert into customer(customer_id,customer_full_name,customer_email,customer_phone,customer_address) values
('C001','Nguyen anh Tu', 'tu.nguyen@example.com','0912345678','Hanoi, Vietnam'),
('C002','Tran Thi Mai','mai.tran@example.com','0923456789','Ho Chi Minh, Vietnam'),
('C003','Le Minh Hoang','hoang.le@example.com','0934567890','Danang, Vietnam'),
('C004','Pham Hoang Nam','nam.pham@example.com','0945678901','Hue, Vietnam'),
('C005','Vu Minh Thu','THU.VU@example.com','0956789012','Hai Phong, Vietnam'),
('C006','Nguyen Thi Lan','lan.nguyen@example.com','0967890123','Quang Ninh, Vietnam'),
('C007','Bui Minh Tuan','tuan.bui@example.com','0978901234','Bac Giang, Vietnam'),
('C008','Pham Quang Hieu','hieu.pham@example.com','0989012345','Quang Nam, Vietnam'),
('C009','Le Thi Lan','lan.le@example.com','0990123456', 'Da Lat, Vietnam'),
('C010','Nguyen Thi Mai','mai.nguyen@example.com','0901234567', 'Can Tho, Vietnam');
insert into room(room_id,room_type,room_price,room_status,room_area) values
('R001', 'Single', 100.0,'Available',25),
('R002','Double',150.0,'Booked',40),
('R003','Suite',250.0,'Available',60),
('R004','Single',160.0,'Booked',30),
('R005','Double',120.0,'Available',35);
INSERT INTO Booking (customer_id,room_id,check_in_date,check_out_date,total_amount) values
('C001','R001','2025-03-01','2025-03-05',400.0),
('C002','R002','2025-03-02','2025-03-06',600.0),
('C003','R003','2025-03-03','2025-03-07',1000.0),
('C004','R004','2025-03-04','2025-03-08',480.0),
('C005','R005','2025-03-05','2025-03-09',800.0),
('C006','R001','2025-03-06','2025-03-10',400.0),
('C007','R002','2025-03-07','2025-03-11',600.0),
('C008','R003','2025-03-08','2025-03-12',1000.0),
('C009','R004','2025-03-09','2025-03-13',480.0),
('C010','R005','2025-03-10','2025-03-14',800.0);
insert into payment(booking_id,payment_method,payment_date,payment_amount) values 
(1,'Cash','2025-03-05',400.0),
(2,'Credit Card','2025-03-06',600.0),
(3,'Bank Transfer','2025-03-07',1000.0),
(4,'Cash','2025-03-08',480.0),
(5,'Credit Card','2025-03-09',800.0),
(6,'Bank Transfer','2025-03-10',400.0),
(7,'Cash','2025-03-11',600.0),
(8,'Credit Card','2025-03-12',1000.0),
(9,'Bank Transfer','2025-03-13',480.0),
(10,'Cash','2025-03-14',800.0);


-- cap nhat du lieu
 update booking b join room as r
 on b.room_id=r.room_id 
 set b.total_amount  = r.room_price *(b.check_out_date-b.check_in_date)
 where r.room_status='Booked' and b.check_in_date < CURDATE();
 -- xoa du lieu
 delete from Payment 
 where payment_method='Cash' and payment_amount < 500;
-- truy van du lieu
select customer_id,customer_full_name,customer_email,customer_phone,customer_address from customer
order by customer_full_name asc;

select room_id,room_type, room_price, room_area from room
order by room_price desc;
select c.customer_id, c.customer_full_name,r.room_id,b.check_in_date,b.check_out_date
from booking b join room as r
on b.room_id=r.room_id
join customer as c
on b.customer_id=c.customer_id
group by c.customer_id, c.customer_full_name,r.room_id,b.check_in_date,b.check_out_date;
select c.customer_id, c.customer_full_name,p.payment_method,p.payment_amount
from booking b join payment as p
on b.booking_id=p.booking_id
join customer as c
on c.customer_id=b.customer_id
group by  c.customer_id, c.customer_full_name,p.payment_method,p.payment_amount
order by p.payment_amount desc;
-- Lấy thông tin khách hàng từ vị trí thứ 2 đến thứ 4 trong bảng Customer được sắp xếp theo tên khách hàng.
 select customer_id,customer_full_name,customer_email,customer_phone,customer_address from customer
order by customer_full_name asc
limit 2 offset 1;
-- Lấy danh sách khách hàng đã đặt ít nhất 2 phòng và có tổng số tiền thanh toán trên 1000, gồm mã khách hàng, họ tên khách hàng và số lượng phòng đã đặt.
select c.customer_id,customer_full_name ,count(b.room_id) as quantity
 from customer c join booking b
 on c.customer_id=b.customer_id
 join payment p
 on b.booking_id=p.booking_id
 group by c.customer_id,customer_full_name
 having sum(p.payment_amount)>1000 and count(b.room_id)  > 1;
 
 -- ) Lấy danh sách các phòng có tổng số tiền thanh toán dưới 1000 và có ít nhất 3 khách hàng đặt, gồm mã phòng, loại phòng, giá phòng và tổng số tiền thanh toán.
 
select r.room_id,r.room_type, r.room_price,count(b.customer_id) as customer_quantity,sum(p.payment_amount) as total_payment
 from room r join booking b
 on r.room_id=b.room_id
 join customer as c
 on c.customer_id=b.customer_id
 join payment p
 on b.booking_id=p.booking_id
 group by r.room_id,r.room_type, r.room_price
 having sum(p.payment_amount)<1000 and count(b.customer_id)  > 2;
-- Lấy danh sách các khách hàng có tổng số tiền thanh toán lớn hơn 1000, gồm mã khách hàng, họ tên khách hàng, mã phòng, tổng số tiền thanh toán.
select  c.customer_id,customer_full_name,r.room_id,sum(p.payment_amount) as total_payment
 from room r join booking b
 on r.room_id=b.room_id
 join customer as c
 on c.customer_id=b.customer_id
 join payment p
 on b.booking_id=p.booking_id
 group by c.customer_id,customer_full_name,r.room_id
 having sum(p.payment_amount)>1000 ;
 -- Lấy danh sách các khách hàng Mmã KH, Họ tên, Email, SĐT) có họ tên chứa chữ "Minh" hoặc địa chỉ (address) ở "Hanoi". Sắp xếp kết quả theo họ tên tăng dần.
 
 select customer_id,customer_full_name,customer_email,customer_phone,customer_address from customer
 where customer_full_name like '%minh%' or customer_address like '%Hanoi%'
order by customer_full_name asc;
-- Lấy danh sách tất cả các phòng (Mã phòng, Loại phòng, Giá), sắp xếp theo giá phòng giảm dần. Hiển thị 5 phòng tiếp theo sau 5 phòng đầu tiên (tức là lấy kết quả của trang thứ 2, biết mỗi trang có 5 phòng).

select room_id,room_type, room_price, room_area from room
order by room_price desc limit 5 offset 5 ;
-- tao view 
-- tạo một view để lấy thông tin các phòng và khách hàng đã đặt, với điều kiện ngày nhận phòng nhỏ hơn ngày 2025-03-10. Cần hiển thị các thông tin sau: Mã phòng, Loại phòng, Mã khách hàng, họ tên khách hàng
create view customer_information as
select c.customer_id,customer_full_name, r.room_id,r.room_type
from customer c join booking as b
on b.customer_id=c.customer_id
join room as r
on b.room_id=r.room_id
where b.check_in_date < '2025-03-10'
group by c.customer_id,customer_full_name, r.room_id,r.room_type;
select * from customer_information;

--  tạo một view để lấy thông tin khách hàng và phòng đã đặt, với điều kiện diện tích phòng lớn hơn 30 m². Cần hiển thị các thông tin sau: Mã khách hàng, Họ tên khách hàng, Mã phòng, Diện tích phòng
create view customer_information2 as
select c.customer_id,customer_full_name, r.room_id,r.room_area
from customer c join booking as b
on b.customer_id=c.customer_id
join room as r
on b.room_id=r.room_id
where r.room_area > 30
group by c.customer_id,customer_full_name, r.room_id,r.room_area ;
 select * from customer_information2;
 -- trigger check_insert_booking để kiểm tra dữ liệu mối khi chèn vào bảng Booking. Kiểm tra nếu ngày đặt phòng mà sau ngày trả phòng thì thông báo lỗi với nội dung “Ngày đặt phòng không thể sau ngày trả phòng được !” và hủy thao tác chèn dữ liệu vào bảng.
  delimiter //
  create trigger check_insert_booking
  before insert on booking 
  for each row
  begin 
  if date(new.check_in_date)>= date(new.check_out_date) then 
  signal sqlstate '45000'
  set message_text =  'Ngày đặt phòng không thể sau ngày trả phòng được !';
  end if;
  end //
  delimiter ;
  -- Hãy tạo một trigger có tên là update_room_status_on_booking để tự động cập nhật trạng thái phòng thành "Booked" khi một phòng được đặt (khi có bản ghi được INSERT vào bảng Booking).
  delimiter //
  create trigger update_room_status_on_booking
  after insert on booking 
  for each row
  begin 
  update room
  set room_status= 'Booked'
  where new.room_id=room_id;
  end //
  delimiter ;
  -- Viết store procedure có tên add_customer để thêm mới một khách hàng với đầy đủ các thông tin cần thiết
  delimiter //
  create procedure add_customer(
  addcustomer_id varchar(5) ,
addcustomer_full_name varchar(100),
addcustomer_email varchar(100) ,
addcustomer_phone varchar(15) ,
addcustomer_address varchar(255) )
begin 
insert into customer value(addcustomer_id,addcustomer_full_name,addcustomer_email,addcustomer_phone,addcustomer_address);
end //
delimiter ;
call add_customer('C011','Nguyen Thi May','may.nguyen@example.com',0901234367,'Can Tho, Vietnam');
-- ) Hãy tạo một Stored Procedure  có tên là add_payment để thực hiện việc thêm một thanh toán mới cho một lần đặt phòng.
  delimiter //
    create procedure add_payment(p_booking_id int,
    p_payment_method varchar(50) ,
    p_payment_amount decimal(10,2),
    p_payment_date date
    )begin 
   if not exists (SELECT 1 FROM Booking WHERE booking_id = p_booking_id) THEN
       signal sqlstate '45000'
           set message_text = 'Mã đặt phòng không tồn tại, không thể thêm thanh toán!';
    ELSE
        -- 2. Thêm bản ghi mới vào bảng Payment
        INSERT INTO Payment (booking_id, payment_method, payment_amount, payment_date)
        VALUES (p_booking_id, p_payment_method, p_payment_amount, p_payment_date);
    end if;
end //

delimiter ;
call add_payment(2,'visa_debit',2000,'2025-11-12');
