CREATE OR REPLACE VIEW v_monthly_series AS
WITH monthly AS (
    SELECT
        g.role_group AS series,
        f.month,
        sum(f.ads) AS ads
    FROM fact_vacancies AS f
    JOIN dim_role_group AS g ON g.occ_code = f.occ_code
    WHERE f.state = 'NSW'
    GROUP BY g.role_group, f.month

    UNION ALL

    SELECT
        'All occupations' AS series,
        month,
        ads
    FROM fact_vacancies
    WHERE state = 'NSW' AND occ_code = '0'
),
with_lag AS (
    SELECT
        series,
        month,
        ads,
        LAG(ads, 12) OVER (PARTITION BY series ORDER BY month) AS ads_year_ago
    FROM monthly
)
SELECT
    series,
    month,
    round(ads) AS ads,
    round(ads_year_ago) AS ads_year_ago,
    round(100.0 * (ads - ads_year_ago) / ads_year_ago, 1) AS yoy_pct
FROM with_lag;




CREATE OR REPLACE VIEW v_group_comparison AS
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
FROM nov;




CREATE OR REPLACE VIEW v_occupation_comparison AS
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
FROM nov;