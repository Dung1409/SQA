# TÀI LIỆU API - OPENCART 4.1.0.3

**Ngày:** 2026-06-02 | **Môi trường:** Docker (PHP 8.2, MySQL 5.7, Apache)

---

## QUY TẮC RESPONSE QUAN TRỌNG

> **OpenCart LUÔN trả HTTP 200 cho tất cả JSON endpoint.**
> Phân biệt thành công / thất bại qua **JSON body**, KHÔNG phải status code.

### 2 loại JSON body:

| Loại | Thành công | Thất bại |
|------|-----------|----------|
| **Nested error** (form validation) | `{"success":"..."}` | `{"error":{"warning":"...","field":"..."},"warning":"..."}` |
| **Flat string** (simple action) | `{"success":"..."}` | `{"error":"..."}` |

### 2 loại success format:

| Context | Success JSON |
|---------|-------------|
| Admin save/create | `{"success":"...","product_id":65}` hoặc `{"success":"...","category_id":3}` |
| Storefront form (login/register) | `{"redirect":"http://...account/success?customer_token=xxx"}` |

### `redirect` key có 2 nghĩa:

| Trường hợp | Ý nghĩa |
|------------|---------|
| `redirect` + không có `error` | Thành công → chuyển hướng |
| `redirect` + có `error` | Thất bại → chuyển hướng về form |
| `redirect` (cart.edit/remove) | Giỏ hàng trống → chuyển hướng |

### HTTP Status Code thực tế trong OpenCart:

| Code | Khi nào | Ở đâu |
|------|---------|-------|
| **200** | Mọi JSON response | Tất cả controller |
| **302** | Redirect (logout, chưa login) | `$this->response->redirect()` |
| **403** | API authentication sai | `catalog/controller/startup/api.php` |
| **401** | Admin permission denied (page load) | `admin/controller/error/permission.php` |
| **404** | Trang không tồn tại | `catalog/controller/error/not_found.php` |

---

**Base URL:**
- Storefront: `http://localhost`
- Admin: `http://localhost/admin`

**Authentication:**
- Admin: `user_token={UT}` (lấy sau khi login)
- Storefront: `customer_token={CT}` hoặc session cookie
- Register: `register_token={RT}` (lấy từ form register)
- Login: `login_token={LT}` (lấy từ form login)

---

# CHỨC NĂNG 1: PRODUCT & CATEGORY (Quản lý Sản phẩm & Danh mục)

---

## 1.1. Thêm / Sửa sản phẩm

```
POST /admin/index.php?route=catalog/product.save&user_token={UT}
```

### Data (application/x-www-form-urlencoded)

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `product_id` | No* | ID sản phẩm (*bắt buộc khi sửa) | `65` |
| `product_description[1][name]` | Yes | Tên sản phẩm (1-255 ký tự) | `iPhone+15+Pro` |
| `product_description[1][meta_title]` | Yes | Meta tag title | `iPhone+15+Pro` |
| `product_description[1][description]` | No | Mô tả chi tiết (HTML) | `Smartphone+Apple` |
| `model` | Yes | Mã sản phẩm (1-64 ký tự) | `IPHONE-001` |
| `price` | Yes | Giá (>= 0, thập phân OK) | `999.99` |
| `quantity` | Yes | Số lượng tồn kho (>= 0) | `100` |
| `minimum` | No | Số lượng tối thiểu khi đặt | `1` |
| `subtract` | No | Trừ tồn kho (0/1) | `1` |
| `stock_status_id` | No | Trạng thái tồn kho | `7` |
| `status` | Yes | Bật/tắt (0/1) | `1` |
| `product_store[]=0` | Yes | Store áp dụng | `0` |
| `product_category[]` | No | ID danh mục (array) | `1` |
| `product_seo_url[0][1]` | **Yes*** | SEO URL (- thay space, unique) | `iphone-15-pro` |
| `image` | No | Đường dẫn ảnh | `catalog/demo/macbook.jpg` |
| `length` | No | Chiều dài | `10` |
| `width` | No | Chiều rộng | `5` |
| `height` | No | Chiều cao | `2` |
| `weight` | No | Trọng lượng | `0.5` |
| `length_class_id` | No | Đơn vị chiều dài | `1` |
| `weight_class_id` | No | Đơn vị trọng lượng | `1` |
| `requires_shipping` | No | Yêu cầu vận chuyển (0/1) | `1` |

> *`product_seo_url[0][1]` nếu thiếu sẽ gây PHP crash (bug OpenCart 4.x — controller không check `isset()`)

### Response - Thành công (HTTP 200)

```json
{
  "success": "Success: You have modified products!",
  "product_id": 66
}
```

### Response - Thất bại — Validation error (HTTP 200)

```json
{
  "error": {
    "name_1": "Product Name must be greater than 1 and less than 255 characters!",
    "warning": "Warning: Please check the form carefully for errors!"
  },
  "warning": "Warning: Please check the form carefully for errors!"
}
```

### Response - Thất bại — Permission denied (HTTP 200)

```json
{
  "error": {
    "warning": "Warning: You do not have permission to modify products!"
  }
}
```

### Response - Thất bại — Thiếu product_seo_url / BUG (HTTP 200)

```
PHP Warning: Undefined array key "product_seo_url" in .../product.php
PHP Warning: DB::escape() expects parameter 1 to be string, null given
```

---

## 1.2. Sao chép sản phẩm

```
POST /admin/index.php?route=catalog/product.copy&user_token={UT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `selected[]` | Yes | ID sản phẩm cần copy (array) | `65` |

### Response - Thành công (HTTP 200)

```json
{"success": "Success: You have modified products!"}
```

### Response - Thất bại (HTTP 200)

```json
{"error": "Warning: You do not have permission to modify products!"}
```

---

## 1.3. Xóa sản phẩm

```
POST /admin/index.php?route=catalog/product.delete&user_token={UT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `selected[]` | Yes | ID sản phẩm cần xóa (array) | `65` |

### Response - Thành công (HTTP 200)

```json
{"success": "Success: You have modified products!"}
```

### Response - Thất bại — Permission (HTTP 200)

```json
{"error": "Warning: You do not have permission to modify products!"}
```

> **Lưu ý:** `delete()` dùng `$json['error']` dạng **flat string**, khác với `save()` dùng `$json['error']['warning']` dạng nested.

---

## 1.4. Tìm kiếm / Lọc sản phẩm

```
GET /admin/index.php?route=catalog/product&user_token={UT}&{filter_params}
```

### Filter Params

| Param | Mô tả | Ví dụ |
|-------|-------|-------|
| `filter_name` | Tìm theo tên | `filter_name=iPhone` |
| `filter_model` | Tìm theo model | `filter_model=IPHONE-001` |
| `filter_status` | Lọc theo trạng thái (0/1) | `filter_status=1` |
| `filter_category_id` | Lọc theo danh mục | `filter_category_id=1` |
| `page` | Trang | `page=1` |
| `limit` | Số kết quả/trang | `limit=10` |

### Response (HTTP 200)

```
HTML trang Products (danh sách sản phẩm khớp filter)
```

### Bug: `filter_model` gây PHP Error

```
PHP Warning: getDiscounts() expects parameter 1 to be int, null given
```

---

## 1.5. Xem form thêm/sửa sản phẩm

```
GET /admin/index.php?route=catalog/product.form&user_token={UT}
```

### Response (HTTP 200)

```
HTML form chứa tabs: General, Multilingual, Image, Price, Links,
Specification, Attribute, Discount, Option, Recurring, Design
```

---

## 1.6. Image Manager

```
GET /admin/index.php?route=common/filemanager&user_token={UT}
```

### Response (HTTP 200)

```
HTML modal "Image Manager"
```

---

## 1.7. Thêm / Sửa danh mục

```
POST /admin/index.php?route=catalog/category.save&user_token={UT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `category_id` | No* | ID danh mục (*bắt buộc khi sửa) | `1` |
| `category_description[1][name]` | Yes | Tên danh mục (1-255 ký tự) | `Desktops` |
| `category_description[1][meta_title]` | Yes | Meta tag title | `Desktops` |
| `category_description[1][description]` | No | Mô tả | `Desktop+computers` |
| `status` | Yes | Bật/tắt (0/1) | `1` |
| `sort_order` | No | Thứ tự sắp xếp | `0` |
| `category_store[]=0` | Yes | Store áp dụng | `0` |
| `category_seo_url[0][1]` | **Yes*** | SEO URL | `desktops` |

> *Thiếu `category_seo_url` → PHP crash (bug giống product)

### Response - Thành công (HTTP 200)

```json
{
  "success": "Success: You have modified categories!",
  "category_id": 5
}
```

### Response - Thất bại — Validation (HTTP 200)

```json
{
  "error": {
    "name_1": "Category Name must be between 1 and 255 characters!",
    "warning": "Warning: Please check the form carefully for errors!"
  }
}
```

### Response - Thất bại — Thiếu seo_url / BUG (HTTP 200)

```
PHP Warning: DB::escape() expects parameter 1 to be string, null given
```

---

## 1.8. Sửa thứ tự danh mục (Repair)

```
POST /admin/index.php?route=catalog/category.repair&user_token={UT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `category_id` | Yes | ID danh mục | `1` |
| `parent_id` | Yes | ID danh mục cha (0 = root) | `0` |

### Response - Thành công (HTTP 200)

```json
{"success": "Success: You have modified categories!"}
```

### Response - Thất bại (HTTP 200)

```json
{"error": "Warning: You do not have permission to modify categories!"}
```

---

## 1.9. Xóa danh mục

```
POST /admin/index.php?route=catalog/category.delete&user_token={UT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `selected[]` | Yes | ID danh mục cần xóa (array) | `1` |

### Response - Thành công (HTTP 200)

```json
{"success": "Success: You have modified categories!"}
```

### Response - Thất bại (HTTP 200)

```json
{"error": "Warning: You do not have permission to modify categories!"}
```

---

# CHỨC NĂNG 2: CUSTOMER ACCOUNT (Tài khoản Khách hàng)

---

## 2.1. Đăng ký tài khoản

```
POST /index.php?route=account/register.register&register_token={RT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `customer_group_id` | Yes | Nhóm khách hàng | `1` |
| `firstname` | Yes | Họ | `Nguyen` |
| `lastname` | Yes | Tên | `Van+Test` |
| `email` | Yes | Email (hợp lệ, chưa đăng ký) | `newuser@test.com` |
| `telephone` | Yes | Số điện thoại | `0909123456` |
| `password` | Yes | Mật khẩu | `Test1234` |
| `confirm` | Yes | Xác nhận mật khẩu | `Test1234` |
| `agree` | Yes | Đồng ý điều khoản (1) | `1` |

### Response - Thành công (HTTP 200)

```json
{
  "redirect": "http://localhost/index.php?route=account/success&language=en-gb&customer_token=abc123"
}
```

> **Lưu ý:** Không có key `success`. Thành công được xác nhận bằng `redirect` đến `account/success`.

### Response - Thất bại — Email sai định dạng (HTTP 200)

```json
{
  "error": {
    "email": "E-Mail Address does not appear to be valid!"
  }
}
```

### Response - Thất bại — Email đã tồn tại (HTTP 200)

```json
{
  "error": {
    "email": "E-Mail Address is already registered!",
    "warning": "Warning: E-Mail Address is already registered!"
  }
}
```

### Response - Thất bại — Token không hợp lệ (HTTP 200)

```json
{
  "redirect": "http://localhost/index.php?route=account/register&language=en-gb"
}
```

> **BUG:** Password quá ngắn, confirm không khớp → vẫn trả `redirect` thành công (không validate BE).

---

## 2.2. Đăng nhập

```
POST /index.php?route=account/login.login&login_token={LT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `email` | Yes | Email đã đăng ký | `testcustomer@example.com` |
| `password` | Yes | Mật khẩu | `Test1234` |

### Response - Thành công (HTTP 200)

```json
{
  "redirect": "http://localhost/index.php?route=account/account&language=en-gb&customer_token=abc123"
}
```

> Không có key `success`. Thành công = `redirect` chứa `customer_token`.

### Response - Thất bại — Sai thông tin (HTTP 200)

```json
{
  "error": {
    "warning": "Warning: No match for E-Mail Address and/or Password."
  }
}
```

### Response - Thất bại — Quá nhiều lần thử (HTTP 200)

```json
{
  "error": {
    "warning": "Warning: Your account has exceeded allowed number of login attempts. Please try again in 1 hour."
  }
}
```

### Response - Thất bại — Token không hợp lệ (HTTP 200)

```json
{
  "redirect": "http://localhost/index.php?route=account/login&language=en-gb"
}
```

---

## 2.3. Quên mật khẩu

```
POST /index.php?route=account/forgotten.save
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `email` | Yes | Email đã đăng ký | `testcustomer@example.com` |

### Response - Thành công (HTTP 200)

```json
{
  "redirect": "http://localhost/index.php?route=account/login&language=en-gb"
}
```

> Không có key `success`. Thành công = redirect về trang login.

### Response - Thất bại — Email không tồn tại (HTTP 200)

```json
{
  "error": {
    "warning": "Warning: The E-Mail Address was not found in our records, please try again."
  }
}
```

---

## 2.4. Đăng xuất

```
GET /index.php?route=account/logout
```

### Response (HTTP 302)

```
Location: http://localhost/index.php?route=account/login&language=en-gb
```

> Logout trả **HTTP 302 redirect**, không trả JSON.

---

## 2.5. Truy cập trang Account (khi chưa đăng nhập)

```
GET /index.php?route=account/account
```

### Response (HTTP 302)

```
Location: http://localhost/index.php?route=account/login&language=en-gb
```

> Chưa đăng nhập → 302 redirect về login. Bảo vệ đúng.

---

## 2.6. Customer truy cập Admin

```
GET /admin/
```

### Response (HTTP 200)

```
HTML trang đăng nhập Admin (không cho phép truy cập)
```

> Customer session không có `user_token` → hiển thị form login admin.

---

# CHỨC NĂNG 3: CART & CHECKOUT (Giỏ hàng & Thanh toán)

---

## 3.1. Thêm sản phẩm vào giỏ

```
POST /index.php?route=checkout/cart.add
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `product_id` | Yes | ID sản phẩm | `65` |
| `quantity` | Yes | Số lượng | `1` |

### Response - Thành công (HTTP 200)

```json
{
  "success": "Success: You have added <a href=\"http://localhost/iphone\">iPhone</a> to your <a href=\"http://localhost/index.php?route=checkout/cart\">shopping cart</a>!"
}
```

### Response - Thất bại — Sản phẩm không tồn tại (HTTP 200)

```json
{
  "error": {
    "warning": "Warning: Product could not be found!"
  },
  "redirect": "http://localhost/index.php?route=product/product&product_id=65&language=en-gb"
}
```

> **Lưu ý:** Có cả `error` lẫn `redirect`. `redirect` ở đây KHÔNG nghĩa là thành công.

### Response - Thất bại — Option thiếu (HTTP 200)

```json
{
  "error": {
    "option_123": "Please select product option!"
  }
}
```

---

## 3.2. Cập nhật số lượng trong giỏ

```
POST /index.php?route=checkout/cart.edit
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `quantity[{product_id}]` | Yes | Số lượng mới | `3` |

### Response - Thành công (HTTP 200)

```json
{
  "success": "Success: You have modified your shopping cart!"
}
```

### Response - Giỏ hàng trống (HTTP 200)

```json
{
  "redirect": "http://localhost/index.php?route=checkout/cart&language=en-gb"
}
```

> **Thực tế:** OpenCart trả `redirect` (không có `success`) khi giỏ trống hoặc sau khi sửa. Đây là hành vi bình thường, không phải bug.

---

## 3.3. Số lượng = 0

```
POST /index.php?route=checkout/cart.edit
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `quantity[{product_id}]` | Yes | Số lượng = 0 | `0` |

### Response (HTTP 200)

```json
{
  "redirect": "http://localhost/index.php?route=checkout/cart&language=en-gb"
}
```

> Qty = 0 → xóa sản phẩm khỏi giỏ, redirect về cart.

---

## 3.4. Số lượng âm

```
POST /index.php?route=checkout/cart.edit
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `quantity[{product_id}]` | Yes | Số lượng âm | `-1` |

### Response — Mong muốn (HTTP 200)

```json
{
  "error": {
    "warning": "Quantity must be greater than 0!"
  }
}
```

### Response — Thực tế (HTTP 200)

```json
{
  "redirect": "http://localhost/index.php?route=checkout/cart&language=en-gb"
}
```

> **BUG:** BE không validate số lượng âm. FE chặn bằng `input min="0"` nhưng API không kiểm tra.

---

## 3.5. Xóa sản phẩm khỏi giỏ

```
POST /index.php?route=checkout/cart.remove
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `key` | Yes | Key của item trong giỏ | `0` |

### Response - Thành công (HTTP 200)

```json
{
  "success": "Success: You have modified your shopping cart!"
}
```

---

## 3.6. Xem trang Checkout

```
GET /index.php?route=checkout/checkout
```

### Response (HTTP 200)

```
HTML trang Checkout (payment address, shipping method, payment method)
```

---

## 3.7. Áp dụng mã giảm giá

```
POST /index.php?route=checkout/coupon
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `coupon` | Yes | Mã giảm giá | `TESTCOUPON` |

### Response - Thành công (HTTP 200)

```json
{
  "success": "Success: Your coupon discount has been applied!"
}
```

### Response - Thất bại (HTTP 200)

```json
{
  "error": {
    "warning": "Warning: Coupon is either invalid, expired or reached its usage limit!"
  }
}
```

---

# CHỨC NĂNG 4: ORDERS & RETURNS (Đơn hàng & Trả hàng)

---

## 4.1. Xem danh sách đơn hàng

```
GET /admin/index.php?route=sale/order&user_token={UT}
```

### Response (HTTP 200)

```
HTML trang Orders (danh sách đơn hàng)
```

---

## 4.2. Lọc đơn hàng

```
GET /admin/index.php?route=sale/order&user_token={UT}&{filter_params}
```

### Filter Params

| Param | Mô tả | Ví dụ |
|-------|-------|-------|
| `filter_order_id` | Theo Order ID | `filter_order_id=1` |
| `filter_customer` | Theo tên KH | `filter_customer=Nguyen` |
| `filter_order_status` | Theo trạng thái | `filter_order_status=2` |
| `filter_date_added` | Theo ngày tạo | `filter_date_added=2026-06-01` |
| `filter_total` | Theo tổng tiền | `filter_total=100` |

### Response (HTTP 200)

```
HTML trang Orders với kết quả lọc
```

---

## 4.3. Xem chi tiết đơn hàng

```
GET /admin/index.php?route=sale/order.info&user_token={UT}&order_id={order_id}
```

### Response (HTTP 200)

```
HTML trang chi tiết: customer info, products, payment/shipping, totals, order history
```

> **BUG:** PHP Deprecated `nl2br(): Passing null to parameter #1` khi comment rỗng.

---

## 4.4. Tạo hóa đơn (Invoice No)

```
POST /admin/index.php?route=sale/order.createInvoiceNo&user_token={UT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `order_id` | Yes | ID đơn hàng | `1` |

### Response - Thành công (HTTP 200)

```json
{
  "success": "Success: You have modified orders!",
  "invoice_no": "INV-001-0001"
}
```

### Response - Thất bại (HTTP 200)

```json
{"error": "Warning: You do not have permission to modify orders!"}
```

---

## 4.5. Thêm điểm thưởng (Reward)

```
POST /admin/index.php?route=sale/order.addReward&user_token={UT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `order_id` | Yes | ID đơn hàng | `1` |
| `reward` | Yes | Số điểm thưởng | `100` |

### Response - Thành công (HTTP 200)

```json
{"success": "Success: You have modified order rewards!"}
```

### Response - Thất bại (HTTP 200)

```json
{"error": "Warning: You do not have permission to modify orders!"}
```

---

## 4.6. Cập nhật trạng thái đơn hàng (Order History)

```
POST /admin/index.php?route=sale/order.call&user_token={UT}
```

> **QUAN TRỌNG:** Route `sale/order.addHistory` **KHÔNG TỒN TẠI** trong OC 4.x.
> Đúng route là `sale/order.call`, controller sẽ proxy request đến storefront API `api/order` với `call=history_add`.

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `order_id` | Yes | ID đơn hàng | `1` |
| `order_status_id` | Yes | ID trạng thái mới | `2` |
| `notify` | No | Gửi thông báo cho KH (0/1) | `0` |
| `comment` | No | Ghi chú | `Processing` |

### order_status_id values

| ID | Trạng thái |
|----|-----------|
| 1 | Pending |
| 2 | Processing |
| 3 | Shipped |
| 5 | Complete |
| 7 | Canceled |
| 8 | Denied |
| 9 | Canceled Reversal |
| 10 | Failed |
| 11 | Refunded |
| 12 | Reversed |

### Response - Thành công (HTTP 200)

```json
{"success": "Success: You have modified orders!"}
```

### Response - Thất bại (HTTP 200)

```json
{"error": "Warning: You do not have permission to modify orders!"}
```

> Nếu gọi sai route `sale/order.addHistory` → trả HTML "Page Not Found!" (HTTP 200, không phải 404).

---

## 4.7. Xóa đơn hàng

```
POST /admin/index.php?route=sale/order.delete&user_token={UT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `selected[]` | Yes | ID đơn hàng cần xóa (array) | `1` |

### Response - Thành công (HTTP 200)

```json
{"success": "Success: You have modified orders!"}
```

### Response - Thất bại (HTTP 200)

```json
{"error": "Warning: You do not have permission to modify orders!"}
```

---

## 4.8. In hóa đơn

```
GET /admin/index.php?route=sale/order.invoice&user_token={UT}&order_id={order_id}
```

### Response (HTTP 200)

```
HTML trang Invoice (có thể in)
```

---

## 4.9. Tạo yêu cầu trả hàng

```
POST /admin/index.php?route=sale/returns.save&user_token={UT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `return_id` | No* | ID return (*bắt buộc khi sửa) | `1` |
| `order_id` | Yes | ID đơn hàng | `1` |
| `firstname` | Yes | Họ khách hàng | `Nguyen` |
| `lastname` | Yes | Tên khách hàng | `Van+Test` |
| `email` | Yes | Email khách hàng | `testcustomer@example.com` |
| `telephone` | Yes | SĐT khách hàng | `0909123456` |
| `product` | Yes | Tên sản phẩm trả | `Test+Product` |
| `model` | Yes | Model sản phẩm | `TEST-001` |
| `quantity` | Yes | Số lượng trả (>= 1) | `1` |
| `return_reason_id` | Yes | Lý do trả hàng | `1` |
| `action` | Yes | Xử lý | `1` |
| `opened` | Yes | Đã mở hộp (0/1) | `0` |
| `comment` | No | Ghi chú | `Wrong+product` |

### return_reason_id values

| ID | Lý do |
|----|-------|
| 1 | Dead On Arrival |
| 2 | Faulty |
| 3 | Order Error |
| 4 | Other |
| 5 | Received Wrong Product |

### action values

| ID | Xử lý |
|----|-------|
| 1 | Refund (Hoàn tiền) |
| 2 | Replacement (Đổi hàng) |
| 3 | Credit (Ghi có) |

### Response - Thành công (HTTP 200)

```json
{
  "success": "Success: You have modified returns!",
  "return_id": 1
}
```

### Response - Thất bại — Validation (HTTP 200)

```json
{
  "error": {
    "firstname": "First Name must be between 1 and 32 characters!",
    "product": "Product not found!",
    "quantity": "Return quantity must be at least 1!",
    "action": "You must select a return action!",
    "warning": "Warning: Please check the form carefully for errors!"
  }
}
```

---

## 4.10. Xem / Sửa chi tiết trả hàng

```
GET /admin/index.php?route=sale/returns.form&user_token={UT}&return_id={return_id}
```

### Response (HTTP 200)

```
HTML form chi tiết trả hàng
```

---

## 4.11. Xóa trả hàng

```
POST /admin/index.php?route=sale/returns.delete&user_token={UT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `selected[]` | Yes | ID return cần xóa (array) | `1` |

### Response - Thành công (HTTP 200)

```json
{"success": "Success: You have modified returns!"}
```

### Response - Thất bại (HTTP 200)

```json
{"error": "Warning: You do not have permission to modify returns!"}
```

---

## 4.12. Thêm lịch sử trả hàng

```
POST /admin/index.php?route=sale/returns.addHistory&user_token={UT}
```

### Data

| Field | Bắt buộc | Mô tả | Ví dụ |
|-------|----------|-------|-------|
| `return_id` | Yes | ID trả hàng | `1` |
| `return_action_id` | Yes | ID hành động | `2` |
| `notify` | No | Thông báo KH (0/1) | `0` |
| `comment` | No | Ghi chú | `Processing return` |

### Response - Thành công (HTTP 200)

```json
{"success": "Success: You have modified returns!"}
```

### Response - Thất bại (HTTP 200)

```json
{"error": "Warning: You do not have permission to modify returns!"}
```

---

# TỔNG HỢP BUG API

| # | Mức độ | API | Bug | Ảnh hưởng |
|---|--------|-----|-----|-----------|
| 1 | **Critical** | `product.save` | Thiếu `product_seo_url` → PHP crash (không trả JSON) | Không thể thêm SP qua API nếu thiếu field |
| 2 | **Critical** | `category.save` | Thiếu `category_seo_url` → PHP crash | Không thể thêm danh mục qua API |
| 3 | **High** | `register.register` | Không validate password length/confirm | Đăng ký được với password任意長度 |
| 4 | **High** | `cart.add` | "Product could not be found!" dù SP tồn tại | Không thể thêm vào giỏ qua API |
| 5 | **High** | `sale/order.addHistory` | Route không tồn tại (đúng: `sale/order.call`) | Gọi nhầm route → 404 |
| 6 | **High** | `returns.save` | Thiếu validation field `action` | Không rõ cách gửi đúng |
| 7 | **Medium** | `product` filter | `filter_model` gây PHP Error | Không filter được theo model |
| 8 | **Medium** | `order.info` | PHP Deprecated `nl2br() null` | Trang chi tiết đơn có warning |
| 9 | **Medium** | `cart.edit` | BE không validate số lượng âm | FE chặn nhưng API bypass được |
| 10 | **Low** | `account/forgotten` | Route đúng: `account/forgotten.save` | Route cũ `account/forgotten` không tồn tại |

---

# CURL EXAMPLES

## Đăng nhập Admin

```bash
# Bước 1: Lấy login_token
LT=$(curl -s -c cookies.txt -L "http://localhost/admin/" \
  | grep -o 'login_token=[a-f0-9]*' | head -1 | cut -d= -f2)

# Bước 2: Đăng nhập → lấy user_token
UT=$(curl -s -c cookies.txt -b cookies.txt -L \
  -d "username=admin&password=admin" \
  "http://localhost/admin/index.php?route=common/login.login&login_token=${LT}" \
  | grep -o 'user_token=[a-f0-9]*' | cut -d= -f2)

echo "User Token: $UT"
```

## Thêm sản phẩm iPhone

```bash
curl -s -b cookies.txt -X POST \
  "http://localhost/admin/index.php?route=catalog/product.save&user_token=${UT}" \
  -d "product_description[1][name]=iPhone \
      &product_description[1][meta_title]=iPhone \
      &model=IPHONE-001 \
      &price=999 \
      &quantity=100 \
      &status=1 \
      &product_store[]=0 \
      &product_seo_url[0][1]=iphone \
      &length_class_id=1 \
      &weight_class_id=1"
```

## Đăng ký tài khoản

```bash
RT=$(curl -s -c sf_cookies.txt "http://localhost/index.php?route=account/register" \
  | grep -o 'register_token=[a-f0-9]*' | head -1 | cut -d= -f2)

curl -s -c sf_cookies.txt -b sf_cookies.txt -X POST \
  "http://localhost/index.php?route=account/register.register&register_token=${RT}" \
  -d "customer_group_id=1 \
      &firstname=Nguyen \
      &lastname=Van+Test \
      &email=newuser@test.com \
      &telephone=0909123456 \
      &password=Test1234 \
      &confirm=Test1234 \
      &agree=1"
```

## Cập nhật trạng thái đơn hàng (route đúng)

```bash
curl -s -b cookies.txt -X POST \
  "http://localhost/admin/index.php?route=sale/order.call&user_token=${UT}" \
  -d "order_id=1&order_status_id=2&notify=0&comment=Processing"
```
