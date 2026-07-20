select region,disease,SUM(dalys_millions) as total_dalys_millions
from global_healthcare.public.disease_burden
where year = '2026'
group by region,disease
order by total_dalys_millions desc;

select therapy_area , phase , count(trial_id ) as total_active_trials , SUM(enrollment_n) as total_patients_enrolled
from global_healthcare.public.clinical_trials
where is_failure = 0 and is_success = 0
group by therapy_area , phase 
order by total_active_trials desc;