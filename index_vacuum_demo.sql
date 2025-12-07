-- no index: 2427.02
-- INDEX: 2425.25
-- 2544.64
-- index: 2460.36

CREATE INDEX idx_type_city ON dim_place(type, city);
CREATE INDEX idx_dim_place_sk ON dim_place(place_sk);
CREATE INDEX ids_dim_place_id ON dim_place(place_id);
CREATE INDEX idx_fact_place_sk ON fact_reviews(place_sk);
CREATE INDEX idx_fact_review_date ON fact_reviews(review_date);

DROP INDEX idx_type_city;

EXPLAIN ANALYZE SELECT d.type AS location_type, COUNT(f.review_id) AS review_count
FROM fact_reviews f
JOIN dim_place d ON f.place_sk = d.place_sk
WHERE d.type = 'Cafe'
GROUP BY d.type;


EXPLAIN ANALYZE SELECT d.name FROM fact_reviews f
JOIN dim_place d ON f.place_sk = d.place_sk
WHERE d.place_sk = 123 AND f.user_id = 'U10929'
GROUP BY d.name;

-- no index: 6064.47
-- index idx_fact_review_date: 64.25
EXPLAIN ANALYZE SELECT * FROM fact_reviews
ORDER BY review_date DESC
LIMIT 1000;

-- NO INDEX: 3169.12
-- INDEX: 

EXPLAIN ANALYZE SELECT d.type, COUNT(f.review_id) AS total_reviews, ROUND(AVG(f.stars), 2) AS avg_rating FROM fact_reviews f
JOIN dim_place d ON f.place_sk = d.place_sk
GROUP BY d.type
ORDER BY total_reviews DESC;

-- Tìm top 5 thành phố có điểm đánh giá trung bình cao nhất
-- no index: 3169.09
CREATE INDEX idx_dim_city ON dim_place(city);
EXPLAIN ANALYZE SELECT d.city, ROUND(AVG(f.stars), 2) AS avg_rating, COUNT(*) AS total_review 
FROM fact_reviews f
JOIN dim_place d ON f.place_sk = d.place_sk
GROUP BY d.city
ORDER BY avg_rating DESC LIMIT 5;

EXPLAIN ANALYZE SELECT p.name, r.stars
FROM fact_reviews r
JOIN dim_place p 
    ON r.place_sk = p.place_sk
WHERE r.place_sk = 215;

-----
-- no index: 2415.11
-- index: 2414.85
EXPLAIN ANALYZE SELECT f.* FROM fact_reviews f
JOIN dim_place d ON f.place_sk = d.place_sk 
WHERE d.type = 'Cafe';

-----
CREATE INDEX idx_dim_city ON dim_place(city);
-- no index: 2415.34
-- index:
EXPLAIN ANALYZE SELECT d.name, f.stars FROM fact_reviews f
JOIN dim_place d ON f.place_sk = d.place_sk
WHERE d.city = 'HCMC'

VACUUM ANALYZE fact_reviews;

SELECT relname, last_vacuum, last_autovacuum, last_analyze, last_autoanalyze 
FROM pg_stat_user_tables 
WHERE relname = 'fact_reviews';


SELECT 
    attname AS column_name,      -- Tên cột
    null_frac,                   -- Tỷ lệ giá trị NULL (0.0 đến 1.0)
    n_distinct,                  -- Số lượng giá trị duy nhất ước tính
    most_common_vals,            -- Những giá trị xuất hiện nhiều nhất (Top trends)
    most_common_freqs            -- Tần suất xuất hiện của các giá trị trên
FROM 
    pg_stats 
WHERE 
    tablename = 'fact_reviews';