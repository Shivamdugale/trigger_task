CREATE TABLE doctor (
    doctor_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15),
    email VARCHAR(100),
    hire_date DATE NOT NULL
);


CREATE TABLE patient (
    patient_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(255)
);


INSERT INTO patient (first_name, last_name, date_of_birth, gender, phone_number, email, address) VALUES
('Alice', 'Smith', '1990-05-15', 'Female', '555-1001', 'alice.smith@example.com', '123 Oak Ave'),
('Bob', 'Johnson', '1985-11-22', 'Male', '555-1002', 'bob.j@example.com', '456 Pine St'),
('Charlie', 'Brown', '1992-03-01', 'Male', '555-1003', 'charlie.b@example.com', '789 Maple Dr'),
('Diana', 'Prince', '1978-07-19', 'Female', '555-1004', 'diana.p@example.com', '101 Elm Rd'),
('Eve', 'Davis', '1995-09-08', 'Female', '555-1005', 'eve.d@example.com', '202 Birch Ln'),
('Frank', 'White', '1980-01-30', 'Male', '555-1006', 'frank.w@example.com', '303 Cedar Ct'),
('Grace', 'Taylor', '1993-04-12', 'Female', '555-1007', 'grace.t@example.com', '404 Spruce Pl'),
('Henry', 'Moore', '1987-06-25', 'Male', '555-1008', 'henry.m@example.com', '505 Willow Way'),
('Ivy', 'Clark', '1998-12-03', 'Female', '555-1009', 'ivy.c@example.com', '606 Poplar Blvd');


SELECT * FROM patient WHERE patient_id BETWEEN 1 AND 5;


create table appointment(
    appointment_id SERIAL PRIMARY KEY,
    patient_id INT REFERENCES patient(patient_id),
    doctor_id INT REFERENCES doctor(doctor_id),
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    reason_for_visit TEXT
);


select * from doctor

select * from patient

INSERT INTO doctor (first_name, last_name, specialty, phone_number, email, hire_date) VALUES
('John', 'Doe', 'Cardiology', '555-2001', 'john.doe@example.com', '2010-01-15'),
('Jane', 'Smith', 'Pediatrics', '555-2002', 'jane.smith@example.com', '2012-03-20'),
('Peter', 'Jones', 'Dermatology', '555-2003', 'peter.jones@example.com', '2015-06-01'),
('Sarah', 'Davis', 'Neurology', '555-2004', 'sarah.davis@example.com', '2018-09-10'),
('Michael', 'Brown', 'Orthopedics', '555-2005', 'michael.brown@example.com', '2019-11-25');


alter table doctor add column booked boolean

select * from doctor

select * from patient

select * from appointment

insert into appointment (patient_id, doctor_id, appointment_date, appointment_time, reason_for_visit) values (
    1,1,'2022-01-01','05:33', 'cold')

select * from appointment

select * from doctor

update doctor set booked = True where doctor_id = 1

select * from doctor 
CREATE OR REPLACE FUNCTION update_booked_doctor_tf()
RETURNS trigger
AS $$
DECLARE
    conflict_count INT;
    f_name VARCHAR(50);
    l_name VARCHAR(50);
    d_specialty VARCHAR(100);
BEGIN

    IF TG_NAME = 'update_booked_doctor_trigger' THEN
       
        SELECT COUNT(*) INTO conflict_count
        FROM appointment
        WHERE doctor_id = NEW.doctor_id
          AND appointment_date = NEW.appointment_date
          AND ABS(EXTRACT(EPOCH FROM (appointment_time - NEW.appointment_time)) / 3600) < 1;

       
        SELECT first_name, last_name, specialty
        INTO f_name, l_name, d_specialty
        FROM doctor
        WHERE doctor_id = NEW.doctor_id;

        IF conflict_count > 0 THEN
            RAISE EXCEPTION 
            'Doctor % % (% specialization) already has an appointment within one hour of this time.', 
            f_name, l_name, d_specialty
            USING HINT = 'Please choose a different time slot or wait until current appointment ends.',
                  ERRCODE = 'P0001';
        ELSE
            
            UPDATE doctor SET booked = TRUE WHERE doctor_id = NEW.doctor_id;
        END IF;

    ELSE
       
        IF NEW.ap_status = 'completed' THEN
            UPDATE doctor SET booked = FALSE WHERE doctor_id = OLD.doctor_id;
        END IF;
    END IF;

    RETURN NEW;
END
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER update_booked_doctor_trigger
BEFORE INSERT ON appointment
FOR EACH ROW
EXECUTE PROCEDURE update_booked_doctor_tf();





insert into appointment (patient_id, doctor_id, appointment_date, appointment_time, reason_for_visit) values (
    2,2,'2022-01-01','05:33', 'cold')

select * from appointment

select * from doctor


insert into appointment (patient_id, doctor_id, appointment_date, appointment_time, reason_for_visit) values (
    3,3,'2022-01-01','05:33', 'cold')

alter table appointment add column ap_status varchar

update doctor set booked = False

delete from appointment

insert into appointment (patient_id, doctor_id, appointment_date, appointment_time, reason_for_visit, ap_status) values (
    3,3,'2022-01-01','05:33', 'cold', 'pending')
	
select *from appointment

CREATE OR REPLACE TRIGGER update_booked_doctor_trigger_false
AFTER UPDATE ON appointment
FOR EACH ROW
EXECUTE PROCEDURE update_booked_doctor_tf();

insert into appointment (patient_id, doctor_id, appointment_date, appointment_time, reason_for_visit, ap_status) values (
    2,2,'2022-01-01','05:33', 'cold', 'pending')

select * from doctor

update appointment set ap_status = 'completed' where appointment_id = 5
update appointment set ap_status = 'completed' where appointment_id = 6

update appointment set appointment_date = '2022-02-01' where appointment_id = 12


create table doctor_schedule(
    schedule_id SERIAL PRIMARY KEY,
    doctor_id INT REFERENCES doctor(doctor_id),
    day_of_week VARCHAR(10) NOT NULL,

    start_time TIMEstamp NOT NULL,
    end_time TIMEstamp NOT Null
	);
	
DELETE FROM appointment;
UPDATE doctor SET booked = FALSE;

INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, reason_for_visit, ap_status)
VALUES (1, 1, '2025-10-30', '10:00', 'Routine Checkup', 'pending');

INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, reason_for_visit, ap_status)
VALUES (2, 1, '2025-10-30', '10:30', 'Fever', 'pending');

INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, reason_for_visit, ap_status)
VALUES (3, 1, '2025-10-30', '12:15', 'Cough', 'pending');

UPDATE appointment SET ap_status = 'completed' WHERE appointment_id = 1;

SELECT doctor_id, booked FROM doctor WHERE doctor_id = 1;



	
