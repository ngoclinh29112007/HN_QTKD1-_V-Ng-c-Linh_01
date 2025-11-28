create database StudentManagement;
use StudentManagement;
create table Students (
student_id int primary key auto_increment,
student_name varchar(100) not null,
email varchar(100) unique not null,
phone varchar(15),
address varchar(255)
);
create table Courses (
course_id int primary key auto_increment,
course_name varchar(100) not null,
descriptions text,
credits int check(credits>0)
);
create table Enrollments (
enrollment_id int primary key auto_increment,
student_id int,
course_id int,
score decimal (4,2),
enrollment_date date,
primary key (student_id , course_id),
foreign key(student_id) references students(student_id),
foreign key (course_id) references courses(course_id)
);

-- câu 2: Thêm dữ liệu 
insert into students (student_name , email, phone, address)
values 
('Nguyen Van An', 'an@example.com', '0901111111', 'Ha Noi'),
('Tran Thi Bich', 'bich@example.com', '0902222222', 'Hai Phong'),
('Le Van Cuong', 'cuong@example.com', '0903333333', 'Da Nang'),
('Nguyen Thi Dung', 'dung@example.com', '0904444444', 'Hue'),
('Pham Van Em', 'em@example.com', '0905555555', 'TP HCM'),
('Hoang Thi Phuong', 'phuong@example.com', '0906666666', 'Can Tho'),
('Ngo Van Giang', 'giang@example.com', '0907777777', 'Ha Noi'),
('Vu Thi Hoa', 'hoa@example.com', '0908888888', 'Nam Dinh'),
('Bui Van Hung', 'hung@example.com', '0909999999', 'Ha Noi'),
('Nguyen Van Khoi', 'khoi@example.com', '0910000000', 'TP HCM');

insert into courses ( course_name, descriptions, credits )
values 
('Co so du lieu', 'Nhap mon SQL', 3),
('Lap trinh Web', 'HTML, CSS, JS', 3),
('Cau truc du lieu', 'Giai thuat C++', 4),
('He dieu hanh', 'Linux, Windows', 3),
('Mang may tinh', 'TCP/IP', 3),
('Tri tue nhan tao', 'AI basics', 4),
('Ky thuat phan mem', 'Quan ly du an', 3),
('Toan cao cap', 'Toan A1', 4),
('Vat ly dai cuong', 'Vat ly co ban', 3),
('Lich su my thuat', 'Mon tu chon', 2);

insert into enrollments ( student_id, course_id, score, enrollment_date )
values 
(1, 1, 8.5, '2024-01-10'),
(2, 2, 7.0, '2024-01-11'),
(3, 3, 9.0, '2024-01-12'),
(4, 4, 6.5, '2024-01-13'),
(5, 5, 8.0, '2024-01-14'),
(6, 6, 5.5, '2024-01-15'),
(7, 7, 9.5, '2024-01-16'),
(8, 8, 4.0, '2024-01-17'),
(9, 9, 7.5, '2024-01-18'),
(10, 10, 1.5, '2024-01-19');

-- Phần 2
-- câu 3: Cập nhật dữ liệu 
-- Cập nhật số tín chỉ (credits) của môn học "Lap trinh Web" thành 4.
update courses 
set credits = '4'
where course_name like 'Lap trinh mon';

-- Cập nhật điểm số (score) của sinh viên có student_id = 1 (Nguyen Van An) thành 9.0.
update enrollments 
set score = '9.0'
where student_id like 'Nguyen Van A';

-- câu 4 
-- Xóa các bản ghi trong bảng Enrollments có điểm số (score) nhỏ hơn 2.0.
delete score 
from enrollments 
where score <2.0;

-- Xóa môn học "Lich su my thuat" (Course ID 10) khỏi bảng Courses.
delete course_name 
from courses 
where course_name like 'Lich su my thuat' and course_id = '10'; 

-- phần 3
-- câu 5: Truy vấn cơ bản 
-- Lấy ra danh sách sinh viên có quê quán (address) là "Ha Noi".
select * 
from students 
where address like 'Ha Noi';

-- Lấy ra danh sách các môn học có số tín chỉ (credits) lớn hơn 3.
select * 
from courses 
where credits >3;

-- Tìm kiếm các môn học có tên bắt đầu bằng chữ "C".
select *
from courses 
where course_name like 'C%';

-- Lấy ra danh sách điểm số (score) trong khoảng từ 6.0 đến 8.0.
select score 
from enrollments 
where score between 6.0 and 8.0;

-- Lấy ra 3 sinh viên có mã sinh viên (student_id) cao nhất
select * 
from students 
order by student_id desc 
limit 3;

-- câu 6: Truy vấn nhiều bảng
-- Lấy ra danh sách gồm: Tên sinh viên (student_name), Tên môn học (course_name) và Điểm số (score) của họ.
select student_name, course_name, score 
from enrollments e 
join students s on e.student_id = s.student_id 
join courses c on e.course_id = c.course_id;

-- Lấy ra danh sách tên sinh viên và địa chỉ của những bạn đã đăng ký học môn "Co so du lieu".
select student_name, address 
from students s 
join courses c on s.course_id = c.course_id
having course_name like 'Co so du lieu';

-- Hiển thị tên môn học và điểm số của những môn có điểm số trên 8.0.
select course_name, score 
from courses c
join enrollments e on c.course_id - e.course_id 
having score >8.0;

-- Hiển thị danh sách các môn học có số tín chỉ (credits) là 3 và tên của sinh viên đang theo học môn đó.
select student_name, course_name 
from 



-- câu 7: Truy vấn gom nhóm 
-- Thống kê số lượng sinh viên theo từng Tỉnh/Thành phố (address). (Ví dụ: Ha Noi: 3, TP HCM: 2...).
select *
from students 
group by address;

-- Tính điểm số trung bình (avg_score) của tất cả các sinh viên trong hệ thống (Không cần gom nhóm, tính trung bình toàn bảng Enrollments).
select student_id, avg(score) as avg_score 
from enrollments e 
join students s on e.student_id = s.student_id;

-- Tìm những Tỉnh/Thành phố (address) có từ 2 sinh viên trở lên đang cư trú.
select address, student_id
from students 
group by address
having 



-- câu 8: Truy vấn lồng
-- Tìm thông tin những sinh viên (student_name, score) có điểm số cao nhất trong bảng Enrollments.
select student_name, max(score) 
from enrollments e
join students s on s.student_id = e.student_id
group by student_name;

-- Lấy ra danh sách các sinh viên có điểm số trung bình các môn cao nhất
select student_id, avg(score)
from enrollments e
join students s on e.student_id = s.student_id
group by student_id 
having max(avg(score));




