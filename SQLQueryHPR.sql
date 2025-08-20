Use Hospital_Patient_Records;


--Patient Table
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY IDENTITY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DOB DATE,
    ContactInfo VARCHAR(100),
    InsuranceProvider VARCHAR(50)
);

--Doctors Table
CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY IDENTITY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Specialty VARCHAR(50),
    Phone VARCHAR(20),
    Email VARCHAR(50)
);


--Appointment Table
CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY IDENTITY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    AppointmentTime TIME,
    Reason VARCHAR(100),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

-- Medications Table
CREATE TABLE Medications (
    MedicationID INT PRIMARY KEY IDENTITY,
    MedName VARCHAR(50),
    Dosage VARCHAR(20),
    Instructions VARCHAR(100)
);

-- Prescriptions Table
CREATE TABLE Prescriptions (
    PrescriptionID INT PRIMARY KEY IDENTITY,
    PatientID INT,
    DoctorID INT,
    MedicationID INT,
    DateIssued DATE,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID),
    FOREIGN KEY (MedicationID) REFERENCES Medications(MedicationID)
);

-- Patients
INSERT INTO Patients (FirstName, LastName, DOB, ContactInfo, InsuranceProvider) VALUES
('John', 'Smith', '1980-05-15', '555-1234', 'BlueCross'),
('Emily', 'Davis', '1992-09-20', '555-5678', 'Aetna'),
('Michael', 'Brown', '1975-02-10', '555-2468', 'UnitedHealth'),
('Sarah', 'Johnson', '1988-07-30', '555-1357', 'Cigna');

Select * from Patients;

-- Doctors
INSERT INTO Doctors (FirstName, LastName, Specialty, Phone, Email) VALUES
('Alice', 'Walker', 'Cardiology', '555-1111', 'awalker@hospital.com'),
('David', 'Miller', 'Pediatrics', '555-2222', 'dmiller@hospital.com'),
('Sophia', 'Wilson', 'Dermatology', '555-3333', 'swilson@hospital.com');

Select * from Doctors;

-- Medications
INSERT INTO Medications (MedName, Dosage, Instructions) VALUES
('Amoxicillin', '500mg', 'Take twice daily'),
('Ibuprofen', '200mg', 'Take every 6 hours as needed'),
('Metformin', '850mg', 'Take with meals');

Select * from Medications;

-- Appointments
INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, AppointmentTime, Reason) VALUES
(1, 1, '2025-08-20', '09:00:00', 'Heart Checkup'),
(2, 2, '2025-08-21', '11:00:00', 'Flu Symptoms'),
(3, 3, '2025-08-22', '15:00:00', 'Skin Rash'),
(4, 1, '2025-08-23', '10:30:00', 'Chest Pain');

Select * from Appointments;

-- Prescriptions
INSERT INTO Prescriptions (PatientID, DoctorID, MedicationID, DateIssued) VALUES
(1, 1, 1, '2025-08-01'),
(2, 2, 2, '2025-08-05'),
(3, 3, 3, '2025-08-07');

Select * from Prescriptions;


---------------------------------------Sample Queries---------------------------

-- 1. Get all upcoming appointments for Dr. David Miller
Select Patients.FirstName, Patients.LastName, Patients.DOB, Appointments.AppointmentDate, Appointments.AppointmentTime, Appointments.Reason
From Patients, Appointments
Join Patients p ON p.PatientID = p.PatientID
Join Doctors d ON d.DoctorID = d.DoctorID
Where d.LastName = 'Miller';

-- 2. List all medications prescribed to Emily Davis
Select Medications.MedName, Medications.Dosage, Medications.Instructions, Prescriptions.DateIssued
From Medications, Prescriptions
Join Medications m ON m.MedicationID = m.MedicationID
Join Patients p  ON p.PatientID = p.PatientID
Where p.FirstName = 'Emily' and p.LastName = 'Davis';



-- 3. Count how many patients each doctor is seeing
Select d.FirstName, d.LastName, COUNT(a.AppointmentID) as appointment_total
From Doctors d
Left Join Appointments a ON d.DoctorID = a.DoctorID
Group By d.FirstName, d.LastName;


-- 4. Find patients with no upcoming appointments
Select p.FirstName, p.LastName
From Patients p
Left Join Appointments a ON p.PatientID = a.PatientID
Where a.AppointmentID IS NULL;

-- 5. Create Roles
CREATE ROLE DoctorRole;
CREATE ROLE NurseRole;
CREATE ROLE AdminRole;

-- 6. Grant Permissions,  Doctor: can SELECT patients, appointments, prescriptions, and INSERT prescriptions
GRANT SELECT ON Hospital_Patient_Records.dbo.Patients TO DoctorRole;
GRANT SELECT ON Hospital_Patient_Records.dbo.Appointments TO DoctorRole;
GRANT SELECT ON Hospital_Patient_Records.dbo.Prescriptions TO DoctorRole;
GRANT INSERT ON Hospital_Patient_Records.dbo.Prescriptions TO DoctorRole;

-- 7. Nurse: can view patients + appointments, update appointments
GRANT SELECT ON Hospital_Patient_Records.dbo.Patients TO NurseRole;
GRANT SELECT ON Hospital_Patient_Records.dbo.Appointments TO NurseRole;
GRANT UPDATE ON Hospital_Patient_Records.dbo.Appointments TO NurseRole;

-- 8. Create Users
CREATE USER 'dr_lane'@'localhost' IDENTIFIED BY 'MD9F5x}zpG9';
CREATE USER 'nurse_dunn'@'localhost' IDENTIFIED BY 'NurseiATinScRI';
CREATE USER 'admin_it'@'localhost' IDENTIFIED BY 'Admin000X$wHh%';


-- 9. Assign Roles to Users
GRANT DoctorRole TO 'dr_lane'@'localhost';
GRANT NurseRole TO 'nurse_dunn'@'localhost';
GRANT AdminRole TO 'admin_it'@'localhost';

