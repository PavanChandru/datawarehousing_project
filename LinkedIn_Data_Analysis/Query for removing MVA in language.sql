
-- cleaning and storing it in a new table

CREATE TABLE flattened_languages AS
WITH cleaned_data AS (
    SELECT 
        p_id,
        REGEXP_REPLACE(uncleaned_langauge, '\\[|\\]', '') AS cleaned_language
    FROM 
        lang
),
split_data AS (
    SELECT 
        p_id,
        SUBSTRING_INDEX(SUBSTRING_INDEX(cleaned_language, ',', 1), ',', -1) AS lang1,
        NULLIF(SUBSTRING_INDEX(SUBSTRING_INDEX(cleaned_language, ',', 2), ',', -1), '') AS lang2,
        NULLIF(SUBSTRING_INDEX(SUBSTRING_INDEX(cleaned_language, ',', 3), ',', -1), '') AS lang3,
        NULLIF(SUBSTRING_INDEX(SUBSTRING_INDEX(cleaned_language, ',', 4), ',', -1), '') AS lang4
    FROM 
        cleaned_data
)
SELECT 
    p_id, 
    TRIM(BOTH '"' FROM lang1) AS LANGUAGE
FROM 
    split_data
WHERE lang1 IS NOT NULL
UNION ALL
SELECT 
    p_id, 
    TRIM(BOTH '"' FROM lang2) AS LANGUAGE
FROM 
    split_data
WHERE lang2 IS NOT NULL
UNION ALL
SELECT 
    p_id, 
    TRIM(BOTH '"' FROM lang3) AS LANGUAGE
FROM 
    split_data
WHERE lang3 IS NOT NULL
UNION ALL
SELECT 
    p_id, 
    TRIM(BOTH '"' FROM lang4) AS LANGUAGE
FROM 
    split_data
WHERE lang4 IS NOT NULL;
SELECT * FROM flattened_languages;


SHOW TABLES;

SELECT * FROM lang;