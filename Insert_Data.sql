INSERT INTO Specialty (Name)
VALUES
('General Dentistry'),
('Orthodontics'),
('Oral Surgery'),
('Pediatric Dentistry'),
('Periodontics');

INSERT INTO Users
(Username, PasswordHash, Email, Phone, Role)
VALUES
('admin1','hash_admin1','admin@clinic.com','01010000001','admin'),

('dr_ahmed','hash1','ahmed@clinic.com','01010000002','doctor'),
('dr_sara','hash2','sara@clinic.com','01010000003','doctor'),
('dr_omar','hash3','omar@clinic.com','01010000004','doctor'),
('dr_nour','hash4','nour@clinic.com','01010000005','doctor'),
('dr_mona','hash5','mona@clinic.com','01010000006','doctor'),

('menna','hash6','menna@gmail.com','01010000007','patient'),
('ali','hash7','ali@gmail.com','01010000008','patient'),
('mohamed','hash8','mohamed@gmail.com','01010000009','patient'),
('aya','hash9','aya@gmail.com','01010000010','patient'),
('youssef','hash10','youssef@gmail.com','01010000011','patient'),

('reception1','hash11','reception@clinic.com','01010000012','receptionist');
INSERT INTO Doctors (UserID, SpecialtyID)
VALUES
(7,1),
(9,2),
(10,3),
(11,4);

INSERT INTO Patients
(UserID, FullName)
VALUES
(7,'Menna Hamada'),
(8,'Ali Mahmoud'),
(9,'Mohamed Tarek'),
(10,'Aya Mostafa'),
(11,'Youssef Ahmed');
INSERT INTO Schedule
(DoctorID, DayOfWeek, StartTime, EndTime)
VALUES

(2,'Monday','10:00','14:00'),
(2,'Wednesday','10:00','14:00'),

(3,'Sunday','12:00','17:00'),
(3,'Thursday','12:00','17:00'),

(4,'Saturday','09:00','12:00'),
(4,'Tuesday','09:00','12:00'),

(5,'Monday','15:00','19:00'),
(5,'Wednesday','15:00','19:00');

INSERT INTO Appointment
(PatientID, DoctorID, AppointmentDate, AppointmentTime, Status)
VALUES

(2,2,'2026-09-02','10:30','Cancelled'),
(3,3,'2026-09-03','12:30','Completed'),
(4,4,'2026-09-04','09:30','Cancelled'),
(5,5,'2026-09-05','03:30','Cancelled');

INSERT INTO Payment
(AppointmentID, Amount, PaymentMethod, PaymentDate)
VALUES
(3,250,'Cash','2026-09-01'),
(4,350,'Visa','2026-09-02'),
(5,500,'Cash','2026-09-03'),
(6,300,'Cash','2026-09-04');
select * from Appointment