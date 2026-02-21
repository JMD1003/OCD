select * from myprojects.ocd_patient;
use myprojects;

-- # of patients by gender and their average obsession score --

select
    Gender,
    COUNT(`Patient ID`) as patient_number,
    ROUND(AVG(`Y-BOCS Score (Obsessions)`), 2) as avg_obs_score
from ocd_patient
group by Gender;

-- Calculate the patient_count % --

with gender_number as
	(select
		Gender,
		COUNT(`Patient ID`) as patient_number,
		ROUND(AVG(`Y-BOCS Score (Obsessions)`), 2) as avg_obs_score
from ocd_patient
group by Gender),
total as 
	(select
		sum(patient_number) as total_count
	from gender_number)
select 
	g.Gender,
	g.patient_number,
	g.avg_obs_score,
	ROUND((patient_number/t.total_count) * 100, 2) as percentage
from gender_number g
join total t;

-- # of patients MoM --

set sql_safe_updates = 0;

update ocd_patient
set `OCD Diagnosis Date` = str_to_date(`OCD Diagnosis Date`, '%M/%D/%Y')
where str_to_date(`OCD Diagnosis Date`, '%M/%D/%Y') is not null;

alter table ocd_patient
modify column `OCD Diagnosis Date` date;

select 
	date_format(`OCD Diagnosis Date`, '%Y-%M-01 00:00:00') as month,
    count(`Patient ID`) as patient_number
from ocd_patient
group by month
order by month;

-- Most common obsession types and their avg obsession score --

select 
	`Obsession Type`,
    count(`Patient ID`) as patient_number,
    round(avg(`Y-BOCS Score (Obsessions)`), 2) as avg_obs_score
from ocd_patient 
group by 1
order by 2 desc;

-- The most common compulsion types and their avg score --

select 
	`Compulsion Type`,
    count(`Patient ID`) as patient_number,
    round(avg(`Y-BOCS Score (Compulsions)`), 2) as avg_comp_score
from ocd_patient 
group by 1
order by 2 desc;











