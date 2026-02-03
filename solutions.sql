CREATE OR REPLACE VIEW view_country_stats AS
SELECT
    c.name AS country_name
    con.name AS continent
    c.area_km2,
    p.year,
    p.population,

    ROUND(p.population / c.area_km, 2) AS population_density
    FROM countries c
    JOIN continents con ON c.continents_id = con.continents_id
    LEFT JOIN population_records p ON c.cca3 = p.country_cca3;
