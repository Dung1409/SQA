# KẾ HOẠCH KIỂM THỬ OPENCART 4.1.0.3
## UI (Giao diện) & API

**Dự án:** Bài tập lớn môn Đảm bảo Chất lượng Phần mềm  
**Hệ thống:** OpenCart 4.1.0.3  
**Nhóm:** 4 thành viên  
**Ngày lập:** 2026-06-02  

---

# PHẦN 1: TỔNG QUAN DỰ ÁN

## 1.1. Mục tiêu kiểm thử

| STT | Mục tiêu | Mô tả |
|-----|----------|-------|
| 1 | Kiểm tra chức năng | Đảm bảo 4 module hoạt động đúng theo yêu cầu |
| 2 | Tìm lỗi | Phát hiện bug, lỗ hổng bảo mật, lỗi xử lý |
| 3 | Đánh giá chất lượng | Đưa ra nhận xét về mức độ ổn định của hệ thống |
| 4 | Đưa ra khuyến nghị | Đề xuất cải thiện cho nhà phát triển |

## 1.2. Phạm vi kiểm thử

### Module được kiểm thử

| STT | Module | Thành viên | Test Case | ID Prefix |
|-----|--------|------------|-----------|-----------|
| 1 | Product & Category (Admin Catalog) | TV1 | 35 | P-01 → P-35 |
| 2 | Customer Account (Register/Login/Address) | TV2 | 33 | C-01 → C-33 |
| 3 | Cart & Checkout | TV3 | 28 | O-01 → O-28 |
| 4 | Orders & Returns (Admin Sales) | TV4 | 31 | S-01 → S-31 |
| 5 | API (Tất cả module) | Cả nhóm | 34 | TC-P/CAT/U/CRT/ORD |
| **Tổng** | | | **161** | |

### Module KHÔNG kiểm thử

- Payment Gateway (thanh toán thật)
- Shipping methods (vận chuyển thật)
- Extension/Plugin của bên thứ ba
- Multi-store
- Email sending (chỉ kiểm tra logic, không kiểm tra email thật)

## 1.3. Môi trường kiểm thử

| Thành phần | Thông số |
|------------|----------|
| Hệ điều hành | Windows 11 |
| Docker | Docker Desktop |
| Web Server | Apache (PHP 8.2) |
| Database | MySQL 5.7 |
| Port Web | 80 |
| Port MySQL (host) | 3307 |
| Port Adminer | 8080 |
| URL Store | http://localhost |
| URL Admin | http://localhost/admin |
| Tài khoản Admin | admin / admin |
| Database Tool | http://localhost:8080 |

## 1.4. Kết quả hiện tại

| Loại test | Tổng | Pass | Fail | Skip | Tỷ lệ pass |
|-----------|------|------|------|------|------------|
| UI Test | 127 | 90 | 20 | 17 | 82% |
| API Test | 34 | 16 | 18 | — | 47% |
| **Tổng** | **161** | **106** | **38** | **17** | **74%** |

---

# PHẦN 2: KIỂM THỬ GIAO DIỆN (UI TESTING)

## 2.1. Tổng quan UI Test

### 2.1.1. Định nghĩa
Kiểm thử giao diện người dùng thông qua trình duyệt, mô phỏng hành vi người dùng thật (click, nhập liệu, submit form).

### 2.1.2. Công cụ sử dụng
- **Curl-based automation** (script bash) — giả lập HTTP request như trình duyệt
- **Manual testing** — kiểm tra trực quan trên trình duyệt
- **Docker** — môi trường cô lập, dễ reset

### 2.1.3. Quy ước test case UI

Mỗi test case bao gồm:
```
ID         : Mã định danh (P-01, C-01, O-01, S-01)
Mục tiêu   : Mô tả chức năng cần kiểm tra
Tiền điều kiện : Trạng thái hệ thống trước khi test
Các bước   : Hướng dẫn từng bước thực hiện
Kết quả mong đợi : Kết quả kỳ vọng
Kết quả thực tế  : Kết quả khi chạy test (Pass/Fail)
```

---

## 2.2. Module 1: Product & Category (TV1)

### 2.2.1. Danh sách test case

| ID | Test Case | Loại | Kết quả |
|----|-----------|------|---------|
| P-01 | Thêm sản phẩm hợp lệ | Positive | — |
| P-02 | Bỏ trống tên sản phẩm | Negative | — |
| P-03 | Bỏ trống model | Negative | — |
| P-04 | Nhập giá âm | Negative | — |
| P-05 | Nhập số lượng âm | Negative | — |
| P-06 | Tên sản phẩm > 255 ký tự | Boundary | — |
| P-07 | Model > 64 ký tự | Boundary | — |
| P-08 | Chọn danh mục cho sản phẩm | Functional | — |
| P-09 | Chọn nhà sản xuất | Functional | — |
| P-10 | Upload hình ảnh sản phẩm | Functional | — |
| P-11 | Thêm SEO URL | Functional | — |
| P-12 | Sửa sản phẩm | Functional | — |
| P-13 | Xóa sản phẩm | Functional | — |
| P-14 | Copy sản phẩm | Functional | — |
| P-15 | Tìm kiếm sản phẩm | Functional | — |
| P-16 | Lọc sản phẩm theo danh mục | Functional | — |
| P-17 | Sắp xếp sản phẩm | Functional | — |
| P-18 | Phân trang sản phẩm | Functional | — |
| P-19 | Thêm danh mục hợp lệ | Positive | — |
| P-20 | Bỏ trống tên danh mục | Negative | — |
| P-21 | Thêm danh mục con | Functional | — |
| P-22 | Sửa danh mục | Functional | — |
| P-23 | Xóa danh mục | Functional | — |
| P-24 | Upload hình danh mục | Functional | — |
| P-25 | Thêm SEO URL danh mục | Functional | — |
| P-26 | Danh mục hiển thị trên storefront | Integration | — |
| P-27 | Sản phẩm trong danh mục | Integration | — |
| P-28 | Thêm sản phẩm không có giá | Negative | — |
| P-29 | Thêm sản phẩm với ký tự đặc biệt | Negative | — |
| P-30 | Bulk delete sản phẩm | Functional | — |
| P-31 | Thay đổi trạng thái sản phẩm | Functional | — |
| P-32 | Filter theo status | Functional | — |
| P-33 | Filter theo price range | Functional | — |
| P-34 | Export sản phẩm | Functional | — |
| P-35 | Import sản phẩm | Functional | — |

### 2.2.2. Chi tiết test case quan trọng

#### P-01: Thêm sản phẩm hợp lệ
```
Tiền điều kiện:
  - Admin đã đăng nhập
  - Có ít nhất 1 category trong hệ thống

Các bước:
  1. Vào Admin > Catalog > Products > bấm Add New (+)
  2. Tab General: nhập Product Name = "Test Product Automation"
  3. Tab Data: nhập Model = "TEST-001", Price = "100000", Quantity = "50"
  4. Tab Links: chọn Category = "Laptops"
  5. Đặt Status = Enabled
  6. Bấm Save (disk icon)

Kết quả mong đợi:
  - Thông báo "Success: You have modified products!" hiển thị
  - Sản phẩm mới xuất hiện trong danh sách Products
```

#### P-02: Bỏ trống tên sản phẩm
```
Tiền điều kiện:
  - Admin ở form Add Product

Các bước:
  1. Vào Admin > Catalog > Products > Add New
  2. Để trống Product Name
  3. Nhập Model = "TEST-001", Price = "100000", Quantity = "50"
  4. Bấm Save

Kết quả mong đợi:
  - Thông báo lỗi "Warning: Product Name must be greater than 1
    and less than 255 characters!" hiển thị
  - Sản phẩm không được lưu
```

#### P-13: Xóa sản phẩm
```
Tiền điều kiện:
  - Có ít nhất 1 sản phẩm trong danh sách

Các bước:
  1. Vào Admin > Catalog > Products
  2. Chọn sản phẩm cần xóa (tick checkbox)
  3. Bấm nút Delete (thùng rác)
  4. Xác nhận popup "Are you sure?"

Kết quả mong đợi:
  - Thông báo "Success: You have modified products!" hiển thị
  - Sản phẩm không còn trong danh sách
```

---

## 2.3. Module 2: Customer Account (TV2)

### 2.3.1. Danh sách test case

| ID | Test Case | Loại | Kết quả |
|----|-----------|------|---------|
| C-01 | Đăng ký tài khoản hợp lệ | Positive | — |
| C-02 | Đăng ký - bỏ trống First Name | Negative | — |
| C-03 | Đăng ký - bỏ trống Last Name | Negative | — |
| C-04 | Đăng ký - email không hợp lệ | Negative | — |
| C-05 | Đăng ký - email đã tồn tại | Negative | — |
| C-06 | Đăng ký - mật khẩu < 4 ký tự | Boundary | — |
| C-07 | Đăng ký - mật khẩu > 20 ký tự | Boundary | — |
| C-08 | Đăng ký - checkbox đồng ý điều khoản | Functional | — |
| C-09 | Đăng ký - kiểm tra Privacy Policy | Functional | — |
| C-10 | Đăng nhập hợp lệ | Positive | — |
| C-11 | Đăng nhập - sai email | Negative | — |
| C-12 | Đăng nhập - sai mật khẩu | Negative | — |
| C-13 | Đăng nhập - bỏ trống email | Negative | — |
| C-14 | Đăng nhập - bỏ trống mật khẩu | Negative | — |
| C-15 | Đăng xuất | Functional | — |
| C-16 | Quên mật khẩu - email hợp lệ | Functional | — |
| C-17 | Quên mật khẩu - email không tồn tại | Negative | — |
| C-18 | Thay đổi mật khẩu | Functional | — |
| C-19 | Thay đổi mật khẩu - sai mật khẩu cũ | Negative | — |
| C-20 | Sửa thông tin cá nhân | Functional | — |
| C-21 | Thêm địa chỉ mới | Functional | — |
| C-22 | Sửa địa chỉ | Functional | — |
| C-23 | Xóa địa chỉ | Functional | — |
| C-24 | Đặt địa chỉ mặc định | Functional | — |
| C-25 | Xem lịch sử đơn hàng | Functional | — |
| C-26 | Xem chi tiết đơn hàng | Functional | — |
| C-27 | Download sản phẩm số | Functional | — |
| C-28 | Xem Wishlist | Functional | — |
| C-29 | Thêm sản phẩm vào Wishlist | Functional | — |
| C-30 | Xóa sản phẩm khỏi Wishlist | Functional | — |
| C-31 | Xem Reward Points | Functional | — |
| C-32 | Xem Transaction History | Functional | — |
| C-33 | Xem Newsletter subscriptions | Functional | — |

### 2.3.2. Chi tiết test case quan trọng

#### C-01: Đăng ký tài khoản hợp lệ
```
Tiền điều kiện:
  - Chưa có tài khoản với email test@test.com
  - Trang Register được mở

Các bước:
  1. Vào http://localhost/index.php?route=account/register
  2. Nhập First Name = "Test"
  3. Nhập Last Name = "User"
  4. Nhập Email = "test@test.com"
  5. Nhập Password = "123456"
  6. Tick checkbox "I have read and agree to the Privacy Policy"
  7. Bấm Continue

Kết quả mong đợi:
  - Chuyển sang trang Account Success
  - Thông báo "Your Account Has Been Created!" hiển thị
  - Có thể đăng nhập với email/password vừa tạo
```

#### C-10: Đăng nhập hợp lệ
```
Tiền điều kiện:
  - Tài khoản đã được tạo trước đó

Các bước:
  1. Vào http://localhost/index.php?route=account/login
  2. Nhập Email = "test@test.com"
  3. Nhập Password = "123456"
  4. Bấm Login

Kết quả mong đợi:
  - Chuyển sang trang My Account
  - Menu hiển thị "My Account", "Logout" thay vì "Login", "Register"
```

#### C-21: Thêm địa chỉ mới
```
Tiền điều kiện:
  - Đã đăng nhập
  - Ở trang Address Book

Các bước:
  1. Vào My Account > Address Book > New Address
  2. Nhập First Name = "Test"
  3. Nhập Last Name = "Address"
  4. Nhập Address 1 = "123 Test Street"
  5. Nhập City = "Ho Chi Minh"
  6. Nhập Post Code = "700000"
  7. Chọn Country = "Vietnam"
  8. Chọn Region/State = "Ho Chi Minh"
  9. Bấm Continue

Kết quả mong đợi:
  - Thông báo "Your address has been successfully added" hiển thị
  - Địa chỉ mới xuất hiện trong Address Book
```

---

## 2.4. Module 3: Cart & Checkout (TV3)

### 2.4.1. Danh sách test case

| ID | Test Case | Loại | Kết quả |
|----|-----------|------|---------|
| O-01 | Thêm sản phẩm vào giỏ hàng | Functional | — |
| O-02 | Thêm sản phẩm với số lượng > stock | Negative | — |
| O-03 | Cập nhật số lượng trong giỏ | Functional | — |
| O-04 | Xóa sản phẩm khỏi giỏ | Functional | — |
| O-05 | Giỏ hàng trống | Boundary | — |
| O-06 | Thêm coupon hợp lệ | Functional | — |
| O-07 | Thêm coupon không hợp lệ | Negative | — |
| O-08 | Ước tính shipping | Functional | — |
| O-09 | Checkout - Guest | Functional | — |
| O-10 | Checkout - Registered | Functional | — |
| O-11 | Checkout - bỏ trống địa chỉ | Negative | — |
| O-12 | Checkout - chọn phương thức thanh toán | Functional | — |
| O-13 | Checkout - chọn phương thức shipping | Functional | — |
| O-14 | Checkout - thêm comment | Functional | — |
| O-15 | Checkout - xác nhận đơn hàng | Functional | — |
| O-16 | Xem giỏ hàng | Functional | — |
| O-17 | Sản phẩm liên quan | Functional | — |
| O-18 | So sánh sản phẩm | Functional | — |
| O-19 | Thêm vào Wishlist từ trang sản phẩm | Functional | — |
| O-20 | Chọn options khi thêm vào giỏ | Functional | — |
| O-21 | Sản phẩm hết hàng | Negative | — |
| O-22 | Số lượng tối thiểu | Boundary | — |
| O-23 | Coupon hết hạn | Negative | — |
| O-24 | Coupon theo sản phẩm | Functional | — |
| O-25 | Coupon theo tổng tiền | Functional | — |
| O-26 | Checkout với nhiều sản phẩm | Functional | — |
| O-27 | Checkout - đổi địa chỉ | Functional | — |
| O-28 | Tiếp tục mua sau khi checkout | Functional | — |

### 2.4.2. Chi tiết test case quan trọng

#### O-01: Thêm sản phẩm vào giỏ hàng
```
Tiền điều kiện:
  - Có ít nhất 1 sản phẩm còn hàng trong hệ thống

Các bước:
  1. Vào trang sản phẩm (http://localhost/index.php?route=product/product&product_id=XX)
  2. Nhập Quantity = 1
  3. Bấm "Add to Cart"

Kết quả mong đợi:
  - Thông báo "Success: You have added ... to your shopping cart!" hiển thị
  - Số badge trên icon giỏ hàng tăng lên
  - Vào trang Cart thấy sản phẩm đã thêm
```

#### O-09: Checkout - Guest
```
Tiền điều kiện:
  - Giỏ hàng có ít nhất 1 sản phẩm
  - Chưa đăng nhập

Các bước:
  1. Vào trang Cart
  2. Bấm "Checkout"
  3. Chọn "Guest Checkout"
  4. Nhập thông tin: First Name, Last Name, Email, Address, City, Country, State
  5. Bấm Continue
  6. Chọn Shipping Method
  7. Chọn Payment Method
  8. Nhập comment (tùy chọn)
  9. Bấm "Confirm Order"

Kết quả mong đợi:
  - Chuyển sang trang Order Success
  - Thông báo "Your order has been placed!" hiển thị
  - Mã đơn hàng được tạo
```

---

## 2.5. Module 4: Orders & Returns (TV4)

### 2.5.1. Danh sách test case

| ID | Test Case | Loại | Kết quả |
|----|-----------|------|---------|
| S-01 | Xem danh sách đơn hàng | Functional | — |
| S-02 | Tìm kiếm đơn hàng | Functional | — |
| S-03 | Lọc đơn hàng theo status | Functional | — |
| S-04 | Lọc đơn hàng theo ngày | Functional | — |
| S-05 | Xem chi tiết đơn hàng | Functional | — |
| S-06 | Thêm order history | Functional | — |
| S-07 | Thêm order history với comment | Functional | — |
| S-08 | Thêm order history - notify customer | Functional | — |
| S-09 | Thay đổi trạng thái đơn hàng | Functional | — |
| S-10 | In invoice | Functional | — |
| S-11 | In shipping label | Functional | — |
| S-12 | Xem danh sách returns | Functional | — |
| S-13 | Tìm kiếm return | Functional | — |
| S-14 | Lọc return theo status | Functional | — |
| S-15 | Xem chi tiết return | Functional | — |
| S-16 | Thêm return hợp lệ | Positive | — |
| S-17 | Thêm return - bỏ trống Order ID | Negative | — |
| S-18 | Thêm return - bỏ trống First Name | Negative | — |
| S-19 | Thêm return - bỏ trống Last Name | Negative | — |
| S-20 | Thêm return - email không hợp lệ | Negative | — |
| S-21 | Thêm return - bỏ trống Product Name | Negative | — |
| S-22 | Thêm return - bỏ trống Model | Negative | — |
| S-23 | Thêm return - bỏ trống Reason | Negative | — |
| S-24 | Thay đổi trạng thái return | Functional | — |
| S-25 | Thêm comment cho return | Functional | — |
| S-26 | Xóa return | Functional | — |
| S-27 | Lọc return theo ngày | Functional | — |
| S-28 | In return slip | Functional | — |
| S-29 | Return với sản phẩm đã mở | Functional | — |
| S-30 | Return với sản phẩm chưa mở | Functional | — |
| S-31 | Return quá hạn | Negative | — |

### 2.5.2. Chi tiết test case quan trọng

#### S-06: Thêm order history
```
Tiền điều kiện:
  - Có ít nhất 1 đơn hàng trong hệ thống
  - Đã đăng nhập Admin

Các bước:
  1. Vào Admin > Sales > Orders
  2. Click vào đơn hàng cần thay đổi
  3. Tab History: chọn Order Status = "Processing"
  4. Nhập Comment = "Order is being processed"
  5. Tick checkbox "Notify Customer" (tùy chọn)
  6. Bấm "Add History"

Kết quả mong đợi:
  - Thông báo "Success: You have modified orders!" hiển thị
  - Entry mới xuất hiện trong tab History
  - Status của đơn hàng được cập nhật
```

#### S-16: Thêm return hợp lệ
```
Tiền điều kiện:
  - Có đơn hàng đã hoàn thành

Các bước:
  1. Vào Admin > Sales > Returns > Add New
  2. Nhập Order ID = "1"
  3. Nhập First Name = "Test", Last Name = "User"
  4. Nhập Email = "test@test.com"
  5. Nhập Telephone = "0123456789"
  6. Nhập Product Name = "Test Product"
  7. Nhập Model = "TEST-001"
  8. Chọn Reason = "Dead On Arrival"
  9. Chọn Action = "Credit Issued"
  10. Bấm Save

Kết quả mong đợi:
  - Thông báo "Success: You have modified returns!" hiển thị
  - Return mới xuất hiện trong danh sách
```

---

## 2.6. Phân tích UI Fail hiện tại (20 Fail)

### 2.6.1. Phân loại theo module

| Module | Fail | Skip | Tổng fail | Nguyên nhân chính |
|--------|------|------|-----------|-------------------|
| Product & Category (TV1) | 5 | 7 | 5 | Lỗi form submit, missing field |
| Customer Account (TV2) | 10 | 4 | 10 | Validation sai, route 404, redirect |
| Cart & Checkout (TV3) | 5 | 1 | 5 | Product not found, session lỗi |
| Orders & Returns (TV4) | 0 | 5 | 0 | Không có fail |

### 2.6.2. Phân loại theo nguyên nhân

#### Loại A: Lỗi hệ thống (OpenCart Bug)
- Xảy ra do lỗi code của OpenCart
- **Hành động:** Ghi nhận bug, giữ nguyên test case

#### Loại B: Lỗi test case (Sai expected result)
- Test case kỳ vọng kết quả A nhưng hệ thống trả B (hợp lệ)
- **Hành động:** Cập nhật expected result theo behavior thực tế

#### Loại C: Lỗi test data (Thiếu dữ liệu)
- Pre-condition không được đáp ứng
- **Hành động:** Bổ sung setup.sql

#### Loại D: Lỗi environment (Docker/Config)
- Lỗi cấu hình, port, PHP version
- **Hành động:** Kiểm tra Docker config

### 2.6.3. Bảng phân tích chi tiết từng Fail

| ID | Module | Test Case | Nguyên nhân | Loại | Hướng xử lý |
|----|--------|-----------|-------------|------|-------------|
| ... | ... | ... | ... | ... | ... |

*(Bảng này cần được填充 sau khi chạy lại test và phân tích từng fail)*

---

## 2.7. Xử lý 17 UI Skip

### 2.7.1. Nguyên nhân skip

| Nguyên nhân | Mô tả | Xử lý |
|-------------|-------|--------|
| Feature không tồn tại | OC 4.x đã remove/thay đổi feature | Chuyển thành N/A |
| Thiếu test data | Pre-condition không đáp ứng | Bổ sung setup.sql |
| Lỗi environment | Docker/config issue | Fix environment |
| Chưa implement | Feature chưa có trong OC 4.x | Chuyển thành N/A |

### 2.7.2. Kế hoạch xử lý

```
Bước 1: Xác nhận feature tồn tại trong OC 4.x
  → Nếu KHÔNG: Chuyển test case thành N/A (không áp dụng)
  → Nếu CÓ: Tiếp tục Bước 2

Bước 2: Kiểm tra test data
  → Nếu thiếu: Bổ sung setup.sql, chạy lại
  → Nếu đủ: Tiếp tục Bước 3

Bước 3: Chạy lại test
  → Nếu PASS: Cập nhật kết quả
  → Nếu FAIL: Ghi nhận bug
```

---

# PHẦN 3: KIỂM THỬ API

## 3.1. Tổng quan API Test

### 3.1.1. Định nghĩa
Kiểm thử các endpoint API trực tiếp bằng HTTP request (curl), bypass giao diện, kiểm tra response code và message.

### 3.1.2. Công cụ sử dụng
- **Curl** — gửi HTTP request
- **Bash script** — tự động hóa test
- **JSON parsing** — phân tích response

### 3.1.3. Quy ước test case API

Mỗi test case theo format:
```
Request          : Method + URL + Data gửi đi
Expected Response: Status code + Message mong muốn
Actual Response  : Status code + Message thực tế
Kết quả          : Pass/Fail (so sánh Expected vs Actual)
```

### 3.1.4. OpenCart 4.x API Route Convention

```
Form action pattern: {controller}.{method}
  - Login    : account/login.login + login_token
  - Register : account/register.register + register_token
  - Logout   : account/logout (GET, 302 redirect)

Admin API pattern: {controller}.{method} + user_token
  - Product save : catalog/product.save
  - Category save: catalog/category.save
  - Order history: sale/order.addHistory (⚠️ route này có thể không tồn tại)
```

### 3.1.5. OpenCart 4.x Response Format

```
Success: {"redirect":"..."} hoặc {"success":"Success: You have modified X!"}
Error  : {"error":{"field":"message","warning":"Warning: ..."}}
```

---

## 3.2. Product API

### 3.2.1. Danh sách test case

| ID | Test Case | Kết quả |
|----|-----------|---------|
| TC-P01 | Thêm sản phẩm hợp lệ (đủ field) | — |
| TC-P02 | Thêm sản phẩm - bỏ trống tên | — |
| TC-P03 | Thêm sản phẩm - bỏ trống model | — |
| TC-P04 | Thêm sản phẩm - giá âm | — |
| TC-P05 | Thêm sản phẩm - số lượng âm | — |

### 3.2.2. Chi tiết test case

#### TC-P01: Thêm sản phẩm hợp lệ
```
Request:
  POST /admin/index.php?route=catalog/product.save&user_token={UT}
  Data: product_description[1][name]=Test+Product
        &product_description[1][meta_title]=Test+Product
        &product_description[1][description]=Mo+ta
        &model=TEST-001
        &price=100000
        &quantity=50
        &minimum=1
        &subtract=1
        &stock_status_id=7
        &status=1
        &product_store[]=0
        &product_seo_url[0][1]=test-product
        &image=catalog/test.jpg
        &length=10
        &width=10
        &height=10
        &weight=1
        &length_class_id=1
        &weight_class_id=1

Expected Response:
  200 | {"success":"Success: You have modified products!"}

Actual Response:
  200 | {"success":"Success: You have modified products!"} (khi đủ field)
  200 | PHP Error: Undefined array key "product_seo_url" (khi thiếu field)

Kết quả: PASS (khi đủ field) / FAIL (khi thiếu field → PHP Error)
```

#### TC-P02: Thêm sản phẩm - bỏ trống tên
```
Request:
  POST /admin/index.php?route=catalog/product.save&user_token={UT}
  Data: product_description[1][name]=
        &product_description[1][meta_title]=T
        &model=T2
        &price=1
        &quantity=1
        &status=1

Expected Response:
  200 | {"error":{"name_1":"Product Name must be greater than 1
         and less than 255 characters!"}}

Actual Response:
  200 | {"error":{"name_1":"Product Name must be greater than 1
         and less than 255 characters!",
         "warning":"Warning: Please check the form carefully for errors!"}}

Kết quả: PASS - Validation hoạt động đúng
```

#### TC-P04: Thêm sản phẩm - giá âm
```
Request:
  POST /admin/index.php?route=catalog/product.save&user_token={UT}
  Data: product_description[1][name]=Neg+Price
        &product_description[1][meta_title]=T
        &model=NEG-P
        &price=-100
        &quantity=1
        &status=1
        &product_store[]=0

Expected Response:
  200 | {"error":{"price":"Price must be greater than 0!"}}

Actual Response:
  200 | PHP Error: DB::escape() null argument

Kết quả: FAIL - Không validate giá âm do thiếu field khác gây crash
```

---

## 3.3. Category API

### 3.3.1. Danh sách test case

| ID | Test Case | Kết quả |
|----|-----------|---------|
| TC-CAT01 | Thêm category hợp lệ | — |
| TC-CAT02 | Thêm category - bỏ trống tên | — |

### 3.3.2. Chi tiết test case

#### TC-CAT01: Thêm category hợp lệ
```
Request:
  POST /admin/index.php?route=catalog/category.save&user_token={UT}
  Data: category_description[1][name]=Test+Category
        &category_description[1][meta_title]=Test+Category
        &category_description[1][meta_description]=Test
        &category_description[1][description]=Mo+ta
        &category_seo_url[0][1]=test-category
        &parent_id=0
        &top=1
        &column=1
        &sort_order=0
        &status=1
        &category_store[]=0
        &image=catalog/test.jpg

Expected Response:
  200 | {"success":"Success: You have modified categories!"}

Actual Response:
  200 | {"success":"Success: You have modified categories!"} (khi đủ field)
  200 | PHP Error (khi thiếu category_seo_url, meta_description)

Kết quả: PASS (khi đủ field) / FAIL (khi thiếu field)
```

---

## 3.4. Customer API

### 3.4.1. Danh sách test case

| ID | Test Case | Kết quả |
|----|-----------|---------|
| TC-U01 | Đăng ký hợp lệ | — |
| TC-U02 | Đăng ký - email không hợp lệ | — |
| TC-U03 | Đăng ký - email đã tồn tại | — |
| TC-U04 | Đăng ký - mật khẩu ngắn | — |
| TC-U05 | Đăng nhập hợp lệ | — |
| TC-U06 | Đăng nhập - sai password | — |
| TC-U07 | Đăng nhập - email không tồn tại | — |
| TC-U08 | Đăng xuất | — |
| TC-U09 | Quên mật khẩu | — |
| TC-U10 | Cập nhật thông tin | — |
| TC-U11 | Thêm địa chỉ | — |
| TC-U12 | Xóa địa chỉ | — |

### 3.4.2. Chi tiết test case

#### TC-U01: Đăng ký hợp lệ
```
Request:
  POST /index.php?route=account/register.register
  Data: customer_group_id=1
        &firstname=Test
        &lastname=User
        &email=test@example.com
        &password=123456
        &agree=1
        &register_token={RT}

Expected Response:
  200 | {"redirect":"...account/success..."}

Actual Response:
  200 | {"redirect":"...account/success..."}

Kết quả: PASS
```

#### TC-U04: Đăng ký - mật khẩu ngắn
```
Request:
  POST /index.php?route=account/register.register
  Data: firstname=Test
        &lastname=User
        &email=short@test.com
        &password=12
        &agree=1
        &register_token={RT}

Expected Response:
  200 | {"error":{"password":"Password must be between 4 and 20 characters!"}}

Actual Response:
  200 | {"redirect":"...account/success..."}  ← BUG: Chấp nhận password任意长度

Kết quả: FAIL - Không validate độ dài mật khẩu
```

---

## 3.5. Cart API

### 3.5.1. Danh sách test case

| ID | Test Case | Kết quả |
|----|-----------|---------|
| TC-CRT01 | Thêm sản phẩm vào giỏ | — |
| TC-CRT02 | Thêm sản phẩm không tồn tại | — |
| TC-CRT03 | Cập nhật số lượng | — |
| TC-CRT04 | Xóa sản phẩm khỏi giỏ | — |
| TC-CRT05 | Xem giỏ hàng | — |

### 3.5.2. Chi tiết test case

#### TC-CRT01: Thêm sản phẩm vào giỏ
```
Request:
  POST /index.php?route=checkout/cart.add
  Data: product_id=XX
        &quantity=1

Expected Response:
  200 | {"success":"Success: You have added ... to your shopping cart!"}

Actual Response:
  200 | {"error":"Warning: Product could not be found!"}

Kết quả: FAIL - Không tìm thấy sản phẩm dù sản phẩm tồn tại
```

---

## 3.6. Order API

### 3.6.1. Danh sách test case

| ID | Test Case | Kết quả |
|----|-----------|---------|
| TC-ORD01 | Xem chi tiết đơn hàng | — |
| TC-ORD02 | Thêm order history | — |
| TC-ORD03 | Lọc đơn hàng theo status | — |
| TC-ORD04 | Xóa đơn hàng | — |
| TC-ORD05 | Xem danh sách đơn hàng | — |

### 3.6.2. Chi tiết test case

#### TC-ORD02: Thêm order history
```
Request:
  POST /admin/index.php?route=sale/order.addHistory&user_token={UT}
  Data: order_id=XX
        &order_status_id=2
        &notify=1
        &comment=Dang+xu+ly

Expected Response:
  200 | {"success":"Success: You have modified order statuses!"}

Actual Response:
  404 | Route not found

Kết quả: FAIL - Route sale/order.addHistory không tồn tại trong OC 4.x
```

---

## 3.7. Tổng hợp lỗi API

### 3.7.1. Lỗi Critical (PHP Error)

| Lỗi | Endpoint | Nguyên nhân | Mức độ |
|-----|----------|-------------|--------|
| Undefined array key | product.save | Thiếu product_seo_url | Critical |
| DB::escape() null | product.save | Thiếu width, height, image | Critical |
| Undefined array key | category.save | Thiếu category_seo_url | Critical |
| getDiscounts() null | product filter | Lỗi code | Critical |

### 3.7.2. Lỗi Route (404)

| Lỗi | Endpoint | Nguyên nhân | Mức độ |
|-----|----------|-------------|--------|
| Route not found | sale/order.addHistory | Route đổi trong OC 4.x | High |
| Route not found | account/forgotten | Route không tồn tại | High |

### 3.7.3. Lỗi Validation

| Lỗi | Endpoint | Nguyên nhân | Mức độ |
|-----|----------|-------------|--------|
| Chấp nhận password任意长度 | register.register | Thiếu validation | Medium |
| Product not found | cart.add | Lỗi session/config | Medium |
| Thiếu field validation | returns.save | Thiếu validation | Medium |

### 3.7.4. Lỗi Response Format

| Lỗi | Endpoint | Nguyên nhân | Mức độ |
|-----|----------|-------------|--------|
| Trả redirect thay vì success | cart.edit/remove | OC 4.x format | Low |
| PHP deprecated warning | order.info | nl2br() null | Low |
| PHP warnings trong JSON | Tất cả | Chưa strip warnings | Low |

---

# PHẦN 4: KẾ HOẠCH CẢI THIỆN

## 4.1. Mục tiêu

| Metric | Hiện tại | Mục tiêu |
|--------|----------|----------|
| UI Pass rate | 82% (90/127) | 90%+ (115/127) |
| API Pass rate | 47% (16/34) | 70%+ (49/70) |
| Total test cases | 161 | 197+ |
| Critical bugs | 6 | 0 (ghi nhận hết) |
| Skip cases | 17 | < 5 |

## 4.2. Ưu tiên thực hiện

### P0 - Ưu tiên cao nhất (Ngày 1)

| Task | Mô tả | Output |
|------|-------|--------|
| Phân tích 20 UI fail | Xác định root cause từng fail | Bảng phân loại |
| Phân tích 18 API fail | Xác định root cause từng fail | Bảng phân loại |
| Fix 6 Critical API bugs | Ghi nhận, test với đủ field | Test case cập nhật |

### P1 - Ưu tiên cao (Ngày 2)

| Task | Mô tả | Output |
|------|-------|--------|
| Fix 10 UI fail (TV2) | Sửa test data + expected result | 10 fail → pass |
| Fix 5 UI fail (TV3) | Bổ sung sản phẩm test | 5 fail → pass |
| Fix 5 UI fail (TV1) | Bổ sung field bắt buộc | 5 fail → pass |
| Bổ sung 36 API test cases | Thêm negative + edge case | 70 total API tests |

### P2 - Ưu tiên trung bình (Ngày 3)

| Task | Mô tả | Output |
|------|-------|--------|
| Xử lý 17 UI skip | Xác nhận feature + fix data | 17 skip → pass/fail |
| Tạo run_api_v2.sh | Script API cải tiến | Test runner mới |
| Viết báo cáo | Tổng hợp kết quả | Báo cáo SQA |

### P3 - Ưu tiên thấp (Ngày 4)

| Task | Mô tả | Output |
|------|-------|--------|
| Responsive test | Kiểm tra mobile/tablet | 5 test cases |
| Accessibility test | Alt text, ARIA, keyboard | 5 test cases |
| Performance test | Page load time | 5 test cases |

## 4.3. Bổ sung API Test Cases

### 4.3.1. Test cases cần thêm

| API Endpoint | Hiện có | Cần thêm | Tổng |
|--------------|---------|----------|------|
| product.products (GET list) | 0 | 3 | 3 |
| product.product (GET detail) | 1 | 2 | 3 |
| category.categories (GET list) | 0 | 2 | 2 |
| customer.customers (GET list) | 0 | 3 | 3 |
| cart.products (GET cart) | 0 | 2 | 2 |
| order.orders (GET list) | 0 | 3 | 3 |
| order.order (GET detail) | 1 | 2 | 3 |
| sale.return (CRUD) | 1 | 3 | 4 |
| Negative tests | 0 | 10 | 10 |
| Edge cases | 0 | 8 | 8 |
| **Tổng** | **34** | **36** | **70** |

### 4.3.2. Chi tiết test cases mới

#### Product List API
```
TC-P06: Lấy danh sách sản phẩm (không filter)
  GET /index.php?route=api/product/products
  Expected: 200 | {"products":[...],"total":N}

TC-P07: Lọc sản phẩm theo tên
  GET /index.php?route=api/product/products&filter_name=Test
  Expected: 200 | {"products":[...],"total":N}

TC-P08: Phân trang sản phẩm
  GET /index.php?route=api/product/products&limit=5&page=1
  Expected: 200 | {"products":[5 items],"total":N}
```

#### Negative Tests
```
TC-NEG01: Request không có token
  Expected: 401 | {"error":"Unauthorized"}

TC-NEG02: Token hết hạn
  Expected: 401 | {"error":"Token expired"}

TC-NEG03: Method không hỗ trợ (PUT cho endpoint chỉ hỗ trợ POST)
  Expected: 405 | {"error":"Method not allowed"}

TC-NEG04: Content-Type sai
  Expected: 415 | {"error":"Unsupported media type"}

TC-NEG05: Body JSON malformed
  Expected: 400 | {"error":"Invalid JSON"}
```

#### Edge Cases
```
TC-EDGE01: String rỗng cho field bắt buộc
  Expected: 400 | {"error":{"field":"Field is required!"}}

TC-EDGE02: String max length (255 ký tự)
  Expected: 200 | Success

TC-EDGE03: String超过 max length (256 ký tự)
  Expected: 400 | {"error":{"field":"Too long!"}}

TC-EDGE04: Ký tự đặc biệt trong tên
  Expected: 200 | Success (escaped properly)

TC-EDGE05: Unicode characters
  Expected: 200 | Success

TC-EDGE06: Số thập phân cho integer field
  Expected: 400 | {"error":{"field":"Must be integer!"}}

TC-EDGE07: Giá trị 0 cho field bắt buộc > 0
  Expected: 400 | {"error":{"field":"Must be greater than 0!"}}

TC-EDGE08: SQL injection attempt
  Expected: 200 | Success (sanitized) hoặc 400 | Error
```

---

## 4.4. Cấu trúc thư mục đề xuất

```
test/
├── ui/
│   ├── testcases/
│   │   ├── testcase_product.md          # 35 test cases
│   │   ├── testcase_customer.md         # 33 test cases
│   │   ├── testcase_cart.md             # 28 test cases
│   │   └── testcase_orders.md           # 31 test cases
│   └── results/
│       ├── result_product.md
│       ├── result_customer.md
│       ├── result_cart.md
│       └── result_orders.md
├── api/
│   ├── testcases/
│   │   ├── tc_product_api.sh
│   │   ├── tc_category_api.sh
│   │   ├── tc_customer_api.sh
│   │   ├── tc_cart_api.sh
│   │   └── tc_order_api.sh
│   └── results/
│       ├── result_product_api.md
│       ├── result_category_api.md
│       ├── result_customer_api.md
│       ├── result_cart_api.md
│       └── result_order_api.md
├── data/
│   ├── setup.sql                        # Test data
│   └── cleanup.sql                      # Cleanup after test
├── reports/
│   ├── bao_cao_ui.md                    # UI test report
│   ├── bao_cao_api.md                   # API test report
│   └── bao_cao_tong_hop.md              # Summary report
├── run_ui.sh                            # UI test runner
├── run_api.sh                           # API test runner
└── run_all.sh                           # Master runner
```

## 4.5. Script tự động hóa

### 4.5.1. run_api.sh (API Test Runner)

```bash
#!/bin/bash
# API Test Runner v2
# Usage: bash run_api.sh [module]
# Module: product, category, customer, cart, order, all

BASE_URL="http://localhost"
ADMIN_URL="http://localhost/admin"
RESULTS_FILE="test/reports/bao_cao_api.md"

# Strip PHP warnings from response
strip_warnings() {
    echo "$1" | sed 's/<b>Warning<\/b>:.*//g' | sed 's/<b>Deprecated<\/b>:.*//g'
}

# Capture status code + response body
capture_response() {
    local url="$1"
    local data="$2"
    local method="${3:-POST}"
    
    if [ "$method" = "GET" ]; then
        response=$(curl -s -w "\n%{http_code}" "$url")
    else
        response=$(curl -s -w "\n%{http_code}" -X POST -d "$data" "$url")
    fi
    
    http_code=$(echo "$response" | tail -1)
    body=$(echo "$response" | head -n -1)
    body=$(strip_warnings "$body")
    
    echo "$http_code|$body"
}

# Compare expected vs actual
compare() {
    local expected_code="$1"
    local expected_msg="$2"
    local actual="$3"
    
    actual_code=$(echo "$actual" | cut -d'|' -f1)
    actual_body=$(echo "$actual" | cut -d'|' -f2-)
    
    if [ "$actual_code" = "$expected_code" ] && echo "$actual_body" | grep -q "$expected_msg"; then
        echo "PASS"
    else
        echo "FAIL"
    fi
}

# Run all tests
run_all() {
    echo "# API Test Results" > "$RESULTS_FILE"
    echo "Date: $(date)" >> "$RESULTS_FILE"
    echo "" >> "$RESULTS_FILE"
    
    # ... test logic here
}
```

### 4.5.2. run_all.sh (Master Runner)

```bash
#!/bin/bash
# Master Test Runner
# Usage: bash run_all.sh [options]
# Options:
#   --ui          Run UI tests only
#   --api         Run API tests only
#   --module X    Run specific module (product, customer, cart, orders)
#   --retry-fail  Re-run only failed tests

case "$1" in
    --ui)
        bash test/run_ui.sh "${@:2}"
        ;;
    --api)
        bash test/run_api.sh "${@:2}"
        ;;
    --module)
        bash test/run_ui.sh --module "$2"
        bash test/run_api.sh --module "$2"
        ;;
    --retry-fail)
        bash test/run_ui.sh --retry-fail
        bash test/run_api.sh --retry-fail
        ;;
    *)
        bash test/run_ui.sh
        bash test/run_api.sh
        ;;
esac
```

---

# PHẦN 5: BÁO CÁO & TÀI LIỆU

## 5.1. Cấu trúc báo cáo SQA

```
Báo cáo SQA OpenCart 4.1.0.3
├── 1. Tổng quan dự án
│   ├── 1.1. Mục tiêu
│   ├── 1.2. Phạm vi
│   └── 1.3. Môi trường
├── 2. Kế hoạch kiểm thử
│   ├── 2.1. Strategy
│   ├── 2.2. Test cases
│   └── 2.3. Schedule
├── 3. Kết quả kiểm thử UI
│   ├── 3.1. Product & Category
│   ├── 3.2. Customer Account
│   ├── 3.3. Cart & Checkout
│   └── 3.4. Orders & Returns
├── 4. Kết quả kiểm thử API
│   ├── 4.1. Product API
│   ├── 4.2. Category API
│   ├── 4.3. Customer API
│   ├── 4.4. Cart API
│   └── 4.5. Order API
├── 5. Bug Report
│   ├── 5.1. Critical bugs
│   ├── 5.2. Major bugs
│   └── 5.3. Minor bugs
├── 6. Đánh giá chất lượng
│   ├── 6.1. Metrics
│   ├── 6.2. Pass/Fail analysis
│   └── 6.3. Coverage analysis
└── 7. Khuyến nghị
    ├── 7.1. Cho nhà phát triển
    └── 7.2. Cho dự án
```

## 5.2. Bug Report Template

```markdown
## BUG-XXX: [Tên bug]

| Trường | Nội dung |
|--------|----------|
| **ID** | BUG-XXX |
| **Mức độ** | Critical / Major / Minor |
| **Module** | Product / Customer / Cart / Orders |
| **Endpoint** | API endpoint bị lỗi |
| **Mô tả** | Mô tả ngắn gọn bug |
| **Steps to reproduce** | 1. ... 2. ... 3. ... |
| **Expected result** | Kết quả mong đợi |
| **Actual result** | Kết quả thực tế |
| **Screenshot/Log** | (đính kèm nếu có) |
| **Ngày phát hiện** | YYYY-MM-DD |
| **Người phát hiện** | Tên |
| **Trạng thái** | Open / In Progress / Fixed / Closed |
```

---

# PHẦN 6: TIMELINE

## 6.1. Lịch trình 4 ngày

### Ngày 1: Phân tích & Lập kế hoạch

| Thời gian | Task | Output |
|-----------|------|--------|
| Sáng | Phân tích 20 UI fail | Bảng root cause |
| Chiều | Phân tích 18 API fail | Bảng root cause |
| Tối | Ghi nhận 6 Critical bugs | Bug reports |

### Ngày 2: Fix UI & Bổ sung API

| Thời gian | Task | Output |
|-----------|------|--------|
| Sáng | Fix 10 UI fail (TV2) | 10 fail → pass |
| Chiều | Fix 5 UI fail (TV1) + 5 UI fail (TV3) | 10 fail → pass |
| Tối | Bổ sung 36 API test cases | 70 total API tests |

### Ngày 3: Xử lý Skip & Automation

| Thời gian | Task | Output |
|-----------|------|--------|
| Sáng | Xử lý 17 UI skip | 17 skip → pass/fail |
| Chiều | Tạo run_api_v2.sh | Script mới |
| Tối | Chạy lại toàn bộ test | Final results |

### Ngày 4: Báo cáo

| Thời gian | Task | Output |
|-----------|------|--------|
| Sáng | Viết báo cáo UI | bao_cao_ui.md |
| Chiều | Viết báo cáo API | bao_cao_api.md |
| Tối | Tổng hợp & review | bao_cao_tong_hop.md |

---

# PHỤ LỤC

## A. Dữ liệu kiểm thử chuẩn (setup.sql)

```sql
-- Test data for OpenCart 4.1.0.3

-- Customer
INSERT INTO oc_customer (customer_group_id, store_id, language_id, firstname, lastname, email, telephone, password, custom_field, ip, status, safe, token, code, date_added)
VALUES (1, 0, 1, 'Test', 'User', 'test@example.com', '0123456789', '$2y$10$...', '', '127.0.0.1', 1, 0, '', '', NOW());

-- Product
INSERT INTO oc_product (model, sku, upc, ean, jan, isbn, mpn, location, quantity, minimum, subtract, stock_status_id, date_available, manufacturer_id, shipping, price, points, tax_class_id, date_added, date_modified, weight, weight_class_id, length, width, height, length_class_id, status, viewed)
VALUES ('TEST-001', '', '', '', '', '', '', '', 50, 1, 1, 7, CURDATE(), 0, 1, 100000, 0, 9, NOW(), NOW(), 1, 1, 10, 10, 10, 1, 1, 0);

-- Category
INSERT INTO oc_category (parent_id, top, `column`, sort_order, status, date_added, date_modified)
VALUES (0, 1, 1, 0, 1, NOW(), NOW());

-- Order
INSERT INTO oc_order (invoice_no, store_id, store_name, store_url, customer_id, customer_group_id, firstname, lastname, email, telephone, payment_firstname, payment_lastname, payment_company, payment_address_1, payment_address_2, payment_city, payment_postcode, payment_country, payment_country_id, payment_zone, payment_zone_id, payment_address_format, payment_custom_field, shipping_firstname, shipping_lastname, shipping_company, shipping_address_1, shipping_address_2, shipping_city, shipping_postcode, shipping_country, shipping_country_id, shipping_zone, shipping_zone_id, shipping_address_format, shipping_custom_field, comment, total, order_status_id, affiliate_id, commission, marketing_id, tracking, language_id, currency, currency_code, currency_value, ip, forwarded_ip, user_agent, accept_language, date_added, date_modified)
VALUES (0, 0, 'Default', 'http://localhost/', 1, 1, 'Test', 'User', 'test@example.com', '0123456789', 'Test', 'User', '', '123 Test St', '', 'Ho Chi Minh', '700000', 'Vietnam', 230, 'Ho Chi Minh', 3681, '', '', 'Test', 'User', '', '123 Test St', '', 'Ho Chi Minh', '700000', 'Vietnam', 230, 'Ho Chi Minh', 3681, '', '', '', 100000, 2, 0, 0, 0, '', 1, 'VND', 'VND', 1.00000000, '127.0.0.1', '', '', '', NOW(), NOW());
```

## B. Lệnh Docker hữu ích

```bash
# Khởi động Docker
docker-compose up -d --build

# Kiểm tra trạng thái
docker-compose ps

# Xem logs
docker-compose logs -f opencart

# Truy cập MySQL
docker exec -it opencart-4103-mysql-1 mysql -u root -popencart opencart

# Chạy SQL script
cat test/setup.sql | docker exec -i opencart-4103-mysql-1 mysql -u root -popencart opencart

# Reset database
docker-compose down -v
docker-compose up -d --build

# Restart OpenCart
docker-compose restart opencart
```

## C. Curl mẫu cho API testing

```bash
# Lấy user_token
USER_TOKEN=$(curl -s -c cookies.txt -b cookies.txt \
  "http://localhost/admin/index.php?route=common/login" \
  -d "username=admin&password=admin" | grep -oP 'user_token=\K[^"&]+')

# Thêm sản phẩm
curl -s -X POST \
  "http://localhost/admin/index.php?route=catalog/product.save&user_token=$USER_TOKEN" \
  -d "product_description[1][name]=Test+Product&model=TEST-001&price=100000&quantity=50&status=1"

# Đăng ký
curl -s -X POST \
  "http://localhost/index.php?route=account/register.register" \
  -d "firstname=Test&lastname=User&email=test@test.com&password=123456&agree=1"

# Đăng nhập
curl -s -X POST \
  "http://localhost/index.php?route=account/login.login" \
  -d "email=test@test.com&password=123456&login_token=XXX"

# Thêm vào giỏ
curl -s -X POST \
  "http://localhost/index.php?route=checkout/cart.add" \
  -d "product_id=XX&quantity=1"
```

---

**Tài liệu được tạo:** 2026-06-02  
**Người tạo:** Nhóm SQA  
**Phiên bản:** 1.0
