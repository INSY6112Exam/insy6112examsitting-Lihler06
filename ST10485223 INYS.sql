CREATE DATABASE Patient;
USE Patient;
CREATE TABLE Patient (
Patient INT PRIMARY KEY AUTO_INCREMENT,
PatientName VARCHAR(50) ,
PatientSurname VARCHAR(50) ,
PatientDOB VARCHAR(100)
);
CREATE TABLE Doctor (
DoctorID INT PRIMARY KEY AUTO_INCREMENT,
DoctorName VARCHAR(50) NOT NULL,
DoctorSurname VARCHAR(50) NOT NULL
);
CREATE TABLE Appointment (
AppointmentID INT PRIMARY KEY AUTO_INCREMENT,
Patient INT,
DoctorID INT,
AppointmentDate DATE,
AppointmentTime TIME,
AppointmentDuration VARCHAR(20),
FOREIGN KEY (Patient) REFERENCES Patient(Patient),
FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);
INSERT INTO Patient(PatientName, PatientSurname, PatientDOB)
VALUES ( 'Debbie', 'Theart', '1980-03-17'),
	   ('Thomas', 'Duncan', '1976-08-12');
       
INSERT INTO Doctor( DoctorName, DoctorSurname)
VALUES ( 'Zintle', 'Nukani'),
       ( 'Ravi', 'Maharaj');
INSERT INTO Appointment( Patient, DoctorID, AppointmentDate, AppointmentTime, 
AppointmentDuration)
VALUES ( 1,2, '2025-01-15', '9:00', '15'),
        (2,2, '2025-01-18', '15:00', '30'),
        (1,1, '2025-01-20', '10:00', '15'),
        (2,1, '2025-01-21', '11:00', '15');
        
        
