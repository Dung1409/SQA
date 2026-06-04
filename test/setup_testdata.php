<?php
$db = new mysqli('mysql', 'root', 'opencart', 'opencart', 3306);
if ($db->connect_error) {
    echo "Connect error: " . $db->connect_error . "\n";
    exit(1);
}

echo "=== CREATING TEST DATA ===\n\n";

// 1. Create product
$db->query("INSERT INTO oc_product SET model = 'TEST-001', sku = 'TEST-001', price = 100000, quantity = 50, minimum = 1, subtract = 1, stock_status_id = 7, status = 1, date_added = NOW(), date_modified = NOW()");
$pid = $db->insert_id;
$db->query("INSERT INTO oc_product_description SET product_id = $pid, language_id = 1, name = 'Test Product Automation', meta_title = 'Test Product Automation', description = 'Test product for automation testing'");
$db->query("INSERT INTO oc_product_to_store SET product_id = $pid, store_id = 0");
echo "Product created: ID=$pid\n";

// 2. Create second product
$db->query("INSERT INTO oc_product SET model = 'PHONE-001', sku = 'PHONE-001', price = 50000, quantity = 30, minimum = 1, subtract = 1, stock_status_id = 7, status = 1, date_added = NOW(), date_modified = NOW()");
$pid2 = $db->insert_id;
$db->query("INSERT INTO oc_product_description SET product_id = $pid2, language_id = 1, name = 'iPhone Test', meta_title = 'iPhone Test', description = 'Test phone'");
$db->query("INSERT INTO oc_product_to_store SET product_id = $pid2, store_id = 0");
echo "Product 2 created: ID=$pid2\n";

// 3. Create category
$db->query("INSERT INTO oc_category SET parent_id = 0, top = 1, `column` = 1, sort_order = 0, status = 1, date_added = NOW(), date_modified = NOW()");
$cid = $db->insert_id;
$db->query("INSERT INTO oc_category_description SET category_id = $cid, language_id = 1, name = 'Test Category', meta_title = 'Test Category', description = 'Test category description'");
$db->query("INSERT INTO oc_category_to_store SET category_id = $cid, store_id = 0");
$db->query("INSERT INTO oc_product_to_category SET product_id = $pid, category_id = $cid");
$db->query("INSERT INTO oc_product_to_category SET product_id = $pid2, category_id = $cid");
echo "Category created: ID=$cid\n";

// 4. Create customer (password = Test1234)
$pass = md5('Test1234');
$db->query("INSERT INTO oc_customer SET customer_group_id = 1, firstname = 'Nguyen', lastname = 'Van Test', email = 'testcustomer@example.com', telephone = '0909123456', password = '$pass', custom_field = '', ip = '172.18.0.1', status = 1, approved = 1, newsletter = 0, safe = 0, date_added = NOW()");
$cust_id = $db->insert_id;
echo "Customer created: ID=$cust_id\n";

// 5. Create customer address
$db->query("INSERT INTO oc_address SET customer_id = $cust_id, firstname = 'Nguyen', lastname = 'Van Test', company = '', address_1 = '123 Test Street', address_2 = '', city = 'Ho Chi Minh', postcode = '700000', country_id = 230, zone_id = 3543, custom_field = '', default = 1");
$addr_id = $db->insert_id;
$db->query("UPDATE oc_customer SET address_id = $addr_id WHERE customer_id = $cust_id");
echo "Address created: ID=$addr_id\n";

// 6. Create shipping/payment methods in settings (ensure they exist)
$db->query("INSERT IGNORE INTO oc_extension SET type = 'payment', code = 'cod'");
$db->query("INSERT IGNORE INTO oc_extension SET type = 'shipping', code = 'free'");

// 7. Create an order for testing
$db->query("INSERT INTO oc_order SET invoice_no = 0, order_prefix = 'INV-', store_id = 0, store_name = 'OpenCart', store_url = 'http://localhost/', customer_id = $cust_id, customer_group_id = 1, firstname = 'Nguyen', lastname = 'Van Test', email = 'testcustomer@example.com', telephone = '0909123456', payment_firstname = 'Nguyen', payment_lastname = 'Van Test', payment_address_1 = '123 Test Street', payment_city = 'Ho Chi Minh', payment_postcode = '700000', payment_country_id = 230, payment_zone_id = 3543, payment_method = 'Cash On Delivery', payment_code = 'cod', shipping_firstname = 'Nguyen', shipping_lastname = 'Van Test', shipping_address_1 = '123 Test Street', shipping_city = 'Ho Chi Minh', shipping_postcode = '700000', shipping_country_id = 230, shipping_zone_id = 3543, shipping_method = 'Free Shipping', shipping_code = 'free', total = 100000, order_status_id = 1, language_id = 1, currency_code = 'USD', currency_value = 1, ip = '172.18.0.1', date_added = NOW(), date_modified = NOW()");
$order_id = $db->insert_id;
echo "Order created: ID=$order_id\n";

// 8. Create order product
$db->query("INSERT INTO oc_order_product SET order_id = $order_id, product_id = $pid, name = 'Test Product Automation', model = 'TEST-001', quantity = 1, price = 100000, total = 100000, tax = 0, reward = 0");
echo "Order product added\n";

// 9. Create order history
$db->query("INSERT INTO oc_order_history SET order_id = $order_id, order_status_id = 1, notify = 0, comment = 'Order created', date_added = NOW()");
echo "Order history added\n";

// 10. Create a coupon for testing
$db->query("INSERT INTO oc_coupon SET code = 'TESTCOUPON', type = 'F', discount = 10, logged = 0, shipping = 0, total = 0, date_start = '2026-01-01', date_end = '2026-12-31', uses_total = 100, uses_customer = 1, status = 1, date_added = NOW()");
$coupon_id = $db->insert_id;
echo "Coupon created: ID=$coupon_id, code=TESTCOUPON\n";

echo "\n=== SUMMARY ===\n";
echo "Product 1 ID: $pid (Test Product Automation, TEST-001, Price: 100000, Qty: 50)\n";
echo "Product 2 ID: $pid2 (iPhone Test, PHONE-001, Price: 50000, Qty: 30)\n";
echo "Category ID: $cid (Test Category)\n";
echo "Customer ID: $cust_id (testcustomer@example.com)\n";
echo "Address ID: $addr_id\n";
echo "Order ID: $order_id (Status: Pending)\n";
echo "Coupon ID: $coupon_id (TESTCOUPON)\n";
