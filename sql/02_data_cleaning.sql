SELECT
    SUM(CASE WHEN show_id IS NULL OR show_id = '' THEN 1 ELSE 0 END) AS show_id_nulls,
    SUM(CASE WHEN type IS NULL OR type = '' THEN 1 ELSE 0 END) AS type_nulls,
    SUM(CASE WHEN title IS NULL OR title = '' THEN 1 ELSE 0 END) AS title_nulls,
    SUM(CASE WHEN director IS NULL OR director = '' THEN 1 ELSE 0 END) AS director_nulls,
    SUM(CASE WHEN `cast` IS NULL OR `cast` = '' THEN 1 ELSE 0 END) AS cast_nulls,
    SUM(CASE WHEN country IS NULL OR country = '' THEN 1 ELSE 0 END) AS country_nulls,
    SUM(CASE WHEN date_added IS NULL OR date_added = '' THEN 1 ELSE 0 END) AS date_added_nulls,
    SUM(CASE WHEN release_year IS NULL THEN 1 ELSE 0 END) AS release_year_nulls,
    SUM(CASE WHEN rating IS NULL OR rating = '' THEN 1 ELSE 0 END) AS rating_nulls,
    SUM(CASE WHEN duration IS NULL OR duration = '' THEN 1 ELSE 0 END) AS duration_nulls,
    SUM(CASE WHEN listed_in IS NULL OR listed_in = '' THEN 1 ELSE 0 END) AS listed_in_nulls,
    SUM(CASE WHEN description IS NULL OR description = '' THEN 1 ELSE 0 END) AS description_nulls
FROM netflix;


UPDATE netflix
SET
    director = IF(director = '' OR director IS NULL, 'Unknown', director),
    `cast` = IF(`cast` = '' OR `cast` IS NULL, 'Unknown', `cast`),
    country = IF(country = '' OR country IS NULL, 'Unknown', country),
    date_added = IF(date_added = '' OR date_added IS NULL, 'Unknown', date_added),
    rating = IF(rating = '' OR rating IS NULL, 'Unknown', rating),
    duration = IF(duration = '' OR duration IS NULL, 'Unknown', duration);
    

SELECT
    show_id,
    COUNT(*) AS duplicate_count
FROM netflix
GROUP BY show_id
HAVING COUNT(*) > 1;