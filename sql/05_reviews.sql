DROP TABLE IF EXISTS order_reviews;
CREATE TABLE order_reviews (
  review_id               VARCHAR(32),
  order_id                VARCHAR(32),
  review_score            TINYINT,
  review_creation_date    VARCHAR(19),
  review_answer_timestamp VARCHAR(19)
);
LOAD DATA LOCAL INFILE 'data/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(review_id, order_id, review_score, @skip1, @skip2, review_creation_date, @answer)
SET review_answer_timestamp = TRIM(TRAILING '\r' FROM @answer);
