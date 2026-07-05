-- Movie vs TV Show Ratio
SELECT
    type,
    COUNT(*) AS total_titles,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM netflix), 2) AS percentage
FROM netflix
GROUP BY type
ORDER BY total_titles DESC;

-- Top 10 Genres
SELECT
    listed_in,
    COUNT(*) AS total
FROM netflix
GROUP BY listed_in
ORDER BY total DESC
LIMIT 10;

-- Top 10 Countries
SELECT
    country,
    COUNT(*) AS total_titles
FROM netflix
WHERE country <> 'Unknown'
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- Content Added Over Time
SELECT
    RIGHT(date_added,4) AS year_added,
    COUNT(*) AS titles_added
FROM netflix
WHERE date_added <> 'Unknown'
GROUP BY RIGHT(date_added,4)
ORDER BY year_added;

-- Content Released by Year
SELECT
    release_year,
    COUNT(*) AS titles_released
FROM netflix
GROUP BY release_year
ORDER BY release_year;

-- Most Common Ratings
SELECT
    rating,
    COUNT(*) AS total
FROM netflix
GROUP BY rating
ORDER BY total DESC;

-- Longest Movies
SELECT
    title,
    duration
FROM netflix
WHERE type = 'Movie'
ORDER BY
    CAST(REPLACE(duration,' min','') AS UNSIGNED) DESC
LIMIT 10;

-- TV Shows With the Most Seasons
SELECT
    title,
    duration
FROM netflix
WHERE type = 'TV Show'
ORDER BY
    CAST(REPLACE(REPLACE(duration,' Seasons',''),' Season','') AS UNSIGNED) DESC
LIMIT 10;

-- Most Prolific Directors
SELECT
    director,
    COUNT(*) AS total_titles
FROM netflix
WHERE director <> 'Unknown'
GROUP BY director
ORDER BY total_titles DESC
LIMIT 10;

-- Top Cast Members
SELECT
    `cast`,
    COUNT(*) AS appearances
FROM netflix
WHERE `cast` <> 'Unknown'
GROUP BY `cast`
ORDER BY appearances DESC
LIMIT 10;