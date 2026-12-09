use gram_panchayatdb;
show tables;
select*from citizen;
select*from certificate_application;
select*from certificate_type;
select*from panchayt_office;
select count(*) as total_applications 
from certificate_application;
select count(*) as total_citizens
from citizen;
select count(DISTINCT certificate_type_id) as different_certificate_types
from certificate_application;
select min(application_date) as earliest_application_date 
from certificate_application;
select max(application_date) as latest_application_date 
from certificate_application;

select application_status,count(*) as total_applications
from certificate_application
group by application_status;
select certificate_type,count(*) as total_applications
from certificate_application
group by certificate_type;
select application_status,count(*) as total_applications
from panchayat_office
group by application_status;
select village_name,count(*) as total_citizens
from citizen
group by village_name;
select application_date,count(*) as  total_applications
from certificate_application
group by application_date;
from certificate_applicationselect certificate_id,office_id,count(*) as application_count

group by certificate_id,office_id;
select ct.certificate_name,count (ca.certificate_id) as application_count
from certificate_application ca 
join certificate_type ct
on ca.certificate_id=ct.certificate_id
group by ct.certificate_id,
ct.certificate_name;
select po.office_name,count(ca.office_id) as application_count
from certificate_application ca
join panchayt_office po
on ca.office_id=po.office_id
group by po.office_id,po.office_name;
select certificate_id,count(*) as application_count 
from certificate_application
group by certificate_id
having count(*)>2;
select office_id,count(*) as application_count
from certificate_application
group by office_id
having count(*)>2;
select certificate_id,count(*) as application_count
from certificate_application
group by certificate_id
order by application_count desc;
select office_id,count(*) as application_count
from certificate_appliations
group by office_id
order by application_count ASC;
select certificate_id,count(*) as applicaton_count
from certificate_application
group by certificate_id
having count(*)>2
order by application_count desc;
select certificate_id,office_id,count(*) as application_count
from certificate_application,panchayat_office
group by certificate_id,office_id
having count(*)>2
order by application_count;
select application_status,count(*) as application_count
from certificate_application
group by application_status
having count(*)<2
order by applicaton_count;
select application_status,count(*) as application_count
from certificate_application
group by application_status
having count(*)>2
order by applicaton_count;


select certificate_type_id,count(*) as application_types
from certifiacate_type
group by certificate_type_id
order by application_types;
select office_id,count(*) as total_applications
from panchayat_office
group by offce_id
order by total_applications;
select application_status,count(*) as total_applications
from certificate_application 
group by application_status
order by total_application;
select certificate_type,count(*) as application_count
from certificate_application
group by certificate_type
having count(*)>2;
select office_id,count(*) as total_applications
from panchayat_office
group by office_id
having count(*)>2;
select certificate_type ,count() as total_application
from certificate_application
group 






