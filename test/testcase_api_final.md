# TEST CASE API - OPENCART 4.1.0.3

**Ngày:** 2026-06-02 | **Môi trường:** Docker (PHP 8.2, MySQL 5.7)

## Quy ước

- **Frontend (FE):** JavaScript/HTML5 validation trên trình duyệt (trước khi gửi request)
- **Backend (BE):** PHP validation trên server (sau khi nhận request)
- **FE Only:** Chỉ validate ở frontend, backend không kiểm tra → **LỖ HỔNG BẢO MẬT** (có thể bypass bằng curl/Postman)
- **BE Only:** Chỉ validate ở backend, frontend không kiểm tra → **LỖ UX** (user không thấy lỗi ngay)
- **Both:** Cả frontend và backend đều validate → **ĐÚNG**
- **None:** Cả hai đều không validate → **BUG NGHIÊM TRỌNG**

---

## 1. PRODUCT API (Admin)

### TC-P01: Thêm sản phẩm hợp lệ

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Thêm sản phẩm mới với đầy đủ dữ liệu hợp lệ |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=Test+Product&product_description[1][meta_title]=Test+Product&product_description[1][description]=Mô+tả&model=TEST-001&price=100000&quantity=50&status=1&product_store[]=0` |
| **FE Required** | Có (5 field có `required` trong HTML) |
| **FE Validate** | HTML5 `required` cho name, model, meta_title |
| **Expected Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Actual Response** | `200 \| PHP Error: Undefined array key "product_seo_url", "width", "height", "image"` |
| **Kết quả** | **FAIL** |
| **Phân tích** | BE thiếu validation cho field bắt buộc, crash thay vì trả JSON error |

---

### TC-P02: Bỏ trống tên sản phẩm

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate trường Product Name bắt buộc |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=&product_description[1][meta_title]=T&model=T2&price=1&quantity=1&status=1` |
| **FE Validate** | **Có** - HTML5 `required` trên input name |
| **FE Behavior** | Trình duyệt chặn submit, hiện tooltip "Please fill out this field" |
| **Expected BE Response** | `200 \| {"error":{"name_1":"Product Name must be greater than 1 and less than 255 characters!"}}` |
| **Actual BE Response** | `200 \| {"error":{"name_1":"Product Name must be greater than 1 and less than 255 characters!","warning":"Warning: Please check the form carefully for errors!"}}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **Both** - FE có `required`, BE có validation riêng → đúng |

---

### TC-P03: Bỏ trống model

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate trường Model bắt buộc |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=No+Model&product_description[1][meta_title]=T&model=&price=1&quantity=1&status=1` |
| **FE Validate** | **Có** - HTML5 `required` trên input model |
| **Expected BE Response** | `200 \| {"error":{"model":"Product Model must be greater than 1 and less than 64 characters!"}}` |
| **Actual BE Response** | `200 \| {"error":{"model":"Product Model must be greater than 1 and less than 64 characters!","warning":"Warning: Please check the form carefully for errors!"}}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **Both** - FE + BE đều validate |

---

### TC-P04: Nhập giá âm

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate giá không được âm |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=Neg+Price&product_description[1][meta_title]=T&model=NEG-P&price=-100&quantity=1&status=1&product_store[]=0` |
| **FE Validate** | **Không** - Input price không có `min="0"` hay validation JS |
| **FE Behavior** | Cho phép nhập số âm, submit bình thường |
| **Expected BE Response** | `200 \| {"error":{"price":"Price must be greater than or equal to 0!"}}` |
| **Actual BE Response** | `200 \| PHP Error: DB::escape() null argument (thiếu field khác)` |
| **Kết quả** | **FAIL** |
| **Phân tích** | **None** - FE không validate, BE crash do thiếu field khác → không kiểm tra được giá âm |

---

### TC-P05: Nhập số lượng âm

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate số lượng không được âm |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]=Neg+Qty&product_description[1][meta_title]=T&model=NEG-Q&price=100&quantity=-5&status=1&product_store[]=0` |
| **FE Validate** | **Không** - Input quantity type="number" nhưng không có `min="0"` |
| **Expected BE Response** | `200 \| {"error":{"quantity":"Quantity must be greater than or equal to 0!"}}` |
| **Actual BE Response** | `200 \| PHP Error: DB::escape() null argument (thiếu field)` |
| **Kết quả** | **FAIL** |
| **Phân tích** | **None** - FE không validate min, BE crash |

---

### TC-P06: Tên sản phẩm >255 ký tự

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate độ dài tên sản phẩm tối đa 255 ký tự |
| **Request** | `POST /admin/index.php?route=catalog/product.save&user_token={UT}` |
| **Data** | `product_description[1][name]={256 ký tự}&model=LONG&price=1&quantity=1&status=1` |
| **FE Validate** | **Không** - Input không có `maxlength="255"` |
| **Expected BE Response** | `200 \| {"error":{"name_1":"Product Name must be greater than 1 and less than 255 characters!"}}` |
| **Actual BE Response** | `200 \| {"error":{"name_1":"Product Name must be greater than 1 and less than 255 characters!","warning":"Warning: Please check the form carefully for errors!"}}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **BE Only** - FE không validate độ dài, BE validate đúng → nên thêm `maxlength` ở FE |

---

### TC-P07: Xóa sản phẩm

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Xóa sản phẩm đã chọn |
| **Request** | `POST /admin/index.php?route=catalog/product.delete&user_token={UT}` |
| **Data** | `selected[]={product_id}` |
| **FE Validate** | **Có** - JS confirm dialog "Are you sure?" |
| **Expected BE Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Actual BE Response** | `200 \| {"success":"Success: You have modified products!"}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **Both** - FE có confirm dialog, BE xử lý đúng |

---

## 2. CATEGORY API (Admin)

### TC-CAT01: Thêm danh mục hợp lệ

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Thêm category mới |
| **Request** | `POST /admin/index.php?route=catalog/category.save&user_token={UT}` |
| **Data** | `category_description[1][name]=Test+Cat&category_description[1][meta_title]=Test+Cat&category_description[1][description]=D&status=1&sort_order=0&category_store[]=0` |
| **FE Validate** | **Có** - HTML5 `required` trên name, meta_title |
| **Expected BE Response** | `200 \| {"success":"Success: You have modified categories!"}` |
| **Actual BE Response** | `200 \| PHP Error: DB::escape() null argument (thiếu category_seo_url, meta_description)` |
| **Kết quả** | **FAIL** |
| **Phân tích** | FE có required nhưng không bắt buộc `category_seo_url`, BE crash khi thiếu field |

---

### TC-CAT02: Bỏ trống tên danh mục

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate Category Name bắt buộc |
| **Request** | `POST /admin/index.php?route=catalog/category.save&user_token={UT}` |
| **Data** | `category_description[1][name]=&category_description[1][meta_title]=T&status=1` |
| **FE Validate** | **Có** - HTML5 `required` |
| **Expected BE Response** | `200 \| {"error":{"name_1":"Category Name must be between 1 and 255 characters!"}}` |
| **Actual BE Response** | `200 \| {"error":{"name_1":"Category Name must be between 1 and 255 characters!","warning":"Warning: Please check the form carefully for errors!"}}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **Both** - FE + BE đều validate |

---

## 3. CUSTOMER API (Storefront)

### TC-U01: Đăng ký tài khoản hợp lệ

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Đăng ký tài khoản mới với dữ liệu hợp lệ |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=Nguyen&lastname=Van+Test&email=newuser@test.com&telephone=0909123456&password=Test1234&confirm=Test1234&agree=1` |
| **FE Validate** | **Có** - HTML5 `required` trên firstname, lastname, email, password, confirm |
| **Expected BE Response** | `200 \| {"redirect":"...account/success..."}` |
| **Actual BE Response** | `200 \| {"redirect":"http://localhost/index.php?route=account/success&language=en-gb&customer_token=xxx"}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **Both** - FE required + BE xử lý đúng |

---

### TC-U02: Email sai định dạng

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate định dạng email |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=T&lastname=U&email=bad&telephone=090&password=Test1234&confirm=Test1234&agree=1` |
| **FE Validate** | **Có** - HTML5 `type="email"` kiểm tra định dạng |
| **FE Behavior** | Trình duyệt hiện "Please include an '@' in the email address" |
| **Expected BE Response** | `200 \| {"error":{"email":"E-Mail Address does not appear to be valid!"}}` |
| **Actual BE Response** | `200 \| {"error":{"email":"E-Mail Address does not appear to be valid!"}}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **Both** - FE `type="email"` + BE `oc_validate_email()` |

---

### TC-U03: Email đã tồn tại

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate trùng email |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=T&lastname=U&email=testcustomer@example.com&telephone=090&password=Test1234&confirm=Test1234&agree=1` |
| **FE Validate** | **Không** - FE không thể kiểm tra email trùng (cần gọi server) |
| **Expected BE Response** | `200 \| {"error":{"warning":"Warning: E-Mail Address is already registered!"}}` |
| **Actual BE Response** | `200 \| {"error":{"warning":"Warning: E-Mail Address is already registered!"}}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **BE Only** - FE không kiểm tra được, BE query database → đúng (BE-only là hợp lý cho email trùng) |

---

### TC-U04: Password quá ngắn

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate độ dài mật khẩu tối thiểu |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=T&lastname=U&email=short@test.com&telephone=090&password=12&confirm=12&agree=1` |
| **FE Validate** | **Không** - Input password không có `minlength` attribute |
| **FE Behavior** | Cho phép submit với password ngắn |
| **Expected BE Response** | `200 \| {"error":{"password":"Password must be between 6 and 40 characters!"}}` |
| **Actual BE Response** | `200 \| {"error":{"password":"Password must be between 6 and 40 characters!"}}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **BE Only** - FE không validate, BE validate đúng → **nên thêm `minlength="6"` ở FE** |

---

### TC-U05: Confirm password không khớp

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate confirm password khớp với password |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=T&lastname=U&email=mm@test.com&telephone=090&password=Test1234&confirm=xyz&agree=1` |
| **FE Validate** | **Không** - Không có JS compare password vs confirm |
| **FE Behavior** | Cho phép submit bình thường |
| **Expected BE Response** | `200 \| {"error":{"confirm":"Password confirmation does not match password!"}}` |
| **Actual BE Response** | `200 \| {"redirect":"...account/success..."}` → **ĐĂNG KÝ THÀNH CÔNG!** |
| **Kết quả** | **FAIL** |
| **Phân tích** | **None** - FE không validate, BE không validate → **BUG NGHIÊM TRỌNG**: password mismatch nhưng vẫn đăng ký được |

---

### TC-U06: Bỏ trống email

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate email bắt buộc |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=T&lastname=U&email=&telephone=090&password=Test1234&confirm=Test1234&agree=1` |
| **FE Validate** | **Có** - HTML5 `required` + `type="email"` |
| **FE Behavior** | Trình duyệt chặn submit |
| **Expected BE Response** | `200 \| {"error":{"email":"E-Mail Address does not appear to be valid!"}}` |
| **Actual BE Response** | `200 \| {"error":{"email":"E-Mail Address does not appear to be valid!"}}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **Both** - FE required + BE validate |

---

### TC-U07: Bỏ trống họ tên

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate tên bắt buộc |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=&lastname=&email=no@test.com&telephone=090&password=Test1234&confirm=Test1234&agree=1` |
| **FE Validate** | **Có** - HTML5 `required` trên firstname, lastname |
| **Expected BE Response** | `200 \| {"error":{"firstname":"First Name must be between 1 and 32 characters!"}}` |
| **Actual BE Response** | `200 \| {"error":{"firstname":"First Name must be between 1 and 32 characters!"}}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **Both** - FE required + BE validate |

---

### TC-U08: Không đồng ý Privacy Policy

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate phải đồng ý Privacy Policy |
| **Request** | `POST /index.php?route=account/register.register&register_token={RT}` |
| **Data** | `customer_group_id=1&firstname=T&lastname=U&email=agree@test.com&telephone=090&password=Test1234&confirm=Test1234&agree=0` |
| **FE Validate** | **Có** - HTML5 `required` trên checkbox agree |
| **Expected BE Response** | `200 \| {"error":{"warning":"Warning: You must agree to the Privacy Policy!"}}` |
| **Actual BE Response** | `200 \| {"error":{"warning":"Warning: You must agree to the Privacy Policy!"}}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **Both** - FE checkbox required + BE validate |

---

### TC-U09: Đăng nhập đúng

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Đăng nhập với thông tin đúng |
| **Request** | `POST /index.php?route=account/login.login&login_token={LT}` |
| **Data** | `email=testcustomer@example.com&password=Test1234` |
| **FE Validate** | **Có** - HTML5 `required` trên email, password |
| **Expected BE Response** | `200 \| {"redirect":"...account/account..."}` |
| **Actual BE Response** | `200 \| {"redirect":"http://localhost/index.php?route=account/account&language=en-gb&customer_token=xxx"}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **Both** - FE required + BE xử lý đúng |

---

### TC-U10: Đăng nhập sai mật khẩu

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Đăng nhập với mật khẩu sai |
| **Request** | `POST /index.php?route=account/login.login&login_token={LT}` |
| **Data** | `email=testcustomer@example.com&password=wrongpass` |
| **FE Validate** | **Không** - FE không thể kiểm tra mật khẩu (cần gọi server) |
| **Expected BE Response** | `200 \| {"error":{"warning":"Warning: No match for E-Mail Address and/or Password."}}` |
| **Actual BE Response** | `200 \| {"error":{"warning":"Warning: No match for E-Mail Address and/or Password."}}` |
| **Kết quả** | **PASS** |
| **Phân tích** | **BE Only** - FE không kiểm tra được, BE validate → đúng |

---

### TC-U11: Truy cập account khi chưa đăng nhập

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Kiểm tra bảo vệ trang account |
| **Request** | `GET /index.php?route=account/account` (no session) |
| **FE Validate** | N/A (GET request) |
| **Expected BE Response** | `302 \| Redirect đến login` |
| **Actual BE Response** | `302 \| Redirect` |
| **Kết quả** | **PASS** |
| **Phân tích** | **BE Only** - Server redirect đúng |

---

### TC-U12: Đăng xuất

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Đăng xuất xóa session |
| **Request** | `GET /index.php?route=account/logout` |
| **FE Validate** | N/A |
| **Expected BE Response** | `302 \| Redirect` |
| **Actual BE Response** | `302 \| Redirect` |
| **Kết quả** | **PASS** |
| **Phân tích** | **BE Only** - Server xử lý đúng |

---

## 4. CART API (Storefront)

### TC-CRT01: Thêm sản phẩm vào giỏ

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Thêm sản phẩm vào giỏ hàng |
| **Request** | `POST /index.php?route=checkout/cart.add` |
| **Data** | `product_id={PID}&quantity=1` |
| **FE Validate** | **Có** - JS kiểm tra product_id trước khi gửi |
| **Expected BE Response** | `200 \| {"success":"Success: You have added ... to your shopping cart!"}` |
| **Actual BE Response** | `200 \| {"error":{"warning":"Warning: Product could not be found!"}}` |
| **Kết quả** | **FAIL** |
| **Phân tích** | **BE Issue** - Sản phẩm tồn tại trong DB nhưng BE không tìm thấy (store config issue) |

---

### TC-CRT02: Cập nhật số lượng

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Thay đổi số lượng trong giỏ |
| **Request** | `POST /index.php?route=checkout/cart.edit` |
| **Data** | `quantity[{PID}]=3` |
| **FE Validate** | **Có** - JS kiểm tra quantity > 0 |
| **Expected BE Response** | `200 \| {"success":"Success: You have modified your shopping cart!"}` |
| **Actual BE Response** | `200 \| {"redirect":"...checkout/cart"}` |
| **Kết quả** | **FAIL** |
| **Phân tích** | **BE Issue** - Response là `redirect` thay vì `success` JSON |

---

### TC-CRT03: Số lượng = 0

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Nhập số lượng = 0 |
| **Request** | `POST /index.php?route=checkout/cart.edit` |
| **Data** | `quantity[{PID}]=0` |
| **FE Validate** | **Có** - Input có `min="1"` hoặc JS chặn |
| **FE Behavior** | Không cho phép nhập 0 hoặc xóa sản phẩm |
| **Expected BE Response** | `200 \| {"success":...}` hoặc `{"error":{"warning":"Quantity must be at least 1!"}}` |
| **Actual BE Response** | `200 \| {"redirect":"...checkout/cart"}` |
| **Kết quả** | **FAIL** |
| **Phân tích** | **BE Issue** - BE không validate quantity=0, chỉ redirect |

---

### TC-CRT04: Số lượng âm

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Validate số lượng không được âm |
| **Request** | `POST /index.php?route=checkout/cart.edit` |
| **Data** | `quantity[{PID}]=-1` |
| **FE Validate** | **Có** - Input `type="number"` với `min="1"` |
| **FE Behavior** | Trình duyệt chặn nhập số âm |
| **Expected BE Response** | `200 \| {"error":{"warning":"Quantity must be greater than 0!"}}` |
| **Actual BE Response** | `200 \| {"redirect":"...checkout/cart"}` |
| **Kết quả** | **FAIL** |
| **Phân tích** | **FE Only** - FE chặn (input min), nhưng BE không validate → **LỖ HỔNG** (bypass bằng curl) |

---

### TC-CRT05: Xóa sản phẩm khỏi giỏ

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Xóa sản phẩm khỏi giỏ |
| **Request** | `POST /index.php?route=checkout/cart.remove` |
| **Data** | `key=0` |
| **FE Validate** | **Có** - JS confirm dialog |
| **Expected BE Response** | `200 \| {"success":"Success: You have modified your shopping cart!"}` |
| **Actual BE Response** | `200 \| {"redirect":"...checkout/cart"}` |
| **Kết quả** | **FAIL** |
| **Phân tích** | **BE Issue** - Response là `redirect` thay vì `success` JSON |

---

## 5. ORDER API (Admin)

### TC-ORD01: Xem danh sách đơn hàng

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Trang danh sách đơn hàng |
| **Request** | `GET /admin/index.php?route=sale/order&user_token={UT}` |
| **Expected BE Response** | `200 \| <title>Orders</title>` |
| **Actual BE Response** | `200 \| <title>Orders</title>` |
| **Kết quả** | **PASS** |
| **Phân tích** | BE trả đúng |

---

### TC-ORD02: Cập nhật trạng thái đơn

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Thay đổi trạng thái đơn hàng |
| **Request** | `POST /admin/index.php?route=sale/order.addHistory&user_token={UT}` |
| **Data** | `order_id=1&order_status_id=2&notify=0&comment=Processing` |
| **FE Validate** | **Có** - Dropdown bắt buộc chọn status |
| **Expected BE Response** | `200 \| {"success":"Success: You have modified orders!"}` |
| **Actual BE Response** | `200 \| <title>Page Not Found!</title>` |
| **Kết quả** | **FAIL** |
| **Phân tích** | **BE Issue** - Route `order.addHistory` không tồn tại trong OC 4.x |

---

### TC-ORD03: In hóa đơn

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Trang in hóa đơn |
| **Request** | `GET /admin/index.php?route=sale/order.invoice&user_token={UT}&order_id=1` |
| **Expected BE Response** | `200 \| <title>Invoice</title>` |
| **Actual BE Response** | `200 \| <title>Invoice</title>` |
| **Kết quả** | **PASS** |
| **Phân tích** | BE trả đúng |

---

### TC-ORD04: Tạo return request

| Trường | Nội dung |
|--------|----------|
| **Mô tả** | Tạo yêu cầu trả hàng |
| **Request** | `POST /admin/index.php?route=sale/returns.save&user_token={UT}` |
| **Data** | `order_id=1&firstname=Nguyen&lastname=Test&email=t@t.com&telephone=090&product=Test+Product&model=TEST-001&return_reason_id=1&opened=0&comment=Wrong+product` |
| **FE Validate** | **Có** - Form yêu cầu product, quantity, action |
| **Expected BE Response** | `200 \| {"success":"Success: You have modified returns!"}` |
| **Actual BE Response** | `200 \| {"error":{"product":"Product not found!","quantity":"Return quantity must be at least 1!","action":"You must select a return action!"}}` |
| **Kết quả** | **FAIL** |
| **Phân tích** | **BE Only** - FE có form đầy đủ, nhưng khi gọi API trực tiếp thiếu field → BE trả lỗi đúng (return cần thêm field `product`, `quantity`, `action`) |

---

## Tổng kết

| Module | Pass | Fail | Tổng |
|--------|------|------|------|
| Product API | 3 | 4 | 7 |
| Category API | 1 | 1 | 2 |
| Customer API | 9 | 1 | 10 |
| Cart API | 0 | 5 | 5 |
| Order API | 2 | 2 | 4 |
| **Tổng** | **15** | **13** | **28** |
| **Tỷ lệ Pass** | **54%** | | |

---

## Phân loại theo Validation Layer

### Both (FE + BE đều validate) - 11 test

| ID | Test | FE | BE | Status |
|----|------|----|----|--------|
| P-02 | Empty name | required | JSON error | PASS |
| P-03 | Empty model | required | JSON error | PASS |
| CAT-02 | Empty category name | required | JSON error | PASS |
| U-01 | Register valid | required | redirect | PASS |
| U-02 | Invalid email | type="email" | JSON error | PASS |
| U-06 | Empty email | required | JSON error | PASS |
| U-07 | Empty name | required | JSON error | PASS |
| U-08 | Agree=0 | required | JSON error | PASS |
| U-09 | Login correct | required | redirect | PASS |
| P-07 | Delete product | confirm dialog | JSON success | PASS |
| ORD-01 | Order list | N/A | HTML | PASS |

### BE Only (FE không validate, BE có) - 4 test

| ID | Test | FE | BE | Status | Ưu tiên fix FE |
|----|------|----|----|--------|----------------|
| P-06 | Long name >255 | Không | JSON error | PASS | Thêm `maxlength="255"` |
| U-03 | Duplicate email | Không | JSON error | PASS | OK (cần server check) |
| U-04 | Short password | Không | JSON error | PASS | Thêm `minlength="6"` |
| U-10 | Wrong password | Không | JSON error | PASS | OK (cần server check) |

### FE Only (FE có validate, BE không) - 1 test

| ID | Test | FE | BE | Status | Lỗ hổng |
|----|------|----|----|--------|---------|
| CRT-04 | Negative qty | input min | Không | FAIL | **Bypass bằng curl** |

### None (Cả FE + BE đều không validate) - 1 test

| ID | Test | FE | BE | Status | Bug nghiêm trọng |
|----|------|----|----|--------|------------------|
| U-05 | Password mismatch | Không | Không | FAIL | **Đăng ký được dù password != confirm** |

### BE Crash (Backend lỗi) - 7 test

| ID | Test | Nguyên nhân |
|----|------|-------------|
| P-01 | Add product valid | Thiếu `product_seo_url`, `width`, `height`, `image` |
| P-04 | Negative price | Thiếu field → crash |
| P-05 | Negative quantity | Thiếu field → crash |
| CAT-01 | Add category valid | Thiếu `category_seo_url`, `meta_description` |
| CRT-01 | Add to cart | "Product could not be found!" |
| ORD-02 | Update order status | Route `order.addHistory` không tồn tại |
| ORD-04 | Create return | Thiếu field `product`, `quantity`, `action` |

### Response Format Issue - 4 test

| ID | Test | Expected | Actual |
|----|------|----------|--------|
| CRT-02 | Update qty | `{"success":...}` | `{"redirect":...}` |
| CRT-03 | Qty = 0 | `{"success":...}` | `{"redirect":...}` |
| CRT-05 | Remove item | `{"success":...}` | `{"redirect":...}` |

---

## Bug phát hiện (sắp xếp theo mức độ)

| # | Mức độ | Loại | Bug |
|---|--------|------|-----|
| 1 | **Critical** | None | `register.register` không validate password mismatch → đăng ký được dù confirm sai |
| 2 | **Critical** | BE Crash | `product.save` thiếu validation field bắt buộc → PHP Error |
| 3 | **Critical** | BE Crash | `category.save` thiếu validation field bắt buộc → PHP Error |
| 4 | **High** | BE Crash | `cart.add` trả "Product not found" dù sản phẩm tồn tại |
| 5 | **High** | BE Crash | `order.addHistory` route không tồn tại trong OC 4.x |
| 6 | **High** | BE Crash | `returns.save` thiếu validation field |
| 7 | **Medium** | FE Only | Cart `quantity` âm chỉ validate ở FE (input min), BE không kiểm tra |
| 8 | **Medium** | BE Only | Password length chỉ validate ở BE, FE thiếu `minlength` |
| 9 | **Medium** | BE Only | Product name length chỉ validate ở BE, FE thiếu `maxlength` |
| 10 | **Low** | Format | Cart API trả `redirect` thay vì `success/error` JSON |
