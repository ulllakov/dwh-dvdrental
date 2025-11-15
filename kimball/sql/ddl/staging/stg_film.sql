create table staging.film (
	film_id int4 NOT NULL,
	title varchar(255) NOT NULL,
	description text NULL,
	release_year int4 NULL,
	language_id int2 NOT NULL,
	rental_duration int2 NOT NULL,
	rental_rate numeric(4, 2) NOT NULL,
	length int2 NULL,
	replacement_cost numeric(5, 2) NOT NULL,
	rating varchar(10) NULL,
	special_features _text NULL,
	fulltext tsvector NOT NULL
);
