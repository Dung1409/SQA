# KẾT QUẢ KIỂM THỬ OPENCART 4.1.0.3 - CHI TIẾT

**Format:** Request Data → Expected Response vs Actual Response → Pass/Fail


## Module 1: Product & Category

### P-01: Add valid product

| | Nội dung |
|---|---|
| **Request** | `POST product.save | name=Test Product, model=TEST-001, price=100000, qty=50` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200` \| Msg: <b>Warning</b>: Undefined array key "product_seo_url" in <b>/var/www/html/admin/controller/catalog/product.php</b> on line <b>1244</b><b>Warning</b>: Undefined array key "width" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>59</b><b>Warning</b>: Undefined array key "height" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>59</b><b>Warning</b>: Undefined array key "image" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>63</b><b>Warning</b> |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### P-02: Empty product name

| | Nội dung |
|---|---|
| **Request** | `POST product.save | name=<empty>, model=TEST-002` |
| **Expected** | Status: `200` \| Msg: Product Name must be greater than 1 |
| **Actual** | Status: `200` \| Msg: <b>Warning</b>: Undefined array key "product_seo_url" in <b>/var/www/html/admin/controller/catalog/product.php</b> on line <b>1244</b>{"error":{"name_1":"Product Name must be greater than 1 and less than 255 characters!","warning":"Warning: Please check the form carefully for errors!"}} |
| **Kết quả** | **PASS** (Status + Message match) |


### P-03: Empty model

| | Nội dung |
|---|---|
| **Request** | `POST product.save | name=No Model, model=<empty>` |
| **Expected** | Status: `200` \| Msg: Model must be greater than 1 |
| **Actual** | Status: `200` \| Msg: <b>Warning</b>: Undefined array key "product_seo_url" in <b>/var/www/html/admin/controller/catalog/product.php</b> on line <b>1244</b>{"error":{"model":"Product Model must be greater than 1 and less than 64 characters!","warning":"Warning: Please check the form carefully for errors!"}} |
| **Kết quả** | **PASS** (Status + Message match) |


### P-04: Negative price

| | Nội dung |
|---|---|
| **Request** | `POST product.save | name=Neg Price, model=NEG-P, price=-100` |
| **Expected** | Status: `200` \| Msg: error |
| **Actual** | Status: `200` \| Msg: <b>Warning</b>: Undefined array key "product_seo_url" in <b>/var/www/html/admin/controller/catalog/product.php</b> on line <b>1244</b><b>Warning</b>: Undefined array key "width" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>59</b><b>Warning</b>: Undefined array key "height" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>59</b><b>Warning</b>: Undefined array key "image" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>63</b><b>Warning</b> |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### P-05: Negative quantity

| | Nội dung |
|---|---|
| **Request** | `POST product.save | name=Neg Qty, model=NEG-Q, quantity=-5` |
| **Expected** | Status: `200` \| Msg: error |
| **Actual** | Status: `200` \| Msg: <b>Warning</b>: Undefined array key "product_seo_url" in <b>/var/www/html/admin/controller/catalog/product.php</b> on line <b>1244</b><b>Warning</b>: Undefined array key "width" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>59</b><b>Warning</b>: Undefined array key "height" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>59</b><b>Warning</b>: Undefined array key "image" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>63</b><b>Warning</b> |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### P-06: Upload image

| | Nội dung |
|---|---|
| **Request** | `GET filemanager` |
| **Expected** | Status: `200` \| Msg: filemanager |
| **Actual** | Status: `200
  <div id="filemanager" class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Image Manager</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body"></div>
    </div>
  </div>
  <script type="text/javascript"><!--
  $('#modal-image .modal-body').load('index.php?route=common/filemanager.list&user_token=b484473edb532` \| Msg: <div id="modal-image" class="modal">
  <div id="filemanager" class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Image Manager</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body"></div>
    </div>
  </div>
  <script type="text/javascript"><!--
  $('#modal-image .modal-body').load('index.php?route=common/filemanager.list&user_token=b484473edb532 |
| **Kết quả** | **PASS** (Message match (status different)) |


### P-07: Assign product to category

| | Nội dung |
|---|---|
| **Request** | `POST product.save | product_id=40, category[]=33` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200` \| Msg: <b>Warning</b>: Undefined array key "product_seo_url" in <b>/var/www/html/admin/controller/catalog/product.php</b> on line <b>1244</b><b>Warning</b>: Undefined array key "image" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>242</b><b>Warning</b>: Undefined array key "width" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>242</b><b>Warning</b>: Undefined array key "height" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>242</b><b>Warning< |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### P-08: Search by name

| | Nội dung |
|---|---|
| **Request** | `GET product&filter_name=Test+Product` |
| **Expected** | Status: `200` \| Msg: Test Product |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Products</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet" type=` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Products</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet" type= |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### P-09: Edit product

| | Nội dung |
|---|---|
| **Request** | `POST product.save | product_id=40, price=200000, quantity=100` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200` \| Msg: <b>Warning</b>: Undefined array key "product_seo_url" in <b>/var/www/html/admin/controller/catalog/product.php</b> on line <b>1244</b><b>Warning</b>: Undefined array key "image" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>242</b><b>Warning</b>: Undefined array key "width" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>242</b><b>Warning</b>: Undefined array key "height" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>242</b><b>Warning< |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### P-10: Delete product

| | Nội dung |
|---|---|
| **Request** | `POST product.delete | selected[]=54` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200` \| Msg: {"success":"Success: You have modified products!"} |
| **Kết quả** | **PASS** (Status + Message match) |


### P-11: Product Disabled

| | Nội dung |
|---|---|
| **Request** | `POST product.save | product_id=40, status=0 (disabled)` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200` \| Msg: <b>Warning</b>: Undefined array key "product_seo_url" in <b>/var/www/html/admin/controller/catalog/product.php</b> on line <b>1244</b><b>Warning</b>: Undefined array key "image" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>242</b><b>Warning</b>: Undefined array key "width" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>242</b><b>Warning</b>: Undefined array key "height" in <b>/var/www/html/admin/model/catalog/product.php</b> on line <b>242</b><b>Warning< |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### P-12: Long product name

| | Nội dung |
|---|---|
| **Request** | `POST product.save | name=256 chars` |
| **Expected** | Status: `200` \| Msg: error |
| **Actual** | Status: `200` \| Msg: <b>Warning</b>: Undefined array key "product_seo_url" in <b>/var/www/html/admin/controller/catalog/product.php</b> on line <b>1244</b>{"error":{"name_1":"Product Name must be greater than 1 and less than 255 characters!","warning":"Warning: Please check the form carefully for errors!"}} |
| **Kết quả** | **PASS** (Status + Message match) |


### P-13: Add category

| | Nội dung |
|---|---|
| **Request** | `POST category.save | name=New Cat` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200
File: /var/www/html/system/library/db.php
Line: 64

Backtrace: 0` \| Msg: <b>Warning</b>: Undefined array key "category_seo_url" in <b>/var/www/html/admin/controller/catalog/category.php</b> on line <b>483</b><b>Warning</b>: Undefined array key "meta_description" in <b>/var/www/html/admin/model/catalog/category.php</b> on line <b>544</b>Error: Opencart\System\Library\DB::escape(): Argument #1 ($value) must be of type string, null given, called in /var/www/html/admin/model/catalog/category.php on line 544
File: /var/www/html/system/library/db.php
Line: 64

Backtrace: 0 |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### P-14: Empty category name

| | Nội dung |
|---|---|
| **Request** | `POST category.save | name=<empty>` |
| **Expected** | Status: `200` \| Msg: error |
| **Actual** | Status: `200` \| Msg: <b>Warning</b>: Undefined array key "category_seo_url" in <b>/var/www/html/admin/controller/catalog/category.php</b> on line <b>483</b>{"error":{"name_1":"Category Name must be between 1 and 255 characters!","warning":"Warning: Please check the form carefully for errors!"}} |
| **Kết quả** | **PASS** (Status + Message match) |


### P-24: Search by model

| | Nội dung |
|---|---|
| **Request** | `GET product&filter_model=TEST-001` |
| **Expected** | Status: `200` \| Msg: TEST-001 |
| **Actual** | Status: `200
File: /var/www/html/admin/model/catalog/product.php
Line: 2250

Backtrace: 0
File: /var/www/html/system/engine/loader.php
Line: 343
Class: Opencart\Admin\Model\Catalog\Product
Function: getDiscounts

Backtrace: 1
File: /var/www/html/system/engine/proxy.php
Line: 87
Class: Opencart\System\Engine\Loader
Function: Openca` \| Msg: Error: Opencart\Admin\Model\Catalog\Product::getDiscounts(): Argument #1 ($product_id) must be of type int, null given, called in /var/www/html/system/engine/loader.php on line 343
File: /var/www/html/admin/model/catalog/product.php
Line: 2250

Backtrace: 0
File: /var/www/html/system/engine/loader.php
Line: 343
Class: Opencart\Admin\Model\Catalog\Product
Function: getDiscounts

Backtrace: 1
File: /var/www/html/system/engine/proxy.php
Line: 87
Class: Opencart\System\Engine\Loader
Function: Openca |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### P-25: Filter by status

| | Nội dung |
|---|---|
| **Request** | `GET product&filter_status=1` |
| **Expected** | Status: `200` \| Msg: product |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Products</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet" type=` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Products</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet" type= |
| **Kết quả** | **PASS** (Message match (status different)) |


### P-35: Breadcrumb

| | Nội dung |
|---|---|
| **Request** | `GET product.form` |
| **Expected** | Status: `200` \| Msg: breadcrumb |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Products</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet" type=` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Products</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet" type= |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


## Module 2: Customer Account

### C-01: Register valid account

| | Nội dung |
|---|---|
| **Request** | `POST register.save | email=newuser@test.com, password=Test1234, agree=1` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-02: Invalid email format

| | Nội dung |
|---|---|
| **Request** | `POST register.save | email=abc (invalid)` |
| **Expected** | Status: `200` \| Msg: E-Mail Address does not appear to be valid |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-03: Duplicate email

| | Nội dung |
|---|---|
| **Request** | `POST register.save | email=testcustomer@example.com (already exists)` |
| **Expected** | Status: `200` \| Msg: E-Mail Address is already registered |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-04: Short password

| | Nội dung |
|---|---|
| **Request** | `POST register.save | password=12 (too short)` |
| **Expected** | Status: `200` \| Msg: password |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-05: Password mismatch

| | Nội dung |
|---|---|
| **Request** | `POST register.save | password=Test1234, confirm=xyz (mismatch)` |
| **Expected** | Status: `200` \| Msg: Password confirmation does not match |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-06: Login correct

| | Nội dung |
|---|---|
| **Request** | `POST login.save | email=testcustomer@example.com, password=Test1234` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-07: Wrong password

| | Nội dung |
|---|---|
| **Request** | `POST login.save | email=testcustomer@example.com, password=wrongpass` |
| **Expected** | Status: `200` \| Msg: No match for E-Mail Address and/or Password |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-08: Forgot password

| | Nội dung |
|---|---|
| **Request** | `POST forgotten.save | email=testcustomer@example.com` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-12: Access without login

| | Nội dung |
|---|---|
| **Request** | `GET account/account (no login)` |
| **Expected** | Status: `200` \| Msg: login |
| **Actual** | Status: `302` \| Msg:  |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-13: Logout

| | Nội dung |
|---|---|
| **Request** | `GET account/logout` |
| **Expected** | Status: `200` \| Msg: login |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>Account Logout</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/>
  <link href="catalog/v` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>Account Logout</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/>
  <link href="catalog/v |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-26: Empty email

| | Nội dung |
|---|---|
| **Request** | `POST register.save | email=<empty>` |
| **Expected** | Status: `200` \| Msg: E-Mail Address does not appear to be valid |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-27: Empty name

| | Nội dung |
|---|---|
| **Request** | `POST register.save | firstname=<empty>, lastname=<empty>` |
| **Expected** | Status: `200` \| Msg: error |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### C-31: Customer access admin

| | Nội dung |
|---|---|
| **Request** | `GET admin/ (as customer)` |
| **Expected** | Status: `200` \| Msg: login |
| **Actual** | Status: `200` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Administration</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet" |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


## Module 3: Cart & Checkout

### O-01: Add to cart

| | Nội dung |
|---|---|
| **Request** | `POST cart.add | product_id=40, quantity=1` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200` \| Msg: {"error":{"warning":"Warning: Product could not be found!"},"redirect":"http:\/\/localhost\/index.php?route=product\/product&language=en-gb&product_id=40"} |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### O-02: Add multiple products

| | Nội dung |
|---|---|
| **Request** | `POST cart.add | product_id=58, quantity=1` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200` \| Msg: {"error":{"warning":"Warning: Product could not be found!"},"redirect":"http:\/\/localhost\/index.php?route=product\/product&language=en-gb&product_id=58"} |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### O-03: Update quantity

| | Nội dung |
|---|---|
| **Request** | `POST cart.edit | quantity[40]=3` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200` \| Msg: {"redirect":"http:\/\/localhost\/index.php?route=checkout\/cart&language=en-gb"} |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### O-04: Quantity = 0

| | Nội dung |
|---|---|
| **Request** | `POST cart.edit | quantity[40]=0` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200` \| Msg: {"redirect":"http:\/\/localhost\/index.php?route=checkout\/cart&language=en-gb"} |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### O-05: Negative quantity

| | Nội dung |
|---|---|
| **Request** | `POST cart.edit | quantity[40]=-1` |
| **Expected** | Status: `200` \| Msg: error |
| **Actual** | Status: `200` \| Msg: {"redirect":"http:\/\/localhost\/index.php?route=checkout\/cart&language=en-gb"} |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### O-07: Remove from cart

| | Nội dung |
|---|---|
| **Request** | `POST cart.remove | key=0` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200` \| Msg: {"redirect":"http:\/\/localhost\/index.php?route=checkout\/cart&language=en-gb"} |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### O-09: Checkout page

| | Nội dung |
|---|---|
| **Request** | `GET checkout/checkout` |
| **Expected** | Status: `200` \| Msg: payment |
| **Actual** | Status: `302` \| Msg:  |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### O-13: Valid coupon

| | Nội dung |
|---|---|
| **Request** | `POST checkout/coupon | coupon=TESTCOUPON` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### O-14: Invalid coupon

| | Nội dung |
|---|---|
| **Request** | `POST checkout/coupon | coupon=INVALIDCODE` |
| **Expected** | Status: `200` \| Msg: Coupon is either invalid |
| **Actual** | Status: `404
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <title>The page you requested cannot be found!</title>
  <base href="http://localhost/"/>
      <script src="catalog/view/javascript/jquery/jquery-3.7.1.min.js" type="text/javascript"></script>
  <link href="catalog/view/stylesheet/bootstrap.css" type="text/css" rel="stylesheet" media="screen"/ |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


## Module 4: Orders & Returns

### S-01: Order list

| | Nội dung |
|---|---|
| **Request** | `GET sale/order` |
| **Expected** | Status: `200` \| Msg: order |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Orders</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet" type="t` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Orders</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet" type="t |
| **Kết quả** | **PASS** (Message match (status different)) |


### S-02: Filter by Order ID

| | Nội dung |
|---|---|
| **Request** | `GET sale/order&filter_order_id=1` |
| **Expected** | Status: `200` \| Msg: order |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Orders</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet" type="t` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Orders</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet" type="t |
| **Kết quả** | **PASS** (Message match (status different)) |


### S-05: Order detail

| | Nội dung |
|---|---|
| **Request** | `GET sale/order.info&order_id=1` |
| **Expected** | Status: `200` \| Msg: customer |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Orders</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">` \| Msg: <b>Unknown</b>: nl2br(): Passing null to parameter #1 ($string) of type string is deprecated in <b>/var/www/html/admin/controller/sale/order.php</b> on line <b>1032</b><!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Orders</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0"> |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### S-06: Update status

| | Nội dung |
|---|---|
| **Request** | `POST order.addHistory | order_id=1, status=2` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Page Not Found!</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Page Not Found!</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### S-08: Print invoice

| | Nội dung |
|---|---|
| **Request** | `GET sale/order.invoice&order_id=1` |
| **Expected** | Status: `200` \| Msg: invoice |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Invoice</title>
  <base href="http://localhost/admin/"/>
  <link href="view/stylesheet/bootstrap.css" ty` \| Msg: <b>Warning</b>: Trying to access array offset on value of type null in <b>/var/www/html/admin/controller/sale/order.php</b> on line <b>1561</b><b>Unknown</b>: nl2br(): Passing null to parameter #1 ($string) of type string is deprecated in <b>/var/www/html/admin/controller/sale/order.php</b> on line <b>1564</b><!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Invoice</title>
  <base href="http://localhost/admin/"/>
  <link href="view/stylesheet/bootstrap.css" ty |
| **Kết quả** | **PASS** (Message match (status different)) |


### S-09: Create return

| | Nội dung |
|---|---|
| **Request** | `POST returns.save | order_id=1, reason=Wrong Product` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200` \| Msg: {"error":{"product":"Product not found!","quantity":"Return quantity must be at least 1!","action":"You must select a return action!","warning":"Warning: Please check the form carefully for errors!"}} |
| **Kết quả** | **FAIL** (Status OK but message mismatch) |


### S-16: Status Processing

| | Nội dung |
|---|---|
| **Request** | `POST order.addHistory | order_id=1, status=1 (Processing)` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Page Not Found!</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Page Not Found!</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### S-17: Status Complete

| | Nội dung |
|---|---|
| **Request** | `POST order.addHistory | order_id=1, status=2 (Complete)` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Page Not Found!</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Page Not Found!</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


### S-18: Cancel order

| | Nội dung |
|---|---|
| **Request** | `POST order.addHistory | order_id=1, status=7 (Canceled)` |
| **Expected** | Status: `200` \| Msg: success |
| **Actual** | Status: `200
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Page Not Found!</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet` \| Msg: <!DOCTYPE html>
<html dir="ltr" lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Page Not Found!</title>
  <base href="http://localhost/admin/"/>
      <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
  <meta http-equiv="cache-control" content="no-cache">
  <meta http-equiv="expires" content="0">
  <link href="view/stylesheet/bootstrap.css" rel="stylesheet" media="screen"/>
  <link href="view/stylesheet/fonts/fontawesome/css/all.min.css" rel="stylesheet |
| **Kết quả** | **FAIL** (Status + Message both mismatch) |


---

## Tổng kết

| | Pass | Fail | Skip | Tổng |
|---|------|------|------|------|
| **Tổng** | 10 | 38 | 0 | 48 |
| **Tỷ lệ Pass** | 20% | - | - | - |

