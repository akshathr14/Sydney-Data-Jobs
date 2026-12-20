SELECT occ_code, occ_title
FROM dim_occupation
WHERE occ_code LIKE '26%'
ORDER BY occ_code;

SELECT occ_code, occ_title
FROM dim_occupation
WHERE occ_code LIKE '22%'
ORDER BY occ_code;