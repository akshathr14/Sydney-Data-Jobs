SELECT
    g.role_group,
    f.month,
    round(sum(f.ads)) AS ads
FROM fact_vacancies AS f
JOIN dim_role_group AS g ON g.occ_code = f.occ_code
WHERE f.state = 'NSW'
GROUP BY g.role_group, f.month
ORDER BY f.month DESC, g.role_group;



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
)
SELECT series, month, round(ads) AS ads
FROM monthly
ORDER BY month DESC, series;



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
FROM with_lag
ORDER BY month DESC, series;

