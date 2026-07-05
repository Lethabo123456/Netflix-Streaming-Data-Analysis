-- -- Split every genre
SELECT
    TRIM(
        SUBSTRING_INDEX(
            SUBSTRING_INDEX(listed_in, ',', numbers.n),
            ',',
            -1
        )
    ) AS genre,
    COUNT(*) AS total_titles
FROM netflix
JOIN numbers
ON numbers.n <=
    LENGTH(listed_in)
    - LENGTH(REPLACE(listed_in, ',', ''))
    + 1
GROUP BY genre
ORDER BY total_titles DESC;

-- Individual Actors
SELECT
    TRIM(
        SUBSTRING_INDEX(
            SUBSTRING_INDEX(`cast`, ',', numbers.n),
            ',',
            -1
        )
    ) AS actor,
    COUNT(*) AS appearances
FROM netflix
JOIN numbers
ON numbers.n <=
    LENGTH(`cast`)
    - LENGTH(REPLACE(`cast`, ',', ''))
    + 1
WHERE `cast` <> 'Unknown'
GROUP BY actor
ORDER BY appearances DESC
LIMIT 20;

-- Countries (Split Multiple Countries)
SELECT
    TRIM(BOTH ' ' FROM
        SUBSTRING_INDEX(
            SUBSTRING_INDEX(country, ',', numbers.n),
            ',',
            -1
        )
    ) AS country_name,
    COUNT(*) AS total_titles
FROM netflix
JOIN numbers
ON numbers.n <=
    LENGTH(country) - LENGTH(REPLACE(country, ',', '')) + 1
WHERE country <> 'Unknown'
GROUP BY country_name
ORDER BY total_titles DESC
LIMIT 15;

-- Director Statistics
SELECT
    director,
    COUNT(*) AS titles,
    SUM(type='Movie') AS movies,
    SUM(type='TV Show') AS tv_shows
FROM netflix
WHERE director <> 'Unknown'
GROUP BY director
ORDER BY titles DESC
LIMIT 15;

-- Average Movie Length
SELECT
    ROUND(
        AVG(
            CAST(REPLACE(duration,' min','') AS UNSIGNED)
        ),
        1
    ) AS average_movie_minutes
FROM netflix
WHERE type='Movie';

-- Average TV Seasons
SELECT
    ROUND(
        AVG(
            CAST(
                REPLACE(
                    REPLACE(duration,' Seasons',''),
                    ' Season',''
                ) AS UNSIGNED
            )
        ),
        2
    ) AS average_seasons
FROM netflix
WHERE type='TV Show';


-- Netflix Growth by Year
SELECT
    release_year,
    COUNT(*) AS titles
FROM netflix
GROUP BY release_year
ORDER BY release_year;