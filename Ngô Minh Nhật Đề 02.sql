create database Project_management;
use Project_management;
-- Phần 1:
-- 1. Tạo bảng employees
create table employees (
employee_id varchar(10) primary key,
full_name varchar(100) not null,
hire_date date,
salary decimal(10, 2) default 5000.00,
department enum('it', 'ketoan', 'nhansu')
);
-- 2. Tạo bảng project
create table project (
project_id varchar(10) primary key,
project_name varchar(100) not null,
budget decimal(15, 2)
);
-- 3. Tạo bảng assignment
create table assignment (
employee_id varchar(10) not null,
project_id varchar(10) not null,
worked_hours int not null,
primary key (employee_id, project_id),
foreign key (employee_id) references employees(employee_id),
foreign key (project_id) references project(project_id)
);
-- Phần 2:
-- Thêm dữ liệu vào bảng employees
insert into employees (employee_id, full_name, hire_date, salary, department) values
('NV01', 'Nguyen Tuan Anh', '2022-01-10', 1500.00, 'IT'),
('NV02', 'Tran Thi Mai', '2021-05-20', 1200.00, 'KeToan'),
('NV03', 'Le Van Hung', '2023-03-15', 1400.00, 'IT'),
('NV04', 'Pham Minh Tuan', '2020-11-02', 1600.00, 'NhanSu'),
('NV05', 'Hoang Thi Lan', '2022-08-01', 1300.00, 'IT');
-- Thêm dữ liệu vào bảng project
insert into project (project_id, project_name, budget) values
('DA01', 'Website Ban Hang', 50000.00),
('DA02', 'Phan Mem Noi Bo', 30000.00),
('DA03', 'Tuyen Dung Tai Nang', 10000.00);
-- Thêm dữ liệu vào bảng assignment
insert into assignment (employee_id, project_id, worked_hours) values
('NV01', 'DA01', 100),
('NV01', 'DA02', 50),
('NV02', 'DA02', 80),
('NV03', 'DA01', 120),
('NV03', 'DA03', 30),
('NV04', 'DA03', 60),
('NV05', 'DA01', 90);
-- 1. Tăng ngân sách (budget) của dự án có mã 'DA01' thêm 5000.
update project
set budget = budget + 5000
where project_id = 'DA01';
-- 2. Cập nhật số giờ làm (workedhours) của nhân viên 'NV01' tại dự án 'DA02' thành 60.
update assignment
set worked_hours = 60
where employee_id = 'NV01' and project_id = 'DA02';
-- 3. xóa bản ghi phân công của nhân viên 'NV03' khỏi dự án 'DA03'.
delete from assignment
where employee_id = 'NV03' and project_id = 'DA03';
-- Phần 3:
-- 1. Lấy danh sách nhân viên gồm (employee_id, full_name, salary) thuộc phòng ban 'IT'.
select employee_id, full_name, salary
from employees
where department = 'IT';
-- 2. Lấy danh sách các dự án gồm (project_id, project_name) có ngân sách lớn hơn hoặc bằng 40000.
select project_id, project_name
from project
where budget >= 40000.00;
-- 3. Lấy danh sách phân công (employee_id, worked_hours) của dự án có mã là 'DA01'.
select employee_id, worked_hours
from assignment
where project_id = 'DA01';
-- 4. Tìm kiếm các nhân viên có tên chứa chữ "Tuan".
select employee_id, full_name, department
from employees
where full_name like '%Tuan%';
-- 5. Lấy danh sách lương của nhân viên (employee_id, full_name, department, salary), sắp xếp theo thứ tự giảm dần.
select employee_id, full_name, department, salary
from employees
order by salary desc;
-- 6. Lấy ra thông tin của 3 nhân viên đầu tiên trong bảng nhân viên có lương thấp nhất.
select employee_id, full_name, department, salary
from employees
order by salary asc
limit 3;