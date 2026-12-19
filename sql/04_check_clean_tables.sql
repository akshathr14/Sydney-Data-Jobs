SELECT count(*) FROM dim_occupation;

SELECT * FROM dim_occupation WHERE occ_code = '0';

SELECT count(*) FROM fact_vacancies;

SELECT ads
FROM fact_vacancies
WHERE state = 'NSW' AND occ_code = '2611' AND month = '2026-11-01';

SELECT round(ads)
FROM fact_vacancies
WHERE state = 'NSW' AND occ_code = '0' AND month = '2026-11-01';