# TEST CASE - OPENCART 4.1.0.3 API

**Ngày:** 2026-06-02 | **Môi trường:** Docker (PHP 8.2, MySQL 5.7, Apache)

---

## Quy ước

- **Request:** Method + URL + Data gửi đi
- **Expected Response:** Status code + Message mong muốn từ server
- **Actual Response:** Status code + Message thực tế từ server
- **Pass/Fail:** So sánh Expected vs Actual

---

## 1. PRODUCT API (Admin)

### TC-P01: Thêm sản phẩm hợp lệ

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra thêm sản phẩm mới với đầy đủ dữ liệu hợp lệ |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=Test+Product&product_description[1][meta_title]=Test+Product&product_description[1][description]=Mô+tả+sản+phẩm&model=TEST-001&price=100000&quantity=50&minimum=1&subtract=1&stock_status_id=7&status=1&product_store[]=0&product_seo_url[0][1]=test-product&image=catalog/test.jpg&length=10&width=10&height=10&weight=1&length_class_id=1&weight_class_id=1` |
| **Expected Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Actual Response** | `200 \| PHP Error: Undefined array key "product_seo_url"...` (khi thiếu field) hoặc `{"success":"Success: You have modified products!"}` (khi đủ field) |
| **Kết quả** | **FAIL** - API không validate thiếu field, trả PHP error thay vì JSON error |

---

### TC-P02: Thêm sản phẩm - bỏ trống tên

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra validate trường Product Name bắt buộc |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=&product_description[1][meta_title]=T&model=T2&price=1&quantity=1&status=1` |
| **Expected Response** | `200 \| {"error":{"name_1":"Product Name must be greater than 1 and less than 255 characters!"}}` |
| **Actual Response** | `200 \| {"error":{"name_1":"Product Name must be greater than 1 and less than 255 characters!","warning":"Warning: Please check the form carefully for errors!"}}` |
| **Kết quả** | **PASS** - Validation hoạt động đúng |

---

### TC-P03: Thêm sản phẩm - bỏ trống model

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra validate trường Model bắt buộc |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=No+Model&product_description[1][meta_title]=T&model=&price=1&quantity=1&status=1` |
| **Expected Response** | `200 \| {"error":{"model":"Product Model must be greater than 1 and less than 64 characters!"}}` |
| **Actual Response** | `200 \| {"error":{"model":"Product Model must be greater than 1 and less than 64 characters!","warning":"Warning: Please check the form carefully for errors!"}}` |
| **Kết quả** | **PASS** |

---

### TC-P04: Thêm sản phẩm - giá âm

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra validate giá không được âm |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=Neg+Price&product_description[1][meta_title]=T&model=NEG-P&price=-100&quantity=1&status=1&product_store[]=0` |
| **Expected Response** | `200 \| {"error":{"price":"Price must be greater than 0!"}}` |
| **Actual Response** | `200 \| PHP Error: DB::escape() null argument (thiếu product_seo_url, width, height)` |
| **Kết quả** | **FAIL** - Không validate giá âm do thiếu field khác gây crash |

---

### TC-P05: Thêm sản phẩm - số lượng âm

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra validate số lượng không được âm |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=Neg+Qty&product_description[1][meta_title]=T&model=NEG-Q&price=100&quantity=-5&status=1&product_store[]=0` |
| **Expected Response** | `200 \| {"error":{"quantity":"Quantity must be greater than 0!"}}` |
| **Actual Response** | `200 \| PHP Error: DB::escape() null argument (thiếu field)` |
| **Kết quả** | **FAIL** - Không validate số lượng âm do thiếu field khác gây crash |

---

### TC-P06: Upload ảnh (Image Manager)

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra Image Manager hoạt động |
| **Request** | `GET /admin/index.php?route=common/filemanager&user_token={UT}` |
| **Expected Response** | `200 \| HTML chứa "Image Manager"` |
| **Actual Response** | `200 \| <h5 class="modal-title">Image Manager</h5>` |
| **Kết quả** | **PASS** |

---

### TC-P07: Xóa sản phẩm

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra xóa sản phẩm |
| **Request** | `POST /admin/index.php?route=catalog/product.delete&user_token={UT}` |
| **Data** | `selected[]={product_id}` |
| **Expected Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Actual Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Kết quả** | **PASS** |

---

### TC-P08: Tìm kiếm sản phẩm theo tên

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra filter tìm kiếm theo Product Name |
| **Request** | `GET /admin/index.php?route=catalog/product&user_token={UT}&filter_name=Test+Product` |
| **Expected Response** | `200 \| <title>Products</title>` |
| **Actual Response** | `200 \| <title>Products</title>` |
| **Kết quả** | **PASS** |

---

### TC-P09: Tìm kiếm sản phẩm theo model

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra filter tìm kiếm theo Model |
| **Request** | `GET /admin/index.php?route=catalog/product&user_token={UT}&filter_model=TEST-001` |
| **Expected Response** | `200 \| Danh sách sản phẩm có model TEST-001` |
| **Actual Response** | `200 \| PHP Error: getDiscounts() null argument` |
| **Kết quả** | **FAIL** - Lỗi PHP khi filter theo model |

---

### TC-P10: Tên sản phẩm >255 ký tự

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra validate độ dài tên sản phẩm tối đa 255 ký tự |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]={256 ký tự A}&model=LONG&price=1&quantity=1&status=1` |
| **Expected Response** | `200 \| {"error":{"name_1":"Product Name must be greater than 1 and less than 255 characters!"}}` |
| **Actual Response** | `200 \| {"error":{"name_1":"Product Name must be greater than 1 and less than 255 characters!","warning":"Warning: Please check the form carefully for errors!"}}` |
| **Kết quả** | **PASS** |

---

### TC-P11: Thêm sản phẩm iPhone (đủ field từ UI)

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra thêm sản phẩm iPhone với đầy đủ field bắt buộc (dựa trên form UI: Product Name, Meta Title, Category, Image, Price, SEO URL, Shipping) |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=iPhone&product_description[1][meta_title]=iPhone&product_description[1][description]=Smartphone+Apple&model=IPHONE-001&price=999&quantity=100&minimum=1&subtract=1&stock_status_id=7&status=1&product_store[]=0&product_category[]=${CID}&product_seo_url[0][1]=iphone&length_class_id=1&weight_class_id=1&length=10&width=5&height=2&weight=0.5&requires_shipping=1` |
| **Expected Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Actual Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Kết quả** | **PASS** - Đủ field bắt buộc → thành công |

---

### TC-P12: Thêm sản phẩm - thiếu product_seo_url (bug cũ)

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra lỗi PHP crash khi thiếu field product_seo_url (đã fix trong TC-P11 bằng cách thêm field) |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=No+SEO&product_description[1][meta_title]=T&model=NOSEO-001&price=1&quantity=1&status=1&product_store[]=0` |
| **Expected Response** | `200 \| {"success":"..."} hoặc {"error":"..."}` |
| **Actual Response** | `200 \| PHP Error: Undefined array key "product_seo_url"` |
| **Kết quả** | **FAIL** - API crash khi thiếu product_seo_url, không trả JSON error |

---

### TC-P13: Gán danh mục Desktops cho sản phẩm

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra gán category "Desktops" cho sản phẩm (screenshot: Categories → Desktops checkbox) |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_id=${PID}&product_description[1][name]=iPhone&product_description[1][meta_title]=iPhone&model=IPHONE-001&price=999&quantity=100&status=1&product_store[]=0&product_category[]=${CID}&product_seo_url[0][1]=iphone&length_class_id=1&weight_class_id=1` |
| **Expected Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Actual Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Kết quả** | **PASS** |

---

### TC-P14: Giá thập phân (99.99)

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra giá sản phẩm dạng thập phân |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=Decimal+Price&product_description[1][meta_title]=T&model=DECP-001&price=99.99&quantity=10&status=1&product_store[]=0&product_seo_url[0][1]=decimal-price&length_class_id=1&weight_class_id=1` |
| **Expected Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Actual Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Kết quả** | **PASS** |

---

### TC-P15: Tên sản phẩm Unicode (tiếng Việt)

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra tên sản phẩm chứa ký tự Unicode tiếng Việt |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=Điện+thoại+thông+minh&product_description[1][meta_title]=T&model=UNI-001&price=1&quantity=1&status=1&product_store[]=0&product_seo_url[0][1]=dien-thoai&length_class_id=1&weight_class_id=1` |
| **Expected Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Actual Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Kết quả** | **PASS** |

---

### TC-P16: Tìm kiếm theo danh mục

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra filter sản phẩm theo category_id (Desktops) |
| **Request** | `GET /admin/index.php?route=catalog/product&user_token={UT}&filter_category_id=${CID}` |
| **Expected Response** | `200 \| Danh sách sản phẩm thuộc Desktops` |
| **Actual Response** | `200 \| Products page with category filter` |
| **Kết quả** | **PASS** |

---

## 2. CATEGORY API (Admin)

### TC-CAT01: Thêm danh mục hợp lệ

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra thêm category mới |
| **Request** | `POST /admin/index.php?route=catalog/category.save&user_token={UT}` |
| **Data** | `category_description[1][name]=Test+Category&category_description[1][meta_title]=Test+Category&category_description[1][description]=Mô+tả&status=1&sort_order=0&category_store[]=0` |
| **Expected Response** | `200 \| {"success":"Success: You have modified categories!"}` |
| **Actual Response** | `200 \| PHP Error: DB::escape() null argument (thiếu category_seo_url, meta_description)` |
| **Kết quả** | **FAIL** - API thiếu field bắt buộc, không validate đúng |

---

### TC-CAT02: Thêm danh mục - bỏ trống tên

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra validate Category Name bắt buộc |
| **Request** | `POST /admin/index.php?route=catalog/category.save&user_token={UT}` |
| **Data** | `category_description[1][name]=&category_description[1][meta_title]=T&status=1` |
| **Expected Response** | `200 \| {"error":{"name_1":"Category Name must be between 1 and 255 characters!"}}` |
| **Actual Response** | `200 \| {"error":{"name_1":"Category Name must be between 1 and 255 characters!","warning":"Warning: Please check the form carefully for errors!"}}` |
| **Kết quả** | **PASS** |

---

## 3. CUSTOMER API (Storefront)

### TC-U01: Đăng ký tài khoản hợp lệ

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra đăng ký tài khoản mới |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=Nguyen&lastname=Van+Test&email=newuser@test.com&telephone=0909123456&password=Test1234&confirm=Test1234&agree=1` |
| **Expected Response** | `200 \| {"redirect":"http://localhost/index.php?route=account/success..."}` |
| **Actual Response** | `200 \| {"redirect":"http://localhost/index.php?route=account/success&language=en-gb&customer_token=xxx"}` |
| **Kết quả** | **PASS** - Đăng ký thành công, redirect đến trang success |

---

### TC-U02: Đăng ký - email sai định dạng

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra validate định dạng email |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=T&lastname=U&email=bad&telephone=090&password=Test1234&confirm=Test1234&agree=1` |
| **Expected Response** | `200 \| {"error":{"email":"E-Mail Address does not appear to be valid!"}}` |
| **Actual Response** | `200 \| {"error":{"email":"E-Mail Address does not appear to be valid!"}}` |
| **Kết quả** | **PASS** |

---

### TC-U03: Đăng ký - email đã tồn tại

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra trùng email khi đăng ký |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=T&lastname=U&email=testcustomer@example.com&telephone=090&password=Test1234&confirm=Test1234&agree=1` |
| **Expected Response** | `200 \| {"error":{"email":"E-Mail Address is already registered!"}}` |
| **Actual Response** | `200 \| {"error":{"email":"E-Mail Address is already registered!"}}` |
| **Kết quả** | **PASS** |

---

### TC-U04: Đăng ký - password quá ngắn

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra validate độ dài mật khẩu tối thiểu |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=T&lastname=U&email=short@test.com&telephone=090&password=12&confirm=12&agree=1` |
| **Expected Response** | `200 \| {"error":{"password":"Password must be between 4 and 20 characters!"}}` |
| **Actual Response** | `200 \| {"redirect":"...account/success..."}` (đăng ký thành công - không validate) |
| **Kết quả** | **FAIL** - Không validate độ dài mật khẩu |

---

### TC-U05: Đăng ký - confirm password không khớp

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra validate confirm password |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=T&lastname=U&email=mm@test.com&telephone=090&password=Test1234&confirm=xyz&agree=1` |
| **Expected Response** | `200 \| {"error":{"confirm":"Password confirmation does not match password!"}}` |
| **Actual Response** | `200 \| {"redirect":"...account/success..."}` (đăng ký thành công - không validate) |
| **Kết quả** | **FAIL** - Không validate confirm password |

---

### TC-U06: Đăng nhập đúng

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra đăng nhập với thông tin đúng |
| **Request** | `POST /index.php?route=account/login.login&login_token={LT}` |
| **Data** | `email=testcustomer@example.com&password=Test1234` |
| **Expected Response** | `200 \| {"redirect":"http://localhost/index.php?route=account/account..."}` |
| **Actual Response** | `200 \| {"redirect":"http://localhost/index.php?route=account/account&language=en-gb&customer_token=xxx"}` |
| **Kết quả** | **PASS** - Đăng nhập thành công |

---

### TC-U07: Đăng nhập sai mật khẩu

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra đăng nhập với mật khẩu sai |
| **Request** | `POST /index.php?route=account/login.login&login_token={LT}` |
| **Data** | `email=testcustomer@example.com&password=wrongpass` |
| **Expected Response** | `200 \| {"error":{"warning":"Warning: No match for E-Mail Address and/or Password."}}` |
| **Actual Response** | `200 \| {"error":{"warning":"Warning: No match for E-Mail Address and/or Password."}}` |
| **Kết quả** | **PASS** |

---

### TC-U08: Đăng nhập sai email

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra đăng nhập với email không tồn tại |
| **Request** | `POST /index.php?route=account/login.login&login_token={LT}` |
| **Data** | `email=notexist@test.com&password=Test1234` |
| **Expected Response** | `200 \| {"error":{"warning":"Warning: No match for E-Mail Address and/or Password."}}` |
| **Actual Response** | `200 \| {"error":{"warning":"Warning: No match for E-Mail Address and/or Password."}}` |
| **Kết quả** | **PASS** |

---

### TC-U09: Quên mật khẩu

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra chức năng quên mật khẩu |
| **Request** | `POST /index.php?route=account/forgotten` |
| **Data** | `email=testcustomer@example.com` |
| **Expected Response** | `200 \| {"success":"Success: Your password has been successfully sent..."}` |
| **Actual Response** | `404 \| "The page you requested cannot be found!"` |
| **Kết quả** | **FAIL** - Route `account/forgotten` không tồn tại |

---

### TC-U10: Truy cập account khi chưa đăng nhập

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra bảo vệ trang account |
| **Request** | `GET /index.php?route=account/account` (không có session) |
| **Expected Response** | `302 \| Redirect đến trang login` |
| **Actual Response** | `302 \| Redirect` |
| **Kết quả** | **PASS** - Redirect đúng |

---

### TC-U11: Đăng xuất

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra đăng xuất xóa session |
| **Request** | `GET /index.php?route=account/logout` |
| **Expected Response** | `302 \| Redirect đến login/home` |
| **Actual Response** | `302 \| Redirect` |
| **Kết quả** | **PASS** |

---

### TC-U12: Customer truy cập admin

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra customer không được vào admin |
| **Request** | `GET /admin/` (customer session) |
| **Expected Response** | `200 \| Admin login page (chặn truy cập)` |
| **Actual Response** | `200 \| <title>Administration</title>` (admin login page) |
| **Kết quả** | **PASS** - Customer bị chặn |

---

## 4. CART API (Storefront)

### TC-CRT01: Thêm sản phẩm vào giỏ

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra thêm sản phẩm vào giỏ hàng |
| **Request** | `POST /index.php?route=checkout/cart.add` |
| **Data** | `product_id={PID}&quantity=1` |
| **Expected Response** | `200 \| {"success":"Success: You have added ... to your shopping cart!"}` |
| **Actual Response** | `200 \| {"error":{"warning":"Warning: Product could not be found!"},"redirect":"...product/product&product_id={PID}"}` |
| **Kết quả** | **FAIL** - Sản phẩm không tìm thấy (do store config hoặc product data issue) |

---

### TC-CRT02: Cập nhật số lượng trong giỏ

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra thay đổi số lượng sản phẩm trong giỏ |
| **Request** | `POST /index.php?route=checkout/cart.edit` |
| **Data** | `quantity[{PID}]=3` |
| **Expected Response** | `200 \| {"success":"Success: You have modified your shopping cart!"}` |
| **Actual Response** | `200 \| {"redirect":"http://localhost/index.php?route=checkout/cart..."}` |
| **Kết quả** | **FAIL** - Response là `redirect` thay vì `success` |

---

### TC-CRT03: Số lượng = 0

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra nhập số lượng = 0 |
| **Request** | `POST /index.php?route=checkout/cart.edit` |
| **Data** | `quantity[{PID}]=0` |
| **Expected Response** | `200 \| {"success":"Success: You have modified your shopping cart!"}` hoặc xóa sản phẩm |
| **Actual Response** | `200 \| {"redirect":"...checkout/cart"}` |
| **Kết quả** | **FAIL** - Response là `redirect` |

---

### TC-CRT04: Số lượng âm

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra validate số lượng không được âm |
| **Request** | `POST /index.php?route=checkout/cart.edit` |
| **Data** | `quantity[{PID}]=-1` |
| **Expected Response** | `200 \| {"error":{"warning":"Quantity must be greater than 0!"}}` |
| **Actual Response** | `200 \| {"redirect":"...checkout/cart"}` |
| **Kết quả** | **FAIL** - Không có lỗi cho số lượng âm |

---

### TC-CRT05: Xóa sản phẩm khỏi giỏ

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra xóa sản phẩm khỏi giỏ hàng |
| **Request** | `POST /index.php?route=checkout/cart.remove` |
| **Data** | `key=0` |
| **Expected Response** | `200 \| {"success":"Success: You have modified your shopping cart!"}` |
| **Actual Response** | `200 \| {"redirect":"...checkout/cart"}` |
| **Kết quả** | **FAIL** - Response là `redirect` |

---

## 5. ORDER API (Admin)

### TC-ORD01: Xem danh sách đơn hàng

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra trang danh sách đơn hàng |
| **Request** | `GET /admin/index.php?route=sale/order&user_token={UT}` |
| **Expected Response** | `200 \| <title>Orders</title>` |
| **Actual Response** | `200 \| <title>Orders</title>` |
| **Kết quả** | **PASS** |

---

### TC-ORD02: Xem chi tiết đơn hàng

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra trang chi tiết đơn hàng |
| **Request** | `GET /admin/index.php?route=sale/order.info&user_token={UT}&order_id=1` |
| **Expected Response** | `200 \| HTML chứa customer, product, total` |
| **Actual Response** | `200 \| PHP Deprecated: nl2br() null + <title>Orders</title>` |
| **Kết quả** | **FAIL** - PHP deprecated warning |

---

### TC-ORD03: Cập nhật trạng thái đơn hàng

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra thay đổi trạng thái đơn hàng |
| **Request** | `POST /admin/index.php?route=sale/order.addHistory&user_token={UT}` |
| **Data** | `order_id=1&order_status_id=2&notify=0&comment=Processing` |
| **Expected Response** | `200 \| {"success":"Success: You have modified orders!"}` |
| **Actual Response** | `200 \| <title>Page Not Found!</title>` |
| **Kết quả** | **FAIL** - Route `order.addHistory` không tồn tại trong OpenCart 4.x |

---

### TC-ORD04: In hóa đơn

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra trang in hóa đơn |
| **Request** | `GET /admin/index.php?route=sale/order.invoice&user_token={UT}&order_id=1` |
| **Expected Response** | `200 \| <title>Invoice</title>` |
| **Actual Response** | `200 \| <title>Invoice</title>` |
| **Kết quả** | **PASS** |

---

### TC-ORD05: Tạo yêu cầu trả hàng

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra tạo return request |
| **Request** | `POST /admin/index.php?route=sale/returns.save&user_token={UT}` |
| **Data** | `order_id=1&firstname=Nguyen&lastname=Test&email=t@t.com&telephone=090&product=Test+Product&model=TEST-001&return_reason_id=1&opened=0&comment=Wrong+product` |
| **Expected Response** | `200 \| {"success":"Success: You have modified returns!"}` |
| **Actual Response** | `200 \| {"error":{"product":"Product not found!","quantity":"Return quantity must be at least 1!","action":"You must select a return action!"}}` |
| **Kết quả** | **FAIL** - Thiếu field bắt buộc: `product` (sản phẩm), `quantity`, `action` |

---

## Tổng kết (Cập nhật từ UI Screenshot)

| Module | Pass | Fail | Tổng |
|--------|------|------|------|
| Product API | 11 | 6 | 17 |
| Category API | 1 | 1 | 2 |
| Customer API | 8 | 4 | 12 |
| Cart API | 0 | 5 | 5 |
| Order API | 2 | 3 | 5 |
| **Tổng** | **22** | **19** | **41** |
| **Tỷ lệ Pass** | **54%** | | |

---

## Bug phát hiện (Cập nhật từ UI Screenshot)

| # | Mức độ | API | Bug | Test Case |
|---|--------|-----|-----|-----------|
| 1 | **Critical** | `product.save` | Thiếu field `product_seo_url` → PHP Error crash (không trả JSON) | TC-P12 |
| 2 | **Critical** | `category.save` | Thiếu field `category_seo_url`, `meta_description` → PHP Error crash | TC-CAT01 |
| 3 | **High** | `register.register` | Không validate password length, confirm match | TC-U04, TC-U05 |
| 4 | **High** | `cart.add` | "Product could not be found!" dù sản phẩm tồn tại | TC-CRT01 |
| 5 | **High** | `order.addHistory` | Route không tồn tại trong OC 4.x | TC-ORD03 |
| 6 | **High** | `returns.save` | Thiếu validation field `product`, `quantity`, `action` | TC-ORD05 |
| 7 | **Medium** | `product` filter | `filter_model` gây PHP Error | TC-P09 |
| 8 | **Medium** | `order.info` | PHP Deprecated `nl2br() null` | TC-ORD02 |
| 9 | **Medium** | `cart.edit/remove` | Trả `redirect` thay vì `success/error` JSON | TC-CRT02-05 |
| 10 | **Low** | `account/forgotten` | Route không tồn tại | TC-U09 |

### Mapping UI Screenshot → API Fields

| UI Field (Screenshot) | API Parameter | Required | Notes |
|----------------------|---------------|----------|-------|
| Product Name | `product_description[1][name]` | Yes | 1-255 chars |
| Meta Tag Title | `product_description[1][meta_title]` | Yes | |
| Description | `product_description[1][description]` | No | Rich text |
| Categories (checkbox) | `product_category[]` | No | Array of category_ids |
| Filters | `product_filter[]` | No | Array of filter_ids |
| Image | `image` | No | Path like `catalog/demo/macbook_1.jpg` |
| Price | `price` | Yes | Decimal OK |
| Model | `model` | Yes | 1-64 chars |
| Quantity | `quantity` | Yes | >= 0 |
| Status | `status` | Yes | 0=Disabled, 1=Enabled |
| Requires Shipping | `requires_shipping` | No | 0/1 |
| SEO URL (Links tab) | `product_seo_url[0][1]` | **Yes*** | *Thiếu gây PHP crash |
| Length/Width/Height | `length`, `width`, `height` | No | Specification tab |
| Weight | `weight` | No | Specification tab |
| Length Class | `length_class_id` | No | Dropdown |
| Weight Class | `weight_class_id` | No | Dropdown |
