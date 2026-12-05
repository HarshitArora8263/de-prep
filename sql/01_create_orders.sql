CREATE TABLE orders (
  order_id                      VARCHAR(32) PRIMARY KEY,
  customer_id                   VARCHAR(32),
  order_status                  VARCHAR(20),
  order_purchase_timestamp      VARCHAR(19),
  order_approved_at             VARCHAR(19),
  order_delivered_carrier_date  VARCHAR(19),
  order_delivered_customer_date VARCHAR(19),
  order_estimated_delivery_date VARCHAR(19)
);
