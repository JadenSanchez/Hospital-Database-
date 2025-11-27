--create tables
-- Table: Wards


-- Stores information about different hospital wards
CREATE TABLE Wards (
    Ward_ID SERIAL PRIMARY KEY,
    Ward_Name VARCHAR(100),
    Capacity INT,
    Current_Occupancy INT
);

-- Table: Department
-- Stores the different departments in the hospital
CREATE TABLE Department (
    Dept_ID SERIAL PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

-- Table: Doctors
-- Stores information about doctors and the department they work in
CREATE TABLE Doctors (
    Doctor_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Specialty VARCHAR(100),
    Contact_Info VARCHAR(100),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

-- Table: Patients
-- Stores patient information and which ward they are admitted in
CREATE TABLE Patients (
    Patient_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    Phone_Number VARCHAR(15),
    Admission_Status VARCHAR(50),
    Ward_ID INT,
    FOREIGN KEY (Ward_ID) REFERENCES Wards(Ward_ID)
);

-- Table: Appointment
-- Stores details about appointments between doctors and patients
CREATE TABLE Appointment (
    Appointment_ID SERIAL PRIMARY KEY,
    Patient_ID INT,
    Doctor_ID INT,
    Date DATE,
    Time TIME,
    Purpose VARCHAR(255),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID)
);

-- Table: Treatments
-- Stores treatments given during appointments
CREATE TABLE Treatments (
    Treatment_ID SERIAL PRIMARY KEY,
    Appointment_ID INT,
    Description VARCHAR(255),
    Cost DECIMAL(10,2),
    FOREIGN KEY (Appointment_ID) REFERENCES Appointment(Appointment_ID)
);

-- Table: Medication
-- Stores medications prescribed for each treatment
CREATE TABLE Medication (
    Medication_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Dosage VARCHAR(50),
    Treatment_ID INT,
    FOREIGN KEY (Treatment_ID) REFERENCES Treatments(Treatment_ID)
);

-- Table: Billing
-- Stores billing information for patients
CREATE TABLE Billing (
    Bill_ID SERIAL PRIMARY KEY,
    Patient_ID INT,
    Total_Amount DECIMAL(10,2),
    Payment_Status VARCHAR(50),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

---- This table stores every time a patient’s admission status changes (full history).
CREATE TABLE Patient_History (
    History_ID SERIAL PRIMARY KEY,
    Patient_ID INT,
    Old_Status VARCHAR(50),
    New_Status VARCHAR(50),
    Change_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);



-- Add Wards
INSERT INTO Wards (Ward_Name, Capacity, Current_Occupancy) VALUES
('General Ward', 10, 5),
('ICU', 5, 2),
('Paediatrics', 8, 4);

-- Add Departments
INSERT INTO Department (Dept_Name) VALUES
('Cardiology'),
('Neurology'),
('Orthopaedics'),
('Paediatrics');

-- Add Doctors
INSERT INTO Doctors (Name, Speciality, Contact_Info, Dept_ID) VALUES
('Dr. Jaden Sanchez', 'Cardiologist', '501-601-1234', 1),
('Dr. Maria ', 'Neurologist', '501-602-5678', 2),
('Dr. Sergio Martinez', 'Orthopaedic', '501-603-7890', 3),
('Dr. Lidia Gomez', 'Paediatrician', '501-604-3456', 4),
('Dr. Henry Jones', 'General Doctor', '501-605-6789', 1);

-- Add Patients
INSERT INTO Patients (Name, Age, Gender, Phone_Number, Admission_Status, Ward_ID) VALUES
('Alice Perez', 24, 'Female', '501-620-1111', 'Admitted', 1),
('Brian Young', 35, 'Male', '501-620-2222', 'Admitted', 2),
('Clara White', 41, 'Female', '501-620-3333', 'Discharged', 3),
('David Cruz', 29, 'Male', '501-620-4444', 'Admitted', 1),
('Emily Garcia', 19, 'Female', '501-620-5555', 'Admitted', 3),
('Frank Lewis', 50, 'Male', '501-620-6666', 'Discharged', 2),
('Grace Allen', 27, 'Female', '501-620-7777', 'Admitted', 1),
('Hector Torres', 60, 'Male', '501-620-8888', 'Admitted', 2),
('Ivy Bennett', 33, 'Female', '501-620-9999', 'Discharged', 1),
('James Green', 45, 'Male', '501-621-1010', 'Admitted', 3),
('Karen Hill', 55, 'Female', '501-621-1111', 'Admitted', 2),
('Leo Brown', 38, 'Male', '501-621-1212', 'Discharged', 1);


INSERT INTO Patients (Name, Age, Gender, Phone_Number, Admission_Status, Ward_ID)
VALUES ('Laura Smith', 28, 'Female', '501-630-1234', 'Admitted', 1);

-- Add Appointments
INSERT INTO Appointment (Patient_ID, Doctor_ID, Date, Time, Purpose) VALUES
(1, 1, '2025-10-01', '09:00', 'Heart Checkup'),
(2, 2, '2025-10-02', '10:30', 'Headache Consultation'),
(3, 3, '2025-10-03', '11:15', 'Back Pain'),
(4, 4, '2025-10-04', '13:00', 'Child Vaccination'),
(5, 5, '2025-10-05', '14:00', 'Routine Checkup'),
(6, 1, '2025-10-06', '09:30', 'Cardio Review'),
(7, 3, '2025-10-07', '10:00', 'Bone Fracture'),
(8, 2, '2025-10-08', '11:00', 'Nerve Pain'),
(9, 5, '2025-10-09', '13:30', 'General Checkup'),
(10, 4, '2025-10-10', '15:00', 'Pediatric Follow-up');

-- Add Treatments
INSERT INTO Treatments (Appointment_ID, Description, Cost) VALUES
(1, 'Heart medication and rest', 200.00),
(2, 'MRI and analysis', 350.00),
(3, 'Physical therapy session', 150.00),
(4, 'Vaccination', 100.00),
(5, 'Routine physical exam', 80.00),
(6, 'ECG test', 120.00),
(7, 'Cast application', 250.00),
(8, 'Nerve pain therapy', 300.00);

-- Add Medications
INSERT INTO Medication (Name, Dosage, Treatment_ID) VALUES
('Aspirin', '100mg', 1),
('Ibuprofen', '200mg', 2),
('Paracetamol', '500mg', 3),
('Vitamin D', '50mg', 4),
('Amoxicillin', '250mg', 5),
('Metformin', '500mg', 6),
('Prednisone', '10mg', 7),
('Citalopram', '20mg', 8);

-- Add Billing Information
INSERT INTO Billing (Patient_ID, Total_Amount, Payment_Status) VALUES
(1, 200.00, 'Paid'),
(2, 350.00, 'Pending'),
(3, 150.00, 'Paid'),
(4, 100.00, 'Paid'),
(5, 80.00, 'Pending'),
(6, 120.00, 'Paid'),
(7, 250.00, 'Pending'),
(8, 300.00, 'Paid'),
(9, 90.00, 'Pending'),
(10, 75.00, 'Paid'),
(11, 60.00, 'Pending'),
(12, 100.00, 'Paid');

-- Show all patients
SELECT * FROM Patients;

-- Show all doctors
-- Show appointments with patient and doctor names
SELECT 
    a.Appointment_ID,
    p.Name AS Patient_Name,
    d.Name AS Doctor_Name,
    a.Date,
    a.Time,
    a.Purpose
FROM Appointment a
JOIN Patients p ON a.Patient_ID = p.Patient_ID
JOIN Doctors d ON a.Doctor_ID = d.Doctor_ID;

-- Show treatments with medication
SELECT 
    t.Treatment_ID,
    t.Description,
    m.Name AS Medication_Name,
    m.Dosage
FROM Treatments t
JOIN Medication m ON t.Treatment_ID = m.Treatment_ID;

-- Show patient billing information
SELECT 
    b.Bill_ID,
    p.Name AS Patient_Name,
    b.Total_Amount,
    b.Payment_Status
FROM Billing b
JOIN Patients p ON b.Patient_ID = p.Patient_ID;

--Appointment Report by Doctor
SELECT 
    a.Appointment_ID,
    p.Name AS Patient_Name,
    d.Name AS Doctor_Name,
    a.Date,
    a.Time,
    a.Purpose
FROM Appointment a
JOIN Patients p ON a.Patient_ID = p.Patient_ID
JOIN Doctors d ON a.Doctor_ID = d.Doctor_ID
WHERE d.Name = 'Dr. Jaden Sanchez'
ORDER BY a.Date, a.Time;

--Appointment Report by Date
SELECT 
    a.Appointment_ID,
    p.Name AS Patient_Name,
    d.Name AS Doctor_Name,
    a.Time,
    a.Purpose
FROM Appointment a
JOIN Patients p ON a.Patient_ID = p.Patient_ID
JOIN Doctors d ON a.Doctor_ID = d.Doctor_ID
WHERE a.Date = '2025-10-01'
ORDER BY a.Time;

--Ward Occupancy Report
SELECT 
    w.Ward_Name,
    w.Capacity,
    w.Current_Occupancy,
    p.Name AS Patient_Name,
    p.Admission_Status
FROM Wards w
LEFT JOIN Patients p ON w.Ward_ID = p.Ward_ID
WHERE p.Admission_Status = 'Admitted'
ORDER BY w.Ward_Name;

--Show Ward Capacity and How Many Beds Left
SELECT 
    Ward_Name,
    Capacity,
    Current_Occupancy,
    (Capacity - Current_Occupancy) AS Beds_Left
FROM Wards;

--List All Patients Currently Admitted
SELECT 
    Patient_ID,
    Name,
    Gender,
    Phone_Number,
    Ward_ID
FROM Patients
WHERE Admission_Status = 'Admitted'
ORDER BY Name;

---- This trigger automatically records a history entry whenever a patient's admission status changes.

CREATE OR REPLACE FUNCTION log_admission_history()
RETURNS TRIGGER AS $$
BEGIN
    -- Only insert history if the status actually changed
    IF NEW.Admission_Status <> OLD.Admission_Status THEN
        INSERT INTO Patient_History (Patient_ID, Old_Status, New_Status)
        VALUES (OLD.Patient_ID, OLD.Admission_Status, NEW.Admission_Status);
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_log_admission_history
AFTER UPDATE ON Patients
FOR EACH ROW
EXECUTE FUNCTION log_admission_history();

SELECT * FROM Patients;

UPDATE Patients
SET Admission_Status = 'Discharged'
WHERE Patient_ID = 2;

SELECT * FROM Patient_History;


-- Trigger function for logging new patient admission
CREATE OR REPLACE FUNCTION log_new_admission()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO Patient_History (Patient_ID, Old_Status, New_Status)
    VALUES (NEW.Patient_ID, 'None', NEW.Admission_Status);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger for INSERT on Patients table
CREATE TRIGGER trg_log_new_admission
AFTER INSERT ON Patients
FOR EACH ROW
EXECUTE FUNCTION log_new_admission();




