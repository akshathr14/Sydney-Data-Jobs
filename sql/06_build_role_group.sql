DROP TABLE IF EXISTS dim_role_group;

CREATE TABLE dim_role_group (
    occ_code   text PRIMARY KEY REFERENCES dim_occupation (occ_code),
    role_group text
);

INSERT INTO dim_role_group (occ_code, role_group) VALUES
    ('2613', 'Software'),
    ('2612', 'Software'),
    ('2611', 'Analysis and data'),
    ('2247', 'Analysis and data'),
    ('2241', 'Analysis and data'),
    ('2621', 'IT infrastructure'),
    ('2631', 'IT infrastructure'),
    ('2632', 'IT infrastructure'),
    ('2633', 'IT infrastructure');