use Heart
go

select * from [Heart-Goodluck]


--1. Which age has the highest number of people with heart disease?

select age, count(*) as total_patients
from [Heart-Goodluck]
where target = 1
group by age
order by total_patients desc;


--2. On average, who has higher cholesterol, men or women?

select sex, avg(chol) as avg_cholesterol
from [Heart-Goodluck]
group by sex;


--3. Which type of chest pain is most common among people with heart disease?

select cp, count(*) as total_cases
from [Heart-Goodluck]
where target = 1
group by cp
order by total_cases desc;


--4. What is the highest, lowest, and average blood pressure recorded in the table?

select max(trestbps) as highest_bp, min(trestbps) as lowest_bp, avg(trestbps) as average_bp
from [Heart-Goodluck];


--5. Do more people with high blood sugar have heart disease compared to those with normal sugar?

select fbs, count(*) as total_people, sum(case when target = 1 then 1 else 0 end) as with_disease
from [Heart-Goodluck]
group by fbs;


--6. Among people with heart disease, which slope value (slope) shows up the most?

select slope, count(*) as total_patients
from [Heart-Goodluck]
where target = 1
group by slope
order by total_patients desc;


--7. What is the average, highest, and lowest heart rate for different ages?

select age, avg(thalach) as avg_heart_rate, max(thalach) as max_heart_rate, min(thalach) as min_heart_rate
from [Heart-Goodluck]
group by age
order by age;


--8. Which age group has the most men, and which has the most women?

select age, sex, count(*) as total_count
from [Heart-Goodluck]
group by age, sex
order by total_count desc;


--9. Who has higher average blood pressure: people with heart disease or those without it?

select target, avg(trestbps) as avg_bp
from [Heart-Goodluck]
group by target;


--10. Which age has the overall highest cholesterol level recorded?

select age, max(chol) as highest_cholesterol
from [Heart-Goodluck]
group by age
order by highest_cholesterol desc;
