SELECT *
FROM wines
WHERE wine_type = 'red';

-- Retrieve high-quality wines with at least 11% alcohol

SELECT wine_type, quality, alcohol, volatile_acidity
FROM wines
WHERE quality >= 7 AND alcohol >= 11
ORDER BY quality DESC, alcohol DESC;

-- Retrieve the 10 highest-rated wines

SELECT wine_type, quality, alcohol, chlorides
FROM wines
ORDER BY quality DESC, alcohol DESC
LIMIT 10;

-- Retrieve low-quality wines

SELECT wine_type, quality, volatile_acidity, alcohol
FROM wines
WHERE quality_band = 'Low'
ORDER BY volatile_acidity DESC;

--===========================================================================--
-------------------------- Wine Quality Distribution --------------------------
--===========================================================================--

-- Quality score distribution

SELECT
    quality,
    COUNT(*) AS wine_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM wines), 2) AS percentage
FROM wines
GROUP BY quality
ORDER BY quality;

-- Quality band distribution

SELECT
    quality_band,
    COUNT(*) AS wine_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM wines), 2) AS percentage
FROM wines
GROUP BY quality_band
ORDER BY MIN(quality);

--===========================================================================--
---------------------- Chemical Properties by Wine Type -----------------------
--===========================================================================--

SELECT
    wine_type,
    COUNT(*) AS wine_count,
    ROUND(AVG(fixed_acidity), 4) AS avg_fixed_acidity,
    ROUND(AVG(volatile_acidity), 4) AS avg_volatile_acidity,
    ROUND(AVG(citric_acid), 4) AS avg_citric_acid,
    ROUND(AVG(residual_sugar), 4) AS avg_residual_sugar,
    ROUND(AVG(chlorides), 4) AS avg_chlorides,
    ROUND(AVG(free_sulfur_dioxide), 4) AS avg_free_so2,
    ROUND(AVG(total_sulfur_dioxide), 4) AS avg_total_so2,
    ROUND(AVG(density), 4) AS avg_density,
    ROUND(AVG(ph), 4) AS avg_ph,
    ROUND(AVG(sulphates), 4) AS avg_sulphates,
    ROUND(AVG(alcohol), 4) AS avg_alcohol,
    ROUND(AVG(quality), 4) AS avg_quality
FROM wines
GROUP BY wine_type
ORDER BY wine_type;

--===========================================================================--
--------------------- Chemical Properties by Quality Score --------------------
--===========================================================================--

SELECT
    quality,
    COUNT(*) AS wine_count,
    ROUND(AVG(fixed_acidity), 4) AS avg_fixed_acidity,
    ROUND(AVG(volatile_acidity), 4) AS avg_volatile_acidity,
    ROUND(AVG(citric_acid), 4) AS avg_citric_acid,
    ROUND(AVG(residual_sugar), 4) AS avg_residual_sugar,
    ROUND(AVG(chlorides), 4) AS avg_chlorides,
    ROUND(AVG(free_sulfur_dioxide), 4) AS avg_free_so2,
    ROUND(AVG(total_sulfur_dioxide), 4) AS avg_total_so2,
    ROUND(AVG(density), 4) AS avg_density,
    ROUND(AVG(ph), 4) AS avg_ph,
    ROUND(AVG(sulphates), 4) AS avg_sulphates,
    ROUND(AVG(alcohol), 4) AS avg_alcohol
FROM wines
GROUP BY quality
ORDER BY quality;

--===========================================================================--
--------------- Chemical Properties by Quality Band Using JOIN ----------------
--===========================================================================--

SELECT
    qb.quality_band,
    qb.description,
    COUNT(*) AS wine_count,
    ROUND(AVG(w.fixed_acidity), 4) AS avg_fixed_acidity,
    ROUND(AVG(w.volatile_acidity), 4) AS avg_volatile_acidity,
    ROUND(AVG(w.citric_acid), 4) AS avg_citric_acid,
    ROUND(AVG(w.residual_sugar), 4) AS avg_residual_sugar,
    ROUND(AVG(w.chlorides), 4) AS avg_chlorides,
    ROUND(AVG(w.free_sulfur_dioxide), 4) AS avg_free_so2,
    ROUND(AVG(w.total_sulfur_dioxide), 4) AS avg_total_so2,
    ROUND(AVG(w.density), 4) AS avg_density,
    ROUND(AVG(w.ph), 4) AS avg_ph,
    ROUND(AVG(w.sulphates), 4) AS avg_sulphates,
    ROUND(AVG(w.alcohol), 4) AS avg_alcohol
FROM wines AS w
INNER JOIN quality_bands AS qb
    ON w.quality BETWEEN qb.min_quality AND qb.max_quality
GROUP BY qb.quality_band, qb.description, qb.min_quality
ORDER BY qb.min_quality;