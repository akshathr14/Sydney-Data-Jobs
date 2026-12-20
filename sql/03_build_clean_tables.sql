DROP TABLE IF EXISTS dim_role_group;
DROP TABLE IF EXISTS fact_vacancies;
DROP TABLE IF EXISTS dim_occupation;

CREATE TABLE dim_occupation AS
SELECT DISTINCT
    occ_code,
    CASE WHEN occ_code = '0' THEN 'All occupations' ELSE occ_title END AS occ_title
FROM stg_vacancies_state
WHERE occ_code <> '.';

ALTER TABLE dim_occupation ADD PRIMARY KEY (occ_code);

CREATE TABLE fact_vacancies (
    occ_code text REFERENCES dim_occupation (occ_code),
    state    text,
    month    date,
    ads      numeric,
    PRIMARY KEY (occ_code, state, month)
);

INSERT INTO fact_vacancies (occ_code, state, month, ads)
SELECT occ_code, state, month, ads
FROM stg_vacancies_state
WHERE occ_code <> '.';