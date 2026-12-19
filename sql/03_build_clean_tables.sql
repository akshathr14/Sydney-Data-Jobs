DROP TABLE IF EXISTS dim_occupation;

CREATE TABLE dim_occupation AS
SELECT DISTINCT
    occ_code,
    CASE WHEN occ_code = '0' THEN 'All occupations' ELSE occ_title END AS occ_title
FROM stg_vacancies_state
WHERE occ_code <> '.';

ALTER TABLE dim_occupation ADD PRIMARY KEY (occ_code);