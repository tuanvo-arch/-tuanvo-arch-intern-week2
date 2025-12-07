-- 1. Data Schema
CREATE TABLE dim_place(
	place_sk SERIAL PRIMARY KEY,
	place_id VARCHAR(20) UNIQUE NOT NULL,
	name VARCHAR(100) NOT NULL,
	type VARCHAR(50),
	city VARCHAR(50),
	state VARCHAR(50),
	latitude NUMERIC(10,6),
	longitude NUMERIC(10,6)
);

CREATE TABLE fact_reviews(
	review_id BIGSERIAL PRIMARY KEY,
	place_sk INT NOT NULL,
	user_id VARCHAR(50) NOT NULL,
	stars INT NOT NULL CHECK (stars BETWEEN 1 AND 5),
	review_date DATE NOT NULL,
	review_text TEXT,
	CONSTRAINT fk_place FOREIGN KEY (place_sk) REFERENCES dim_place(place_sk) ON DELETE RESTRICT
);
