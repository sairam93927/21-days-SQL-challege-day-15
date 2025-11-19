-- Question: Create a comprehensive service analysis report 
-- for week 20 showing: service name, total patients admitted 
-- that week, total patients refused, average patient satisfaction, 
-- count of staff assigned to service, and count of staff present that week. 
-- Order by patients admitted descending.
SELECT sw.service,sw.patients_admitted,sw.patients_refused,sw.patient_satisfaction 
AS avg_patient_satisfaction,sa.staff_assigned,sp.staff_present FROM services_weekly sw
LEFT JOIN (SELECT service, COUNT(*) AS staff_assigned FROM staff GROUP BY service) sa
    ON sw.service = sa.service
LEFT JOIN (SELECT sc.service, COUNT(DISTINCT sc.staff_id) AS staff_present
    FROM staff_schedule sc
    WHERE sc.week = 20
    GROUP BY sc.service) sp
    ON sw.service = sp.service
WHERE sw.week = 20
ORDER BY sw.patients_admitted DESC;
