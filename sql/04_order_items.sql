DROP TABLE IF EXISTS order_items;
CREATE TABLE order_items (
  order_id            VARCHAR(32),
  order_item_id       INT,
  product_id          VARCHAR(32),
  seller_id           VARCHAR(32),
  shipping_limit_date VARCHAR(19),
  price               DECIMAL(10,2),
  freight_value       DECIMAL(10,2),
  PRIMARY KEY (order_id, order_item_id)
);
LOAD DATA LOCAL INFILE 'data/olist_order_items_dataset.csv'
INTO TABLE order_items
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, order_item_id, product_id, seller_id, shipping_limit_date, @price, @freight)
SET price = NULLIF(@price, ''),
    freight_value = NULLIF(TRIM(TRAILING '\r' FROM @freight), '');
