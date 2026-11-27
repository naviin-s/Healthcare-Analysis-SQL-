create database if not exists healthcare_analysis;
use healthcare_analysis;

-- Listing the tables 
show tables;

-- list top 10 on tables
select * from appointments limit 10;

select * from billings limit 10;

select * from doctors limit 10;

select * from patients limit 10;

select * from treatments limit 10; 

-- check number of records

select count(*) from appointments;
-- 200
select count(*) from billings;
-- 200
select count(*) from doctors;
-- 10
select count(*) from patients;
-- 50
select count(*) from treatments;
-- 200

-- initial Exploiratory Data Analysis (EDA) Process

show tables; 

describe appointments;

describe billings;

describe doctors;

describe patients;

describe treatments;

-- checking total records

select 'Patients' as table_name, count(*) as total_records from patients
union all
select 'Doctors', count(*) from doctors
union all
select 'Appointments', count(*) from appointments
union all
select 'Treatments', count(*) from treatments
union all 
select 'Billings', count(*) from billings;

-- preview of actual data 

select * from appointments;

select * from billings;

select * from doctors;

select * from patients;

select * from treatments;

-- check duplicate records

select count(*) as total_records from patients;

select distinct count(*) as unique_records from patients;

-- table inspection

describe patients;

select * from patients;
select count(*) as total_patients from patients;

-- check null patent id
select * from patients 
where patient_id is null;

-- check duplicate patient id
select patient_id, count(*) as occurrences from patients
group by patient_id
having count(*) > 1;

-- check duplicate mail address
select email,  count(*) as occurrences from patients
where email is not null
group by email
having count(*) > 1;

-- check date formats 
select date_of_birth, registration_date from patients limit 10;