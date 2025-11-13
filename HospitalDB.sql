CREATE DATABASE IF NOT EXISTS HospitalDB;
USE HospitalDB;

-- QUESTION3.1
-- Create the Patient table
-- ============================================
CREATE TABLE Patient (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,   -- Unique identifier for each patient
    PatientName VARCHAR(50) NOT NULL,           -- Patient's first name
    PatientSurname VARCHAR(50) NOT NULL,        -- Patient's last name
    PatientDOB DATE NOT NULL                    -- Patient's date of birth
);

-- QUESTION3.2
-- Create the Doctor table
-- ============================================
CREATE TABLE Doctor (
    DoctorID INT AUTO_INCREMENT PRIMARY KEY,   -- Unique identifier for each doctor
    Name VARCHAR(50) NOT NULL,                 -- Doctor's  name
    Surname VARCHAR(50) NOT NULL               -- Doctor's surname
);

-- Question3.3
-- Create the Appointment table
-- ============================================
CREATE TABLE Appointment (
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,   -- Unique identifier for each appointment
    PatientID INT NOT NULL,                         -- Foreign key referencing Patient table
    DoctorID INT NOT NULL,                          -- Foreign key referencing Doctor table
    AppointmentDate DATE NOT NULL,                  -- Date of the appointment
    AppointmentTime TIME NOT NULL,                  -- Time of the appointment
    AppDuration INT NOT NULL,                       -- Duration of the appointment in minutes

    -- Define foreign key relationships
    CONSTRAINT fk_patient
        FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
        ON DELETE CASCADE ON UPDATE CASCADE,

    CONSTRAINT fk_doctor
        FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
        ON DELETE CASCADE ON UPDATE CASCADE
);


-- QUESTION3.4
-- Insert sample data into the Patient table
-- ============================================
INSERT INTO Patient (PatientName, PatientSurname, PatientDOB)
VALUES
('Debbie', 'Theart', '1980-03-17'),
('Thomas', 'Dunac', '1976-08-12'),



-- ============================================
-- Insert sample data into the Doctor table
-- ============================================
INSERT INTO Doctor (Name, Surname)
values
('Zintle', 'NUkani'),
('Ravi', 'Maharaj'),


-- ============================================
-- Insert sample data into the Appointment table
-- ============================================
-- Note: PatientID and DoctorID must already exist in their tables
INSERT INTO Appointment (PatientID, DoctorID, AppointmentDate, AppointmentTime, AppDuration)
VALUES
(1, 2, '2025-01-15', '09:00:00', 15),
(2, 2, '2025-01-18', '15:00:00', 30),
(1, 1, '2025-01-20', '10:00:00', 15),
(1, 2, '2025-01-21', '11:00:00', 15);

-- Question3.5
-- Display all appointments between two dates
-- ============================================
SELECT 
    AppointmentID,
    PatientID,
    DoctorID,
    AppointmentDate,
    AppointmentTime,
    AppDuration
FROM Appointment
WHERE AppointmentDate BETWEEN '2025-01-16' AND '2025-01-20';

-- ============================================
-- Display all appointments (with patient and doctor names) between two dates
-- ============================================
SELECT 
    a.AppointmentID,
    p.PatientName,
    p.PatientSurname,
    d.Name AS DoctorName,
    d.Surname AS DoctorSurname,
    a.AppointmentDate,
    a.AppointmentTime,
    a.AppDuration
FROM Appointment a
JOIN Patient p ON a.PatientID = p.PatientID
JOIN Doctor d ON a.DoctorID = d.DoctorID
WHERE a.AppointmentDate BETWEEN ‘2025-01-16’ AND ‘2025-01-20’;

-- Question3.7
-- Display patient names, surnames, and total number of appointments
-- Sorted by total appointments in descending order
-- ============================================
SELECT 
    p.PatientName,
    p.PatientSurname,
    COUNT(a.AppointmentID) AS TotalAppointments
FROM Patient p
LEFT JOIN Appointment a ON p.PatientID = a.PatientID
GROUP BY p.PatientID, p.PatientName, p.PatientSurname
ORDER BY TotalAppointments DESC;



