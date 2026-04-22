-- SQL Comment

-- Read all
-- SELECT * FROM table_name;
-- SELECT * FROM doctors;

-- Read all last_names
-- SELECT column_name FROM table_name;
-- SELECT first_name, last_name
-- FROM doctors;

-- Selecting with a filter
-- WHERE column_name = 'value'

-- SELECT * FROM doctors
-- WHERE specialty = 'Orthopedics';

-- SELECT * FROM doctors
-- WHERE age > 35;

-- LIKE -> % (something can follow)

-- SELECT * FROM doctors
-- WHERE specialty LIKE '%surgery%'
-- ORDER BY last_name DESC;


-- SELECT * FROM doctors
-- ORDER BY last_name DESC;

-- Aggregate Functions -> collecting the doctors
-- COUNT(*)
-- AVG(number)
-- ROUND(AVG(number), digits)
-- MAX
-- MIN
-- SELECT MIN(age) FROM doctors;


-- Variables
-- SELECT specialty, COUNT(*) AS c FROM doctors
-- GROUP BY specialty
-- ORDER BY c DESC;

-- SELECT * FROM first_table
-- JOIN second_table ON primary_key = foreign_key
-- JOIN second_table ON foreign_key = primary_key

-- Read all the appointments with doctors infos
-- SELECT * FROM appointments
-- JOIN doctors ON doctors.id = appointments.doctor_id;

-- SELECT * FROM doctors
-- JOIN appointments ON doctors.id = appointments.doctor_id;

-- Read all patients first & last names along with their appointment dates
-- SELECT first_name, last_name, occurs_on
-- FROM patients
-- JOIN appointments ON appointments.patient_id = patients.id;

-- Joao's appointments dates along with his patients first name & last name

-- SELECT appointments.occurs_on, patients.first_name, patients.last_name
-- FROM appointments
-- JOIN patients ON patients.id = appointments.patient_id
-- JOIN doctors ON doctors.id = appointments.doctor_id
-- WHERE doctors.id = 2;


-- CREATE

-- INSERT INTO table_name (column_one, column_two)
-- VALUES (value_one, value_two);

-- INSERT INTO doctors (id,first_name, last_name, age, specialty)
-- VALUES (9, 'Gregory', 'House', 49, 'Generalist');
-- INSERT INTO doctors (first_name, last_name)
-- VALUES ('Gregory', ?);

-- name = "House'); DROP TABLE doctors; --')"

-- UPDATE
-- UPDATE table_name
-- SET column = 'new value'
-- WHERE id = 1;

-- UPDATE doctors
-- SET specialty = 'Internal Medicine', last_name = 'H'
-- WHERE last_name = "House";


-- DELETE FROM table_name WHERE id 2;

-- DROP TABLE doctors;
-- DELETE FROM doctors WHERE id = 11;



-- SELECT * FROM doctors
-- WHERE specialty = "Orthopedics"
-- OR age < 35
-- OR last_name ="Millar";

-- DELETE FROM doctors WHERE id = 10 OR id = 11;


-- https://www.airbnb.com/rooms/1075107644711109178
-- WHERE city = 'Tokyo';

-- SELECT * FROM rooms
-- WHERE id = 1075107644711109178;
