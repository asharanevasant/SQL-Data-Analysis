use coding_problems
go
/*
In the field of pharmacovigilance, it's crucial to monitor and assess adverse reactions that patients may experience after taking certain medications. Adverse reactions, also known as side effects, can range from mild to severe and can impact the safety and efficacy of a medication.

For each medication, count the number of adverse reactions reported within the first 30 days of the prescription being issued. Assume that the prescription date in the Prescriptions table represents the start date of the medication usage, display the output in ascending order of medication name.

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(20),
    age INT,
    gender VARCHAR(10)
);

CREATE TABLE medications (
    medication_id INT PRIMARY KEY,
    manufacturer VARCHAR(20),
    medication_name VARCHAR(20)
);

CREATE TABLE prescriptions (
    prescription_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    medication_id INT NOT NULL,
    prescription_date DATE,
    CONSTRAINT fk_prescriptions_patient
        FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    CONSTRAINT fk_prescriptions_medication
        FOREIGN KEY (medication_id) REFERENCES medications(medication_id)
);

CREATE TABLE adverse_reactions (
    reaction_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    reaction_date DATE,
    reaction_description VARCHAR(20),
    CONSTRAINT fk_adverse_reactions_patient
        FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

-- 1. Patients (25 rows from the first two screenshots)
INSERT INTO patients (patient_id, name, age, gender) VALUES
(1, 'John Doe', 35, 'Male'),
(2, 'Jane Smith', 45, 'Female'),
(3, 'Alice Johnson', 25, 'Female'),
(4, 'Ravi Shah', 23, 'Male'),
(5, 'Anita Nair', 71, 'Male'),
(6, 'Karan Das', 34, 'Male'),
(7, 'Meena Bose', 20, 'Male'),
(8, 'Arjun Patel', 58, 'Female'),
(9, 'Priya Mehta', 78, 'Female'),
(10, 'Vikram Mehta', 77, 'Female'),
(11, 'Sneha Mehta', 35, 'Male'),
(12, 'Rahul Shah', 41, 'Female'),
(13, 'Divya Nair', 76, 'Female'),
(14, 'Amit Patel', 75, 'Male'),
(15, 'Neha Mehta', 29, 'Male'),
(16, 'Suresh Gupta', 19, 'Male'),
(17, 'Pooja Nair', 29, 'Male'),
(18, 'Rohan Mehta', 50, 'Female'),
(19, 'Kavya Mehta', 61, 'Male'),
(20, 'Manoj Singh', 68, 'Female'),
(21, 'Isha Mehta', 76, 'Female'),
(22, 'Deepak Bose', 40, 'Female'),
(23, 'Tara Singh', 28, 'Female'),
(24, 'Nikhil Singh', 59, 'Male'),
(25, 'Lata Singh', 35, 'Female');

-- 2. Medications (11 rows from the third screenshot)
INSERT INTO medications (medication_id, medication_name, manufacturer) VALUES
(1, 'Aspirin', 'Pfizer'),
(2, 'Tylenol', 'Johnson & Johnson'),
(3, 'Lipitor', 'Pfizer'),
(4, 'Metformin', 'Merck'),
(5, 'Ibuprofen', 'Abbott'),
(6, 'Omeprazole', 'AstraZeneca'),
(7, 'Losartan', 'Merck'),
(8, 'Zoloft', 'Pfizer'),
(9, 'Crestor', 'AstraZeneca'),
(10, 'Insulin', 'Novo Nordisk'),
(11, 'Atenolol', 'Cipla');

-- 3. Prescriptions (40 rows from the fourth, fifth, and sixth screenshots)
INSERT INTO prescriptions (prescription_id, patient_id, medication_id, prescription_date) VALUES
(1, 1, 1, '2023-01-01'),
(2, 1, 2, '2023-02-15'),
(3, 2, 1, '2023-03-10'),
(4, 3, 3, '2023-04-20'),
(5, 4, 4, '2023-06-01'),
(6, 5, 5, '2023-06-01'),
(7, 6, 6, '2023-06-10'),
(8, 7, 7, '2023-06-10'),
(9, 8, 9, '2023-12-15'),
(10, 9, 8, '2024-02-01'),
(11, 10, 4, '2023-08-01'),
(12, 10, 5, '2023-08-05'),
(13, 11, 7, '2023-09-01'),
(14, 12, 11, '2023-10-01'),
(15, 24, 8, '2023-09-07'),
(16, 22, 4, '2023-06-16'),
(17, 23, 3, '2023-11-12'),
(18, 9, 8, '2023-06-08'),
(19, 10, 9, '2023-10-15'),
(20, 17, 9, '2023-11-30'),
(21, 20, 7, '2023-06-09'),
(22, 24, 4, '2023-09-08'),
(23, 17, 6, '2023-12-17'),
(24, 20, 2, '2023-06-24'),
(25, 24, 1, '2023-04-08'),
(26, 24, 2, '2023-01-31'),
(27, 19, 1, '2023-05-20'),
(28, 19, 4, '2023-12-16'),
(29, 4, 9, '2023-03-11'),
(30, 9, 4, '2023-04-18'),
(31, 2, 7, '2024-01-03'),
(32, 25, 1, '2023-01-30'),
(33, 12, 6, '2023-03-30'),
(34, 8, 1, '2023-02-12'),
(35, 4, 2, '2023-01-13'),
(36, 2, 1, '2023-07-11'),
(37, 9, 3, '2023-03-22'),
(38, 24, 3, '2023-09-25'),
(39, 23, 1, '2023-07-17'),
(40, 19, 1, '2023-05-07');

INSERT INTO adverse_reactions (reaction_id, patient_id, reaction_description, reaction_date) VALUES
(1, 1, 'Nausea', '2023-01-05'),
(2, 2, 'Headache', '2023-03-20'),
(3, 3, 'Dizziness', '2023-05-01'),
(4, 1, 'Rash', '2023-01-20'),
(5, 2, 'Nausea', '2023-04-05'),
(6, 4, 'Itching', '2023-07-01'),
(7, 5, 'Itching', '2023-07-02'),
(8, 6, 'Insomnia', '2023-06-10'),
(9, 7, 'Cough', '2023-06-09'),
(10, 8, 'Cough', '2024-01-10'),
(11, 9, 'Insomnia', '2024-03-02'),
(12, 10, 'Swelling', '2023-08-10'),
(13, 12, 'Itching', '2023-12-15'),
(14, 9, 'Nausea', '2024-01-16'),
(15, 17, 'Headache', '2024-02-13'),
(16, 10, 'Cough', '2023-11-07'),
(17, 1, 'Cough', '2023-03-06'),
(18, 2, 'Nausea', '2023-09-06'),
(19, 23, 'Swelling', '2023-12-13'),
(20, 9, 'Rash', '2024-03-12'),
(21, 5, 'Headache', '2023-06-21'),
(22, 1, 'Dizziness', '2023-03-24'),
(23, 8, 'Vomiting', '2023-04-07'),
(24, 25, 'Insomnia', '2023-03-16'),
(25, 9, 'Fatigue', '2024-02-24'),
(26, 23, 'Vomiting', '2024-01-08'),
(27, 1, 'Dizziness', '2023-04-07'),
(28, 3, 'Nausea', '2023-05-02'),
(29, 8, 'Dizziness', '2023-12-15'),
(30, 6, 'Rash', '2023-07-18'),
(31, 12, 'Rash', '2023-03-14'),
(32, 24, 'Headache', '2023-10-13'),
(33, 23, 'Swelling', '2023-11-02'),
(34, 24, 'Swelling', '2023-11-05'),
(35, 20, 'Vomiting', '2023-07-06'),
(36, 9, 'Nausea', '2023-07-25'),
(37, 9, 'Vomiting', '2024-01-16'),
(38, 19, 'Headache', '2023-05-20'),
(39, 12, 'Rash', '2023-03-21'),
(40, 6, 'Nausea', '2023-06-02'),
(41, 10, 'Headache', '2023-08-14'),
(42, 12, 'Itching', '2023-09-14'),
(43, 9, 'Fatigue', '2023-05-26'),
(44, 4, 'Rash', '2023-02-10'),
(45, 12, 'Vomiting', '2023-11-05'),
(46, 12, 'Swelling', '2023-03-12'),
(47, 24, 'Vomiting', '2023-09-11'),
(48, 8, 'Dizziness', '2023-04-07'),
(49, 6, 'Insomnia', '2023-07-21'),
(50, 1, 'Headache', '2023-04-02'),
(51, 19, 'Fatigue', '2023-06-02'),
(52, 20, 'Nausea', '2023-07-13'),
(53, 19, 'Headache', '2023-05-12'),
(54, 17, 'Nausea', '2023-12-05'),
(55, 4, 'Vomiting', '2023-02-26'),
(56, 25, 'Rash', '2023-03-10'),
(57, 24, 'Headache', '2023-11-22'),
(58, 1, 'Nausea', '2023-01-17'),
(59, 20, 'Headache', '2023-07-13'),
(60, 24, 'Rash', '2023-10-19'),
(61, 7, 'Insomnia', '2023-08-02'),
(62, 24, 'Dizziness', '2023-03-11'),
(63, 17, 'Headache', '2024-01-16'),
(64, 23, 'Headache', '2023-11-07'),
(65, 5, 'Insomnia', '2023-07-29');
*/

/*
+-----------------+-------------------+-----------------------+
| medication_name | manufacturer      | num_adverse_reactions |
+-----------------+-------------------+-----------------------+
| Aspirin         | Pfizer            |                    10 |
| Atenolol        | Cipla             |                     0 |
*/
select m.medication_name ,m.manufacturer , count(ar.reaction_id ) num_adverse_reactions
from medications m
join prescriptions ps 
on m.medication_id = ps.medication_id
left join adverse_reactions ar
on ar.patient_id = ps.patient_id
and ar.reaction_date between ps.prescription_date and DATEADD(day,30,ps.prescription_date)
group by m.medication_name ,m.manufacturer 
order by m.medication_name 