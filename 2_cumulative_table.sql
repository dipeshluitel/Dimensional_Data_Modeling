INSERT INTO actors
WITH yesterday AS(
	SELECT * FROM actors
	WHERE year = 1969
),
 today AS(
	SELECT * FROM actor_films
	WHERE year = 1970 
 )

SELECT 
	COALESCE(t.actor,y.actor) AS actor_name,
	COALESCE(t.actorid,y.actorid) AS actor_id,
	COALESCE (t.year,y.year) AS year,
	CASE WHEN y.films is NULL
		THEN ARRAY[ROW(
			t.film,
			t.votes,
			t.rating,
			t.filmid
			
		)::films]
	WHEN t.filmid IS NOT NULL THEN y.films || ARRAY[ROW(
			t.film,
			t.votes,
			t.rating,
			t.filmid
			
		)::films]
		ELSE y.films
		END AS films,
		CASE
			WHEN t.filmid IS NOT NULL THEN	
				CASE WHEN t.rating > 8 THEN 'star'
					WHEN t.rating > 7 AND t.rating <= 8 THEN 'good'
					WHEN t.rating > 6 AND t.rating <= 7 THEN 'average'
						ELSE 'bad'
				END::quality_class
				ELSE y.quality_class
			END AS quality_class,
		CASE
			WHEN t.filmid IS NOT NULL THEN TRUE
				ELSE FALSE
		END AS is_active
		FROM today t FULL OUTER JOIN yesterday y
			ON t.actorid = y.actorid
		