SELECT
    g.role_group,
    f.month,
    round(sum(f.ads)) AS ads
FROM fact_vacancies AS f
JOIN dim_role_group AS g ON g.occ_code = f.occ_code
WHERE f.state = 'NSW'
  AND f.month IN ('2019-11-01', '2022-11-01', '2026-11-01')
GROUP BY g.role_group, f.month
ORDER BY g.role_group, f.month;

WITH nov AS (
    SELECT
        g.role_group,
        sum(CASE WHEN f.month = '2019-11-01' THEN f.ads END) AS nov_2019,
        sum(CASE WHEN f.month = '2022-11-01' THEN f.ads END) AS nov_2022,
        sum(CASE WHEN f.month = '2026-11-01' THEN f.ads END) AS nov_2026
    FROM fact_vacancies AS f
    JOIN dim_role_group AS g ON g.occ_code = f.occ_code
    WHERE f.state = 'NSW'
    GROUP BY g.role_group
)
SELECT
    role_group,
    round(nov_2019) AS nov_2019,
    round(nov_2022) AS nov_2022,
    round(nov_2026) AS nov_2026,
    round(100.0 * (nov_2026 - nov_2019) / nov_2019, 1) AS pct_vs_2019,
    round(100.0 * (nov_2026 - nov_2022) / nov_2022, 1) AS pct_vs_2022
FROM nov
ORDER BY role_group;


WITH nov AS (
    SELECT
        o.occ_code,
        o.occ_title,
        sum(CASE WHEN f.month = '2019-11-01' THEN f.ads END) AS nov_2019,
        sum(CASE WHEN f.month = '2022-11-01' THEN f.ads END) AS nov_2022,
        sum(CASE WHEN f.month = '2026-11-01' THEN f.ads END) AS nov_2026
    FROM fact_vacancies AS f
    JOIN dim_occupation AS o ON o.occ_code = f.occ_code
    WHERE f.state = 'NSW'
      AND f.occ_code IN ('0', '2241', '2247', '2611', '2613', '2621')
    GROUP BY o.occ_code, o.occ_title
)
SELECT
    occ_code,
    occ_title,
    round(nov_2019) AS nov_2019,
    round(nov_2022) AS nov_2022,
    round(nov_2026) AS nov_2026,
    round(100.0 * (nov_2026 - nov_2019) / nov_2019, 1) AS pct_vs_2019,
    round(100.0 * (nov_2026 - nov_2022) / nov_2022, 1) AS pct_vs_2022
FROM nov
ORDER BY occ_code;