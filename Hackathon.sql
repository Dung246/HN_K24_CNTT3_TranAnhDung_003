drop database hackathon;
create database hackathon;
use hackathon;
create table Patient(
	patient_id VARCHAR(5) primary key not null,
    patient_full_name VARCHAR(100) not null,
    patient_dob date not null,
    patient_gender varchar (10) not null,
    patient_phone varchar(15) not null unique
);

create table Doctor (
	doctor_id varchar(5) primary key not null,
    doctor_full_name varchar(100) not null ,
    doctor_specialty varchar(100) not null,
    doctor_phone varchar(15) not null unique 
);

create table Department (
	department_id varchar(5) primary key not null,
    department_name varchar (100) not null unique,
    department_location varchar(100) not null
);

create table Appointment(
	appointment_id int primary key not null auto_increment,
    patient_id varchar(5) not null,
    doctor_id varchar(5) not null,
    foreign key (doctor_id) references Doctor(doctor_id),
    foreign key (department_id) references Department(department_id),
    foreign key (patient_id) references Patient(patient_id),
    department_id varchar(5) not null,
    appointment_date date not null,
    appointment_status varchar(20) not null
);

insert into Patient values 
('P001','Nguyen Van An ','1995-03-15','Nam','0912345678'),
('P002','Tran Thi Bich','1998-07-22','Nu','0923456789'),
('P003','Le Hoang Minh','1987-11-05','Nam','0934567890'),
('P004','Pham Thu Ha','2001-01-18','Nu','0945678901'),
('P005','Vo Quoc Huy ','1992-09-30','Nam','0956789012');

insert into Doctor values 
('D001','BS.Nguyen Thanh Tung','Noi khoa','0901112222'),
('D002','BS. Trần Minh Đức','Ngoại khoa','0902223333'),
('D003','BS. Lê Thị Lan','Nhi khoa','0903334444'),
('D004','BS. Phạm Quốc Bảo','Tim mạch','0904445555'),
('D005','BS. Võ Hoàng Yến','Da lieu','0905556666');

insert into Department values 
('DP01','Khoa Noi','Tang 1'),
('DP02','Khoa Ngoai','Tang 2'),
('DP03','Khoa Nhi','Tang 3'),
('DP04','Khoa Tim mach','Tang 4'),
('DP05','Khoa Da lieu','Tang 5');

insert into Appointment(patient_id,doctor_id,department_id,appointment_date,appointment_status) values 
('P001','D001','DP01','2025-10-01','Completed'),
('P002','D003','DP03','2025-10-02','Completed'),
('P003','D004','DP04','2025-10-03','Pending'),
('P004','D002','DP02','2025-10-04','Cancelled'),
('P005','D005','DP05','2025-10-05','Completed');

/*3*/
update Patient
set patient_phone=096536868
where patient_id='P003';

/*4*/
update Appointment 
set appointment_status='Cancelled'
where  appointment_id='3';

/*5*/
delete from Appointment
where appointment_status='Cancelled' and appointment_date < '2025-10-04';


/*6*/
select appointment_id,appointment_date,appointment_status
from Appointment
where appointment_status='Completed' and appointment_date >'2025-10-01';

/*7*/
select patient_full_name, patient_phone, patient_gender 
from Patient
where patient_phone like ('09%');

/*8*/
select appointment_id, patient_id, appointment_date
from Appointment 
order by appointment_date desc;

/*9*/
select  appointment_status
from Appointment
where appointment_status='Completed'
limit 3;

/*10*/
select patient_id,patient_full_name
from Patient
limit 3 offset 2;

/*11*/
select  appointment_id, patient_full_name,doctor_id,appointment_date
from Appointment,Patient
where appointment_status = 'Completed';

/*12*/
select doctor_id, doctor_full_name, appointment_id
from Doctor d join Appointment a on d.appoiment_id=a.appoiment_id;
