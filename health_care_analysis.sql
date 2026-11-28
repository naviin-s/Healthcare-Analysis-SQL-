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

-- patient table inspection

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

-- doctor table inspection

describe doctors;

select count(*) as total_doctors from doctors;

select doctor_id, count(*) as occurrences from doctors
group by doctor_id
having count(*) > 1;

select email, count(*) as occurrences from doctors
where email is not null
group by email
having count(*) > 1;

select specialization, count(*) as total_doctors from doctors
group by specialization
order by total_doctors desc;

-- appointments table inspection

describe appointments;

select count(*) as total_appointments from appointments;

-- check null values
select * from appointments
where appointment_id is null
or patient_id is null
or doctor_id is null
or appointment_date is null
or appointment_time is null
or reason_for_visit is null
or status is null;

select appointment_id, count(*) as occurrences from appointments
group by appointment_id
having count(*) > 1;   

-- duplicate appointments 
SELECT patient_id, doctor_id, appointment_date, appointment_time, COUNT(*) as occurrences from appointments
group by patient_id, doctor_id, appointment_date, appointment_time
having count(*) > 1;

-- appointment status distribution
select status, count(*) as total_appointments from appointments
group by status
order by total_appointments desc;

-- appointment dates
select appointment_date from appointments limit 10;

-- patients references
select a.patient_id from appointments a
left join patients p
on a.patient_id = p.patient_id
where p.patient_id is null;

-- doctors references
select a.doctor_id
from appointments a
left join doctors d
on a.doctor_id = d.doctor_id
where d.doctor_id is null;

-- billing table inspection 

describe  billings;

select count(*) as total_billing_records from billings;

-- null vlaue check
select * from billings
where bill_id is null
or patient_id is null
or treatment_id is null
or bill_date is null
OR amount is  null
or payment_method is null 
or payment_status is null;

-- check duplicate billing IDs
select bill_id, count(*) as occurrences from billings
group by bill_id
having count(*) > 1;

-- check duplicate billing records 
SELECT patient_id, treatment_id, bill_date, amount, payment_method,count(*) as occurrences from billings
group by patient_id, treatment_id, bill_date, amount, payment_method
having count(*) > 1;

-- check negative billing amounts
select * from billings
where amount < 0;

-- check zero billing amounts 
select * from billings
where amount = 0;

-- check payment method distribution
select payment_method, count(*) as total_transactions from billings
group by payment_method
order by total_transactions DESC;

-- payment status distribution 
select payment_status, count(*) as total_transactions from billings
group by payment_status
order by total_transactions desc;

-- check billing dates 
select bill_date, count(*) as occurrences from billings 
group by bill_date
order by bill_date;

-- check invalid patient IDs
SELECT b.*FROM billings b
LEFT JOIN patients p
ON b.patient_id = p.patient_id;

-- check invalid treatment IDs
select b.* from billings b 
left join treatments t
on b.treatment_id = t.treatment_id
where t.treatment_id is null;

-- billing amount statistics
select count(*) as total_bills, 
min(amount) as minimum_amount, 
max(amount) as maximum_amount, 
avg(amount) as average_amount, 
sum(amount) as total_billing_amount from billings; 

-- 
select * from billings
where trim(bill_id) = ''
or trim(patient_id) = ''
or trim(treatment_id) = ''
or trim(bill_date) = ''
or trim(payment_method) = ''
or trim(payment_status) = '';

-- create database backup 

create table appointmemnts_backup as select * from appointments;
create table billings_backup as select * from billings;
create table doctors_backup as select * from doctors;
create table patients_backup as select * from patients;
create table treatments_backup as select * from treatments;
create table appointments_backup as select * from appointments;

-- preview 
show tables;

-- handle missing values on patients
select count(*) as total_records,
sum(patient_id is null) as missing_patient_id,
sum(first_name is null) as missing_first_name,
sum(last_name is null) as missing_last_name,
sum(gender is null) as missing_gender,
sum(date_of_birth is null) as missing_dob,
sum(contact_number is null) as missing_contact,
sum(address is null) as missing_address,
sum(registration_date is null) as missing_registration_date,
sum(insurance_provider is null) as missing_insurance_provider,
sum(insurance_number is null) as missing_insurance_number,
sum(email is null) as missing_email from patients;

-- check blank values 
select * from patients
where trim(patient_id) = ''
or trim(first_name) = ''
or trim(last_name) = ''
or trim(gender) = ''
or trim(address) = ''
or trim(insurance_provider) = ''
or trim(insurance_number) = ''
or trim(email) = '';

-- 
select patient_id, count(*) as occurrences from patients
group by patient_id
having count(*) > 1;

-- check duplicate mail address
select patient_id, first_name, last_name, email from patients
where email in (
    select email
    from patients
    where email is not null
    group by email
    having count(*) > 1
)
order by email, patient_id; 

-- verify duplicate patient records
select patient_id, first_name, last_name, date_of_birth, contact_number, address, email from patients
where email in (
    select email
    from patients
    group by email
    having count(*) > 1
)
order by email, patient_id;

-- check duplicates on DOB
select date_of_birth, count(*) as occurrences from patients
group by date_of_birth
having count(*) > 1;

select patient_id, first_name, last_name, date_of_birth, contact_number, email from patients
where date_of_birth = '1993-04-13';

-- check registration dates
select registration_date, count(*) as occurrences from patients
group by registration_date
having count(*) > 1;

-- check gender consistency 
select gender, count(*) as total_patients
from patients
group by gender
order by total_patients desc;

-- insurance provider distribution 
select insurance_provider, count(*) as total_patients from patients
group by insurance_provider
order by total_patients desc;

-- 
select patient_id, date_of_birth, registration_date from patients;

select count(*) as total_records,
sum(str_to_date(date_of_birth, '%Y-%m-%d') is null) as invalid_dob,
sum(str_to_date(registration_date, '%Y-%m-%d') is null) as invalid_registration_date
from patients;

alter table patients
modify column date_of_birth date,
modify column registration_date date;

alter table patients
modify column contact_number varchar(20);

describe patients;

-- clean doctors table
select count(*) as total_records, sum(doctor_id is null) as missing_doctor_id,
sum(first_name is null) as missing_first_name,
sum(last_name is null) as missing_last_name,
sum(specialization is null) as missing_specialization,
sum(phone_number is null) as missing_phone,
sum(years_experience is null) as missing_experience,
sum(hospital_branch is null) as missing_branch,
sum(email is null) as missing_email
from doctors;

-- Duplicate doctor IDs
select doctor_id, count(*) as occurrences from doctors
group by doctor_id
having count(*) > 1;

-- Duplicate phone numbers
select phone_number, count(*) as occurrences from doctors
where phone_number is not null
group by phone_number
having count(*) > 1;

-- Duplicate email addresses
select email, count(*) as occurrences from doctors
where email is not null
group by email
having count(*) > 1;

-- Invalid experience
select * from doctors
where years_experience < 0;

-- Specialization distribution
select specialization, count(*) as total_doctors from doctors
group by specialization;

-- Hospital branch distribution
select hospital_branch, count(*) as total_doctors from doctors
group by hospital_branch;

-- changing data types 
-- preview 
describe doctors;

-- alter data type
alter table doctors
modify column phone_number varchar(20);

-- Appointment table date and time changes
select count(*) as total_records,
sum(str_to_date(appointment_date, '%Y-%m-%d') is null) as invalid_dates,
sum(str_to_date(appointment_time, '%H:%i:%s') is null) as invalid_times
FROM appointments;

-- change datatype
alter table appointments
modify column appointment_date date,
modify column appointment_time time;

describe appointments;

-- treatrment table cleaning 
describe treatments;

select count(*) as total_records,
sum(STR_TO_DATE(treatment_date, '%Y-%m-%d') is null) as invalid_dates,
min(treatment_date) as earliest_date,
max(treatment_date) as latest_date,
min(cost) as minimum_cost,
max(cost) as maximum_cost from treatments;

-- change data type
alter table treatments
modify column treatment_date date,
modify column cost decimal(10,2);

-- billing table cleaning 
describe billings;

-- validate billing dates and amounts 
SELECT count(*) as total_records, 
sum(str_to_date(bill_date, '%Y-%m-%d') is null) as invalid_dates,
min(bill_date) as earliest_date,
max(bill_date) as latest_date,
min(amount) as minimum_amount,
max(amount) as maximum_amount
from billings;

-- change data types
alter table billings
modify column bill_date date,
modify column amount decimal(10,2);

-- 
select 'patients' as table_name,
max(char_length(patient_id)) as max_id_length from patients
union all
select 'doctors',
max(char_length(doctor_id))
from doctors
union all
select 'appointments',
max(char_length(appointment_id))
from appointments
union all
select 'treatments',
max(char_length(treatment_id))
from treatments
union all
select 'billings',
max(char_length(bill_id))
from billings;

-- check all IDs
select 'patients.patient_id' as column_name,
       max(char_length(patient_id)) as max_length from patients
union all
select 'doctors.doctor_id',
max(char_length(doctor_id)) from doctors
union all
select 'appointments.appointment_id',
max(char_length(appointment_id)) from appointments
union all
select 'appointments.patient_id',
max(char_length(patient_id)) from appointments
union all
select 'appointments.doctor_id',
       max(char_length(doctor_id)) from appointments
union all
select 'treatments.treatment_id',
max(char_length(treatment_id)) from treatments
union all
select 'treatments.appointment_id',
max(char_length(appointment_id)) from treatments
union all
select 'billings.bill_id',
max(char_length(bill_id)) from billings
union all
select 'billings.patient_id',
max(char_length(patient_id)) from billings
union all
select 'billings.treatment_id',
max(char_length(treatment_id)) from billings;

-- primary id creations

alter table patients
modify patient_id varchar(4) not null;

alter table doctors
modify doctor_id varchar(4) not null;

alter table appointments
modify appointment_id varchar(4) not null,
modify patient_id varchar(4) not null,
modify doctor_id varchar(4) not null;

alter table treatments
modify treatment_id varchar(4) not null,
modify appointment_id varchar(4) not null;

alter table billings
modify bill_id varchar(4) not null,
modify patient_id varchar(4) not null,
modify treatment_id varchar(4) not null;

-- primary keys creation

alter table patients
add primary key (patient_id);

alter table doctors
add primary key (doctor_id);

alter table appointments
add primary key (appointment_id);

alter table treatments
add primary key (treatment_id);

alter table billings
add primary key (bill_id);

-- verification of created primary key 

show keys from patients where Key_name = 'primary';

show keys from billings where Key_name = 'primary';

show keys from doctors where Key_name = 'primary';

show keys from appointments where Key_name = 'primary';

show keys from treatments where Key_name = 'primary';

-- foreign key creation 

alter table appointments
add constraint fk_appointments_patients
foreign key (patient_id)
references patients(patient_id);

alter table appointments
add constraint fk_appointments_doctors
foreign key (doctor_id)
references doctors(doctor_id);

alter table treatments
add constraint fk_treatments_appointments
foreign key (appointment_id)
references appointments(appointment_id);

alter table billings
add constraint fk_billings_patients
foreign key (patient_id)
references patients(patient_id);

alter table billings
add constraint fk_billings_treatments
foreign key (treatment_id)
references treatments(treatment_id);

-- verify foreign keys
SELECT table_name, column_name, constraint_name, referenced_table_name, referenced_column_name
from information_schema.key_column_usage
where table_schema = 'healthcare_analysis'
and referenced_table_name is not null;

-- data analysis 

-- PATIENT ANALYSIS --

-- 1. Total no of patients 
select count(*) as total_patient from patients;

-- 2. gender-wise patient distribution
select gender, count(*) as total_patients, round(count(*) * 100.0 / (select count(*) from patients), 2) as percentage
from patients
group by gender;

-- 3. age group-wise patient distribution
select case
        when timestampdiff(year, date_of_birth, curdate()) < 18 then 'below 18'
        when timestampdiff(year, date_of_birth, curdate()) between 18 and 30 then '18-30'
        when timestampdiff(year, date_of_birth, curdate()) between 31 and 45 then '31-45'
        when timestampdiff(year, date_of_birth, curdate()) between 46 and 60 then '46-60'
        else 'above 60'
    end as age_group, count(*) as total_patients from patients
group by age_group
order by total_patients desc;

-- 4. insurance provider-wise patient count
select insurance_provider, count(*) as total_patients from patients
group by insurance_provider
order by total_patients desc;

-- 5. year-wise patient registrations
select year(registration_date) as registration_year, count(*) as total_registrations from patients
group by year(registration_date)
order by registration_year;

-- 6. Age group-wise patient analysis using CTE
with patient_age as ( select patient_id, timestampdiff(year, date_of_birth, curdate()) as age from patients)
select case
when age < 18 then 'below 18'
when age between 18 and 30 then '18-30'
when age between 31 and 45 then '31-45'
when age between 46 and 60 then '46-60'
else 'above 60'
end as age_group, count(*) as total_patients from patient_age
group by age_group
order by total_patients desc;with patient_age as (select patient_id, timestampdiff(year, date_of_birth, curdate()) as age from patients )
select case
when age < 18 then 'below 18'
when age between 18 and 30 then '18-30'
when age between 31 and 45 then '31-45'
when age between 46 and 60 then '46-60'
else 'above 60'
end as age_group, count(*) as total_patients from patient_age
group by age_group
order by total_patients desc;

-- 7. Rank insurance providers by patient count
with insurance_analysis as ( select insurance_provider, count(*) as total_patients from patients 
group by insurance_provider )
select insurance_provider, total_patients,
dense_rank() over(order by total_patients desc) as provider_rank from insurance_analysis;

-- 8. Cumulative patient registrations by month
with monthly_registrations as ( select date_format(registration_date, '%Y-%m') as registration_month, count(*) as total_registrations
from patients group by date_format(registration_date, '%Y-%m') )
select registration_month, total_registrations,
sum(total_registrations) over(
order by registration_month
) as cumulative_registrations from monthly_registrations;


-- APPOINTMENT ANALAYSIS --

-- 1. total number of appointments
select count(*) as total_appointments from appointments;

-- 2. appointment status distribution
select status, count(*) as total_appointments from appointments
group by status
order by total_appointments desc;

-- 3. month-wise appointment trends
select year(appointment_date) as appointment_year, monthname(appointment_date) as appointment_month, count(*) as total_appointments from appointments
group by year(appointment_date), month(appointment_date), monthname(appointment_date)
order by appointment_year, month(appointment_date);

-- 4. most common reasons for hospital visits
select reason_for_visit, count(*) as total_visits from appointments
group by reason_for_visit
order by total_visits desc;

-- 5. Appointment status percentage
select status, count(*) as total_appointments,
round(
        count(*) * 100.0 / sum(count(*)) over(),2) as status_percentage from appointments
group by status;

-- 6. Month-wise appointment growth using lag
with monthly_appointments as ( select
date_format(appointment_date, '%Y-%m') as appointment_month,
count(*) as total_appointments from appointments
group by date_format(appointment_date, '%Y-%m')
),
appointment_growth as (
select appointment_month, total_appointments,
lag(total_appointments) over(
order by appointment_month ) as previous_month_appointments from monthly_appointments )
select appointment_month, total_appointments, previous_month_appointments,
total_appointments - previous_month_appointments as appointment_change from appointment_growth;

-- 7. Rank most common reasons for hospital visits
 with visit_analysis as (
select reason_for_visit, count(*) as total_visits from appointments
group by reason_for_visit
)
select reason_for_visit, total_visits, dense_rank() over(order by total_visits desc) as visit_rank from visit_analysis;  

-- DOCTOR ANALYSIS --

-- 1. doctor-wise appointment count
select d.doctor_id, concat(d.first_name, ' ', d.last_name) as doctor_name, count(a.appointment_id) as total_appointments
from doctors d
left join appointments a
on d.doctor_id = a.doctor_id
group by d.doctor_id, d.first_name, d.last_name
order by total_appointments desc;

-- 2. specialization-wise appointment analysis
select d.specialization, count(a.appointment_id) as total_appointments from doctors d
left join appointments a
on d.doctor_id = a.doctor_id
group by d.specialization
order by total_appointments desc;

-- 3. top 3 busiest doctors
select d.doctor_id, concat(d.first_name, ' ', d.last_name) as doctor_name, d.specialization,
count(a.appointment_id) as total_appointments from doctors d
join appointments a
on d.doctor_id = a.doctor_id
group by d.doctor_id, d.first_name, d.last_name, d.specialization
order by total_appointments desc
limit 3;

-- 4. Rank doctors based on appointment count
 with doctor_performance as (
    select d.doctor_id,
        concat(d.first_name, ' ', d.last_name) as doctor_name, d.specialization,
        count(a.appointment_id) as total_appointments from doctors d
    left join appointments a
        on d.doctor_id = a.doctor_id
    group by d.doctor_id, d.first_name, d.last_name, d.specialization
)
select *, dense_rank() over
(
	order by total_appointments desc
    ) as doctor_rank from doctor_performance;
    
-- 5. Find the top-performing doctor in each specialization
with doctor_performance as (
select d.doctor_id,
concat(d.first_name, ' ', d.last_name) as doctor_name,
d.specialization, count(a.appointment_id) as total_appointments from doctors d
left join appointments a
on d.doctor_id = a.doctor_id
group by d.doctor_id, d.first_name, d.last_name, d.specialization
),
doctor_ranking as (
    select *, row_number() over( partition by specialization
order by total_appointments desc, doctor_id) as specialization_rank from doctor_performance
)
select * from doctor_ranking
where specialization_rank = 1;    

-- 6. Compare each doctor's appointments with their specialization average

with doctor_performance as (
    select d.doctor_id,
        concat(d.first_name, ' ', d.last_name) as doctor_name,
        d.specialization, count(a.appointment_id) as total_appointments from doctors d
    left join appointments a
        on d.doctor_id = a.doctor_id
    group by d.doctor_id, d.first_name, d.last_name, d.specialization
)
select doctor_name, specialization, total_appointments,
    round(
        avg(total_appointments) over(
            partition by specialization ), 2
    ) as specialization_avg_appointments from doctor_performance;

-- TREATMENT ANALYSIS --

-- 1. total treatment cost
select round(sum(cost), 2) as total_treatment_cost from treatments;

-- 2. treatment type-wise analysis
select treatment_type, count(*) as total_treatments, round(sum(cost), 2) as total_cost from treatments
group by treatment_type
order by total_treatments desc;

-- 3. average treatment cost
select round(avg(cost), 2) as average_treatment_cost from treatments;

-- 4. highest-cost treatments
select treatment_id, appointment_id, treatment_type, cost from treatments
order by cost desc
limit 10;

-- 5. Rank treatment types by total treatment cost
with treatment_analysis as (
select treatment_type,
count(*) as total_treatments,
sum(cost) as total_cost from treatments
group by treatment_type
)
select treatment_type, total_treatments,
round(total_cost, 2) as total_cost,
dense_rank() over(
order by total_cost desc
) as cost_rank
from treatment_analysis;

-- 6 Find the highest-cost treatment in each treatment type
with treatment_ranking as (
select treatment_id, appointment_id, treatment_type, cost,
row_number() over( partition by treatment_type
order by cost desc, treatment_id
) as treatment_rank from treatments
)
select treatment_id, appointment_id, treatment_type, cost from treatment_ranking
where treatment_rank = 1;

-- 7. Running total of treatment costs by date
select treatment_date, treatment_id, treatment_type, cost,
    round(
        sum(cost) over( order by treatment_date, treatment_id
		rows between unbounded preceding and current row), 2
    ) as cumulative_treatment_cost from treatments;

-- BILLING AND REVENUE ANALYSIS --

-- 1. total billing amount
select round(sum(amount), 2) as total_billing_amount from billings;

-- 2. payment status distribution
select payment_status, count(*) as total_bills, round(sum(amount), 2) as total_amount from billings
group by payment_status
order by total_bills desc;

-- 3. payment method-wise distribution 
select payment_method, count(*) as total_transactions, round(sum(amount), 2) as total_revenue from billings
group by payment_method
order by total_revenue desc;

-- 4. monthly billing records
select year(bill_date) as billing_year, monthname(bill_date) as billing_month,
count(*) as total_bills, round(sum(amount), 2) as monthly_revenue from billings
group by year(bill_date), month(bill_date), monthname(bill_date)
order by billing_year, month(bill_date);

-- 5. Monthly billing growth using lag
with monthly_billing as (
    select date_format(bill_date, '%Y-%m') as billing_month,
	sum(amount) as total_billing from billings
    group by date_format(bill_date, '%Y-%m')
),
billing_growth as ( select billing_month, total_billing,
        lag(total_billing) over( order by billing_month
        ) as previous_month_billing from monthly_billing
)
select billing_month,
    round(total_billing, 2) as total_billing,
    round(previous_month_billing, 2) as previous_month_billing,
    round(total_billing - previous_month_billing, 2) as billing_change from billing_growth;

-- 6. Rank patients by total billed amount
with patient_billing as ( select p.patient_id,
    concat(p.first_name, ' ', p.last_name) as patient_name,
    sum(b.amount) as total_billed from patients p
    join billings b
	on p.patient_id = b.patient_id
    group by p.patient_id, p.first_name, p.last_name
)
select patient_id, patient_name,
    round(total_billed, 2) as total_billed,
    dense_rank() over(
	order by total_billed desc
    ) as billing_rank from patient_billing;
    
-- 7. Payment status-wise revenue contribution
with payment_analysis as ( select payment_status,
    sum(amount) as total_amount
    from billings
    group by payment_status
)
select payment_status,
    round(total_amount, 2) as total_amount,
    round( total_amount * 100.0 / sum(total_amount) over(), 2
    ) as amount_percentage from payment_analysis
order by total_amount desc;