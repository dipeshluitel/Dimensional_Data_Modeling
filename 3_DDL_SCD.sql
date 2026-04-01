CREATE TABLE actors_history_scd(
	actorid TEXT,
	actor TEXT,
	current_year INTEGER,
	start_date INTEGER,
	end_date INTEGER,
	quality_class quality_class,
	is_active BOOLEAN,
	PRIMARY KEY(actorid,start_date)
	
)