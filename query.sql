--select --
select * from Appointment
select * from Doctors
select * from Patients
select * from Payment
select * from Schedule
select * from Specialty

--with where--
select FullName,Role
from Patients join Users
on Patients.UserID=Users.UserID

select Username,Specialty.Name
from Users
join Doctors
on Users.UserID=Doctors.UserID
join Specialty
on Doctors.SpecialtyID=Specialty.SpecialtyID
where Specialty.Name='Orthodontics'

select AppointmentDate,AppointmentTime,Status
from Appointment
where Status='cancelled'


select PaymentDate,PaymentMethod
from Payment
where PaymentMethod='cash'



select COUNT(patientid)
from Patients

select COUNT(DoctorID)
from Doctors


select COUNT(ScheduleID),StartTime
from Schedule
group by Schedule.StartTime


select fullname
from Patients 
order by fullname desc 

select AppointmentDate,AppointmentTime
from Appointment
order by AppointmentDate desc

select distinct  Status
from Appointment

select top 5 *
from Doctors

select Username
from users
where Username like 'a%'
--- erreor
SELECT *
FROM Appointment
WHERE AppointmentDate
BETWEEN '2026-09-01'
AND '2026-09-31';

SELECT *
FROM Payment
WHERE PaymentMethod
IN ('Cash','Card');

SELECT *
FROM Users
WHERE Updated_at IS NULL;

