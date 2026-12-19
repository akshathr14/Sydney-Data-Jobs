SELECT ads
FROM stg_vacancies_state
WHERE state = 'NSW' AND occ_code = '2611' AND month = '2026-11-01';

SELECT occ_code, month, round(ads) AS ads
FROM stg_vacancies_state
WHERE state = 'NSW'
  AND occ_code IN ('0', '2611', '2613')
  AND month IN ('2019-11-01', '2022-11-01', '2026-11-01')
ORDER BY occ_code, month;

SELECT count(*)
FROM stg_vacancies_state
WHERE ads IS NULL;