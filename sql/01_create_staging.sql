CREATE TABLE stg_vacancies_state (
    occ_code  text,
    occ_title text,
    state     text,
    month     date,
    ads       numeric
);

CREATE TABLE stg_vacancies_region (
    level        integer,
    state        text,
    region_name  text,
    region_code  text,
    region_level text,
    occ_code     text,
    occ_title    text,
    month        date,
    ads          numeric
);

