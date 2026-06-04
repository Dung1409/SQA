INSERT INTO oc_product SET model='TEST-001', sku='TEST-001', price=100000, quantity=50, minimum=1, subtract=1, stock_status_id=7, status=1, date_added=NOW(), date_modified=NOW();
INSERT INTO oc_product_description SET product_id=LAST_INSERT_ID(), language_id=1, name='Test Product Automation', meta_title='Test Product', description='Test desc';
INSERT INTO oc_product_to_store SET product_id=(SELECT product_id FROM oc_product ORDER BY product_id DESC LIMIT 1), store_id=0;

INSERT INTO oc_product SET model='PHONE-001', sku='PHONE-001', price=50000, quantity=30, minimum=1, subtract=1, stock_status_id=7, status=1, date_added=NOW(), date_modified=NOW();
INSERT INTO oc_product_description SET product_id=LAST_INSERT_ID(), language_id=1, name='iPhone Test', meta_title='iPhone', description='Phone desc';
INSERT INTO oc_product_to_store SET product_id=(SELECT product_id FROM oc_product ORDER BY product_id DESC LIMIT 1), store_id=0;

INSERT INTO oc_category SET parent_id=0, sort_order=0, status=1;
INSERT INTO oc_category_description SET category_id=LAST_INSERT_ID(), language_id=1, name='Test Category', meta_title='Test Category', description='Cat desc';
INSERT INTO oc_category_to_store SET category_id=(SELECT category_id FROM oc_category ORDER BY category_id DESC LIMIT 1), store_id=0;
INSERT INTO oc_product_to_category SET product_id=(SELECT product_id FROM oc_product WHERE model='TEST-001'), category_id=(SELECT category_id FROM oc_category ORDER BY category_id DESC LIMIT 1);
INSERT INTO oc_product_to_category SET product_id=(SELECT product_id FROM oc_product WHERE model='PHONE-001'), category_id=(SELECT category_id FROM oc_category ORDER BY category_id DESC LIMIT 1);

INSERT INTO oc_customer SET customer_group_id=1, store_id=0, firstname='Nguyen', lastname='Van Test', email='testcustomer@example.com', telephone='0909123456', password=MD5('Test1234'), ip='172.18.0.1', status=1, date_added=NOW();
INSERT INTO oc_address SET customer_id=LAST_INSERT_ID(), firstname='Nguyen', lastname='Van Test', address_1='123 Test Street', city='Ho Chi Minh', postcode='700000', country_id=230, zone_id=3543, custom_field='', default=1;
UPDATE oc_customer SET address_id=(SELECT address_id FROM oc_address ORDER BY address_id DESC LIMIT 1) WHERE email='testcustomer@example.com';

INSERT INTO oc_order SET store_id=0, store_name='OpenCart', store_url='http://localhost/', customer_id=(SELECT customer_id FROM oc_customer WHERE email='testcustomer@example.com'), customer_group_id=1, firstname='Nguyen', lastname='Van Test', email='testcustomer@example.com', telephone='0909123456', payment_firstname='Nguyen', payment_lastname='Van Test', payment_address_1='123 Test Street', payment_city='Ho Chi Minh', payment_postcode='700000', payment_country_id=230, payment_zone_id=3543, payment_method='Cash On Delivery', payment_code='cod', shipping_firstname='Nguyen', shipping_lastname='Van Test', shipping_address_1='123 Test Street', shipping_city='Ho Chi Minh', shipping_postcode='700000', shipping_country_id=230, shipping_zone_id=3543, shipping_method='Free Shipping', shipping_code='free', total=100000, order_status_id=1, language_id=1, currency_code='USD', currency_value=1, ip='172.18.0.1', date_added=NOW(), date_modified=NOW();
INSERT INTO oc_order_product SET order_id=LAST_INSERT_ID(), product_id=(SELECT product_id FROM oc_product WHERE model='TEST-001'), name='Test Product Automation', model='TEST-001', quantity=1, price=100000, total=100000, tax=0, reward=0;
INSERT INTO oc_order_history SET order_id=(SELECT order_id FROM oc_order ORDER BY order_id DESC LIMIT 1), order_status_id=1, notify=0, comment='Order created', date_added=NOW();

INSERT INTO oc_coupon SET code='TESTCOUPON', type='F', discount=10, logged=0, shipping=0, total=0, date_start='2026-01-01', date_end='2026-12-31', uses_total=100, uses_customer=1, status=1, date_added=NOW();

SELECT 'PRODUCTS:' as info;
SELECT product_id, model, price, quantity, status FROM oc_product ORDER BY product_id DESC LIMIT 5;
SELECT 'CATEGORIES:' as info;
SELECT category_id, parent_id, status FROM oc_category ORDER BY category_id DESC LIMIT 3;
SELECT 'CUSTOMERS:' as info;
SELECT customer_id, firstname, email, status FROM oc_customer ORDER BY customer_id DESC LIMIT 3;
SELECT 'ORDERS:' as info;
SELECT order_id, customer_id, total, order_status_id FROM oc_order ORDER BY order_id DESC LIMIT 3;
