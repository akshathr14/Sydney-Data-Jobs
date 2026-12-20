SELECT count(*) FROM dim_occupation;

SELECT * FROM dim_occupation WHERE occ_code = '0';

SELECT count(*) FROM fact_vacancies;

SELECT ads
FROM fact_vacancies
WHERE state = 'NSW' AND occ_code = '2611' AND month = '2026-11-01';

SELECT round(ads)
FROM fact_vacancies
WHERE state = 'NSW' AND occ_code = '0' AND month = '2026-11-01';

SELECT count(*) FROM dim_role_group;

SELECT role_group, count(*)
FROM dim_role_group
GROUP BY role_group
ORDER BY role_group;

SELECT g.role_group, o.occ_code, o.occ_title
FROM dim_role_group AS g
JOIN dim_occupation AS o ON o.occ_code = g.occ_code
ORDER BY g.role_group, o.occ_code;