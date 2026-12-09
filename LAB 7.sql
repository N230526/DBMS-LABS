use gram_panchaytdb;
select*from citizen;
select*from certificate_application;
select*from certificate_type;
select*from panchayat_office;
show tables;
create view 
all_certificate_applications as 
select*from certificate_application;
create view application_summary as 
select application_id,citizen_id,application_status
from certificate_application;
create view approved_applications as
select *from certificate_application
where application_status='approved';
select*from approved_applications;
show full tables 
where table_type='VIEW';

create view certificate_application_dates as 
select ct.certificate_name,ca.application_date
from certificate_application ca join certificate_type ct
on ca.certificate_type_id=ct.certificate_type_id;
create view citizen_application_status as 
select c.name,ca.application_status
from certificate_application ca join citizezn c
on c.citizen_id=ca.citizen_id;
create view applications_by_panchayat_office as
select po.office_name,ca.applicatoin_id
from certificate_application ca join panchayt_office po 
on ca.office_id=po.office_id;
create view applications_by_certificate_type as
select ct.certificate_name,count(ca.application_id) as total_applications
from certificate_type ct
left join certificate_application ca
on ct.certificate_type_id=ca.certificate_type_id
group by ct.certificate_type_id,ct.certificate_name;
create view application_by_panchayt as 
select po.office_name,count(ca.application_id) as total_applications
from panchayt_office po
left join certificate_application ca
on po.office_id=ca.office_id
group by po.office_id,po.office_name;
create view pending_applications as 
select ca.application_id,ct.certificate_name,
ca.application_date,ca.application_status 
from certificate_application ca 
join certificate_type ct
on ca.certificcate_type_id =ct.certificate_type_id
where ca.application_status='pending';
select application_id,certificate_name,application_status
from pending_applications 
where application_status='pending';
select application_id,certificate_name
from pending_applications 
where application_id>5;
show create view pending_applications;

create view ceritificate_application_counts as 
select ct.certificate_name,count(ca.application_id) as 
total_applications
from certificate_type ct
left join certificate_Application ca 
on ct.certificate_type_id=ca.certificate-type_id
group by ct.certificate_type_id,ct.certificate_name;
create view office_more_than_one_application as
select po.office_name,count(ca.application_id) as 
total_applications
from panchayt_office po  join ceritificate_application ca
on po.office_id=ca.office_id
group by po.office_id,po.office_name
having count(ca.application_id)>1;
create view certificate_application_dates as 
select ct.certificate_name,
min(ca.application_id)as
earliest_application ,
max(ca.application_date) as
latest_application
from certificate_type ct
join certificate_application ca
on ct.ceritificate_type_id=ca.ceritificate_type_id
group by ct.certificate_type_id,ct.certificate_name;
create view certificate_application_counts as 
select c.name,
count(ca.application_id)as
total_applications
from citizen c
left join certificate_application ca
on c.citizen_id =ca.citizen_id
group by c.citizen_id,c.name;
create view citizen_certificate_application_details as
select c.name as citizen_name,ct.certificate_anme,ca.application_id,ca.application_date,ca.application_status
from certificate_application ca
join citizen c
on ca.citizen_id=c.citizen_id
join certificate_type ct 
on ca.certificate_type_id=ct.certificate_type_id;
create view approved_application_details as 
select ca.application_id,c.name as citizen_name,
ct.certificate_name,ca.application_date 
from certificate_application ca
join citizen c
on ca.citizen_id=c.citizen_id
join certificate_type_ ct 
on ca.certificate_type_id=ct.certificate_type_id
where ca.application_status='approved';
select * from approved_application_details
where application_date >='2025-01-01'
order by application_date desc;
drop view approved_application_details;
show full tables 
where table_type='VIEW';
show create view
approved_application_details;
create view approved_certificate_application as 
select* from certificate_application
where application_status='approved';
create view certificate_wise_statistics as 
select ct.certificate_name,
count(ca.application_id)as
total_applications
from certificate_type ct
left join certificate_application ca
on ct.certificate_type_id=ca.certificate_type_id
group by ct.certificate_type_id,ct.certificate_name;
create view office_wise_statistics as
select po.office_name,count(ca.application_id) as
total_applications
from panchayat_office po
left join certificate_application ca
on po.office_id=ca.office_id
group by po.office_id,po.office_name;
create view citizen_wise_application_counts as
select c.name as citizen_name,
count(ca.application_id)as total_applications
from citizen c
left join certificate_application ca 
on c.citizen_id = ca.citizen_id
group by c.citizen_id,c.name;
create view complete_application_details as select
ca.application_id,c.name as citizen_name,
ct.certificate_name,po.office_name,ca.application_date,
ca.application_status
from certificate_application ca
join citizen c
on ca.citizen_id =c.citizen_id
join certificate_type ct
on ca.certificate_type_id=ct.certificate_type_id
join panchayt_office po
on ca.office_id=po.office_id;












