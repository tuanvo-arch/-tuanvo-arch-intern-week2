INSERT INTO dim_place (place_id, name, type, city, state, latitude, longitude)
SELECT 
    'P' || gs,
    'Place ' || gs,
    (ARRAY['Restaurant','Cafe','Shop','Mall','Bar'])[floor(random()*5)+1],
    (ARRAY['HCMC','Hanoi','Danang','Hue'])[floor(random()*4)+1],
    'VN',
    10 + random(),
    106 + random()
FROM generate_series(1, 500) gs;

INSERT INTO fact_reviews (place_sk, user_id, stars, review_date, review_text)
SELECT
    floor(random() * 500 + 1),
    'U' || floor(random() * 20000 + 1),
    floor(random() * 5 + 1),
    date '2020-01-01' + (random() * 1500)::int,
    md5(random()::text)
FROM generate_series(1, 100000);

SELECT * FROM fact_reviews WHERE user_id = 'U4686';

SELECT * FROM dim_place LIMIT 100;