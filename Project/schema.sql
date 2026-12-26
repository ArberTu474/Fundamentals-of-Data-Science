CREATE TABLE wines (
    fixed_acidity REAL NOT NULL,
    volatile_acidity REAL NOT NULL,
    citric_acid REAL NOT NULL,
    residual_sugar REAL NOT NULL,
    chlorides REAL NOT NULL,
    free_sulfur_dioxide REAL NOT NULL,
    total_sulfur_dioxide REAL NOT NULL,
    density REAL NOT NULL,
    ph REAL NOT NULL,
    sulphates REAL NOT NULL,
    alcohol REAL NOT NULL,
    quality INTEGER NOT NULL CHECK (quality BETWEEN 0 AND 10),
    wine_type TEXT NOT NULL CHECK (wine_type IN ('red', 'white')),
    quality_band TEXT NOT NULL CHECK (quality_band IN ('Low', 'Medium', 'High'))
) STRICT;

CREATE TABLE quality_bands (
    quality_band TEXT PRIMARY KEY,
    min_quality INTEGER NOT NULL,
    max_quality INTEGER NOT NULL,
    description TEXT NOT NULL,
    CHECK (min_quality <= max_quality)
) STRICT;

INSERT INTO quality_bands
    (quality_band, min_quality, max_quality, description)
VALUES
    ('Low', 0, 4, 'Lower-rated wines'),
    ('Medium', 5, 6, 'Medium-rated wines'),
    ('High', 7, 10, 'Higher-rated wines');
