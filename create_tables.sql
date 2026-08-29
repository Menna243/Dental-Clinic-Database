--users table--
CREATE TABLE Users
(
    UserID INT IDENTITY(1,1),

    Username VARCHAR(100)
        COLLATE SQL_Latin1_General_CP1_CI_AS
        NOT NULL,

    PasswordHash VARCHAR(255) NOT NULL,

    Email VARCHAR(254) NOT NULL,

    Phone VARCHAR(20),

    Role VARCHAR(15) NOT NULL
        CONSTRAINT DF_Users_UserRole DEFAULT 'patient',

    Created_at DATETIME2 NOT NULL
        CONSTRAINT DF_Users_Created DEFAULT SYSDATETIME(),

    Updated_at DATETIME2 NULL,


    CONSTRAINT PK_Users_UserID
        PRIMARY KEY(UserID),

    CONSTRAINT UQ_Users_Username
        UNIQUE(Username),

    CONSTRAINT UQ_Users_Email
        UNIQUE(Email),

    CONSTRAINT UQ_Users_Phone
        UNIQUE(Phone),

    CONSTRAINT CK_Users_UserRole
        CHECK(Role IN ('admin','doctor','patient','receptionist'))
);


--Specialty--
create table Specialty(
SpecialtyID  int identity(1,1),
Name  varchar(100) not null,
constraint pk_Specialty_id
primary key (SpecialtyID),
CONSTRAINT UQ_Specialty_Name
UNIQUE(Name)
)

--doctors--
CREATE TABLE Doctors
(
    DoctorID INT IDENTITY(1,1),

    UserID INT NOT NULL,

    SpecialtyID int NOT NULL,

    CreatedAt DATETIME2 NOT NULL
        CONSTRAINT DF_Doctors_Created DEFAULT SYSDATETIME(),

    UpdatedAt DATETIME2 NULL,


    CONSTRAINT PK_Doctors_DoctorID
        PRIMARY KEY(DoctorID),

    CONSTRAINT FK_Doctors_Users
        FOREIGN KEY(UserID)
        REFERENCES Users(UserID),
        
    CONSTRAINT FK_Doctors_Specialty
        FOREIGN KEY(SpecialtyID)
        REFERENCES Specialty(SpecialtyID),
    CONSTRAINT UQ_Doctors_UserID
        UNIQUE(UserID)
);

--patient--
CREATE TABLE Patients
(
    PatientID INT IDENTITY(1,1),

    FullName VARCHAR(50) NOT NULL,


    UserID INT,

    CreatedAt DATETIME2 NOT NULL
        CONSTRAINT DF_Patients_Created DEFAULT SYSDATETIME(),

    UpdatedAt DATETIME2 NULL,


    CONSTRAINT PK_Patients_PatientID
        PRIMARY KEY(PatientID),

    CONSTRAINT FK_Patients_Users
        FOREIGN KEY(UserID)
        REFERENCES Users(UserID)
);
-- Schedule Table
CREATE TABLE Schedule
(
    ScheduleID INT IDENTITY(1,1),

    DoctorID INT NOT NULL,

    DayOfWeek VARCHAR(20) NOT NULL,

    StartTime TIME NOT NULL,

    EndTime TIME NOT NULL,


    CONSTRAINT PK_Schedule_ScheduleID
        PRIMARY KEY(ScheduleID),


    CONSTRAINT FK_Schedule_Doctor
        FOREIGN KEY(DoctorID)
        REFERENCES Doctors(DoctorID),


    CONSTRAINT CK_Schedule_DayOfWeek
        CHECK(DayOfWeek IN 
        ('Saturday','Sunday','Monday','Tuesday','Wednesday','Thursday','Friday')),


    CONSTRAINT CK_Schedule_Time
        CHECK(EndTime > StartTime)
);


--------------------------------------------------


-- Appointment Table
CREATE TABLE Appointment
(
    AppointmentID INT IDENTITY(1,1),

    PatientID INT NOT NULL,

    DoctorID INT NOT NULL,

    AppointmentDate DATE NOT NULL,

    AppointmentTime TIME NOT NULL,

    Status VARCHAR(20) NOT NULL
        CONSTRAINT DF_Appointment_Status DEFAULT 'Pending',

    CreatedAt DATETIME2 NOT NULL
        CONSTRAINT DF_Appointment_Created DEFAULT SYSDATETIME(),

    UpdatedAt DATETIME2 NULL,


    CONSTRAINT PK_Appointment_AppointmentID
        PRIMARY KEY(AppointmentID),


    CONSTRAINT FK_Appointment_Patient
        FOREIGN KEY(PatientID)
        REFERENCES Patients(PatientID),


    CONSTRAINT FK_Appointment_Doctor
        FOREIGN KEY(DoctorID)
        REFERENCES Doctors(DoctorID),


    CONSTRAINT CK_Appointment_Status
        CHECK(Status IN
        ('Pending','Confirmed','Cancelled','Completed'))
);


--------------------------------------------------


-- Payment Table
CREATE TABLE Payment
(
    PaymentID INT IDENTITY(1,1),

    AppointmentID INT NOT NULL,

    Amount DECIMAL(10,2) NOT NULL,

    PaymentDate DATETIME2 NOT NULL
        CONSTRAINT DF_Payment_Date DEFAULT SYSDATETIME(),

    PaymentStatus VARCHAR(20) NOT NULL
        CONSTRAINT DF_Payment_Status DEFAULT 'Pending',

    PaymentMethod VARCHAR(20) NOT NULL,


    CONSTRAINT PK_Payment_PaymentID
        PRIMARY KEY(PaymentID),


    CONSTRAINT FK_Payment_Appointment
        FOREIGN KEY(AppointmentID)
        REFERENCES Appointment(AppointmentID),


    CONSTRAINT CK_Payment_Status
        CHECK(PaymentStatus IN
        ('Pending','Paid','Failed','Refunded')),


    CONSTRAINT CK_Payment_Method
        CHECK(PaymentMethod IN
        ('Cash','Card','Online'))
);