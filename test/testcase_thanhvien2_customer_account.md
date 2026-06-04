# Test Case - Thành viên 2: Đăng ký, Đăng nhập & Tài khoản Khách hàng

**Module:** Customer Account (Register / Login / Address)
**Tổng số test case:** 33
**Tester:** Thành viên 2
**Môi trường:** OpenCart 4.1.0.3, Docker, Chrome/Edge

---

## Dữ liệu kiểm thử chuẩn

| Loại | Giá trị mẫu |
|------|-------------|
| First Name | "Nguyen" |
| Last Name | "Van Test" |
| Email | "testcustomer@example.com" |
| Password | "Test@1234" |
| Telephone | "0909123456" |
| Address 1 | "123 Test Street" |
| City | "Ho Chi Minh" |
| Country | "Vietnam" |
| Region/Zone | "Ho Chi Minh" |
| Postcode | "700000" |

---

## C-01: Đăng ký tài khoản hợp lệ

| Trường | Nội dung |
|--------|----------|
| **ID** | C-01 |
| **Mục tiêu** | Kiểm tra đăng ký tài khoản mới với dữ liệu hợp lệ |
| **Tiền điều kiện** | Email "testcustomer@example.com" chưa tồn tại trong hệ thống |
| **Các bước thực hiện** | 1. Mở storefront, bấm My Account > Register |
| | 2. Nhập First Name = "Nguyen" |
| | 3. Nhập Last Name = "Van Test" |
| | 4. Nhập Email = "testcustomer@example.com" |
| | 5. Nhập Telephone = "0909123456" |
| | 6. Nhập Password = "Test@1234" |
| | 7. Nhập Confirm Password = "Test@1234" |
| | 8. Tick "I have read and agree to the Privacy Policy" |
| | 9. Bấm Continue |
| **Kết quả mong đợi** | Tài khoản được tạo. Hiển thị thông báo thành công hoặc chuyển đến trang Account |

---

## C-02: Email sai định dạng

| Trường | Nội dung |
|--------|----------|
| **ID** | C-02 |
| **Mục tiêu** | Kiểm tra validate định dạng email |
| **Tiền điều kiện** | Ở form Register |
| **Các bước thực hiện** | 1. Nhập First Name, Last Name, Telephone hợp lệ |
| | 2. Nhập Email = "abc" (không có @domain) |
| | 3. Nhập Password = "Test@1234", Confirm = "Test@1234" |
| | 4. Tick Privacy Policy |
| | 5. Bấm Continue |
| **Kết quả mong đợi** | Thông báo lỗi "Warning: E-Mail Address does not appear to be valid!" |

---

## C-03: Email đã tồn tại

| Trường | Nội dung |
|--------|----------|
| **ID** | C-03 |
| **Mục tiêu** | Kiểm tra trùng email khi đăng ký |
| **Tiền điều kiện** | Đã có tài khoản với email "testcustomer@example.com" |
| **Các bước thực hiện** | 1. Mở form Register |
| | 2. Nhập đầy đủ thông tin hợp lệ |
| | 3. Nhập Email = "testcustomer@example.com" (đã tồn tại) |
| | 4. Bấm Continue |
| **Kết quả mong đợi** | Thông báo lỗi "Warning: E-Mail Address is already registered!" |

---

## C-04: Password quá ngắn

| Trường | Nội dung |
|--------|----------|
| **ID** | C-04 |
| **Mục tiêu** | Kiểm tra validate độ dài mật khẩu tối thiểu |
| **Tiền điều kiện** | Ở form Register |
| **Các bước thực hiện** | 1. Nhập thông tin hợp lệ |
| | 2. Nhập Password = "123" (dưới 4 ký tự) |
| | 3. Nhập Confirm Password = "123" |
| | 4. Bấm Continue |
| **Kết quả mong đợi** | Thông báo lỗi về độ dài mật khẩu |

---

## C-05: Confirm password không khớp

| Trường | Nội dung |
|--------|----------|
| **ID** | C-05 |
| **Mục tiêu** | Kiểm tra validate confirm password |
| **Tiền điều kiện** | Ở form Register |
| **Các bước thực hiện** | 1. Nhập thông tin hợp lệ |
| | 2. Nhập Password = "Test@1234" |
| | 3. Nhập Confirm Password = "xyz123" (khác password) |
| | 4. Bấm Continue |
| **Kết quả mong đợi** | Thông báo lỗi "Warning: Password confirmation does not match password!" |

---

## C-06: Đăng nhập đúng

| Trường | Nội dung |
|--------|----------|
| **ID** | C-06 |
| **Mục tiêu** | Kiểm tra đăng nhập với thông tin đúng |
| **Tiền điều kiện** | Có tài khoản "testcustomer@example.com" / "Test@1234" |
| **Các bước thực hiện** | 1. Mở storefront > My Account > Login |
| | 2. Nhập Email = "testcustomer@example.com" |
| | 3. Nhập Password = "Test@1234" |
| | 4. Bấm Login |
| **Kết quả mong đợi** | Đăng nhập thành công. Chuyển đến trang My Account. Header hiển thị tên khách hàng |

---

## C-07: Đăng nhập sai mật khẩu

| Trường | Nội dung |
|--------|----------|
| **ID** | C-07 |
| **Mục tiêu** | Kiểm tra đăng nhập với mật khẩu sai |
| **Tiền điều kiện** | Có tài khoản hợp lệ |
| **Các bước thực hiện** | 1. Mở trang Login |
| | 2. Nhập Email = "testcustomer@example.com" |
| | 3. Nhập Password = "wrongpassword" |
| | 4. Bấm Login |
| **Kết quả mong đợi** | Thông báo lỗi "Warning: No match for E-Mail Address and/or Password." |

---

## C-08: Quên mật khẩu với email tồn tại

| Trường | Nội dung |
|--------|----------|
| **ID** | C-08 |
| **Mục tiêu** | Kiểm tra chức năng Forgotten Password |
| **Tiền điều kiện** | Có tài khoản "testcustomer@example.com" |
| **Các bước thực hiện** | 1. Mở trang Login |
| | 2. Bấm "Forgotten Password" |
| | 3. Nhập Email = "testcustomer@example.com" |
| | 4. Bấm Continue |
| **Kết quả mong đợi** | Thông báo "An email with a confirmation link has been sent your email address" hoặc tương tự |

---

## C-09: Quên mật khẩu với email không tồn tại

| Trường | Nội dung |
|--------|----------|
| **ID** | C-09 |
| **Mục tiêu** | Kiểm tra Forgotten Password với email lạ |
| **Tiền điều kiện** | Email "notexist@example.com" không có trong hệ thống |
| **Các bước thực hiện** | 1. Mở trang Login > Forgotten Password |
| | 2. Nhập Email = "notexist@example.com" |
| | 3. Bấm Continue |
| **Kết quả mong đợi** | Hệ thống xử lý an toàn, không lộ thông tin nhạy cảm. Có thể hiện thông báo chung hoặc lỗi |

---

## C-10: Cập nhật thông tin cá nhân

| Trường | Nội dung |
|--------|----------|
| **ID** | C-10 |
| **Mục tiêu** | Kiểm tra chỉnh sửa thông tin tài khoản |
| **Tiền điều kiện** | Customer đã đăng nhập |
| **Các bước thực hiện** | 1. Vào My Account > Edit Account |
| | 2. Thay đổi First Name = "Nguyen Updated" |
| | 3. Thay đổi Telephone = "0987654321" |
| | 4. Bấm Continue |
| **Kết quả mong đợi** | Thông báo "Success: Your account has been successfully updated." |

---

## C-11: Thêm địa chỉ giao hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | C-11 |
| **Mục tiêu** | Kiểm tra thêm địa chỉ mới |
| **Tiền điều kiện** | Customer đã đăng nhập |
| **Các bước thực hiện** | 1. Vào My Account > Address Book > New Address |
| | 2. Nhập First Name = "Nguyen", Last Name = "Van Test" |
| | 3. Nhập Address 1 = "456 New Street" |
| | 4. Nhập City = "Ha Noi" |
| | 5. Chọn Country = "Vietnam", Region = "Ha Noi" |
| | 6. Nhập Postcode = "100000" |
| | 7. Bấm Continue |
| **Kết quả mong đợi** | Địa chỉ mới xuất hiện trong Address Book |

---

## C-12: Truy cập account khi chưa đăng nhập

| Trường | Nội dung |
|--------|----------|
| **ID** | C-12 |
| **Mục tiêu** | Kiểm tra bảo vệ trang account |
| **Tiền điều kiện** | Không có session customer (đã logout hoặc mở trình duyệt mới) |
| **Các bước thực hiện** | 1. Mở URL trực tiếp: http://localhost/index.php?route=account/account |
| **Kết quả mong đợi** | Hệ thống redirect về trang Login với thông báo "You must be logged in to access this page" hoặc tương tự |

---

## C-13: Đăng xuất

| Trường | Nội dung |
|--------|----------|
| **ID** | C-13 |
| **Mục tiêu** | Kiểm tra đăng xuất xóa session |
| **Tiền điều kiện** | Customer đã đăng nhập |
| **Các bước thực hiện** | 1. Bấm My Account > Logout |
| | 2. Thử mở lại trang Account |
| **Kết quả mong đợi** | Session bị xóa. Redirect về trang Login hoặc Homepage. Header không hiển thị tên khách hàng |

---

## C-14: Đổi mật khẩu

| Trường | Nội dung |
|--------|----------|
| **ID** | C-14 |
| **Mục tiêu** | Kiểm tra đổi mật khẩu thành công |
| **Tiền điều kiện** | Customer đã đăng nhập, mật khẩu hiện tại = "Test@1234" |
| **Các bước thực hiện** | 1. Vào My Account > Change Password |
| | 2. Nhập Password = "Test@1234" (mật khẩu cũ) |
| | 3. Nhập New Password = "NewPass@1234" |
| | 4. Bấm Continue |
| | 5. Logout, đăng nhập lại với mật khẩu mới |
| **Kết quả mong đợi** | Thông báo thành công. Đăng nhập với "NewPass@1234" thành công |

---

## C-15: Đổi mật khẩu với mật khẩu cũ sai

| Trường | Nội dung |
|--------|----------|
| **ID** | C-15 |
| **Mục tiêu** | Kiểm tra validate mật khẩu cũ |
| **Tiền điều kiện** | Customer đã đăng nhập |
| **Các bước thực hiện** | 1. Vào My Account > Change Password |
| | 2. Nhập Password = "wrongoldpass" |
| | 3. Nhập New Password = "NewPass@1234" |
| | 4. Bấm Continue |
| **Kết quả mong đợi** | Thông báo lỗi "Warning: Your password does not match the one in our records!" hoặc tương tự |

---

## C-16: Đăng ký với email in hoa

| Trường | Nội dung |
|--------|----------|
| **ID** | C-16 |
| **Mục tiêu** | Kiểm tra xử lý email viết hoa |
| **Tiền điều kiện** | Email "TEST@EXAMPLE.COM" chưa tồn tại |
| **Các bước thực hiện** | 1. Mở form Register |
| | 2. Nhập Email = "TEST@EXAMPLE.COM" |
| | 3. Nhập các trường khác hợp lệ |
| | 4. Bấm Continue |
| | 5. Thử đăng nhập với "test@example.com" (chữ thường) |
| **Kết quả mong đợi** | Hệ thống chấp nhận hoặc chuyển về chữ thường. Đăng nhập được với cả 2 dạng |

---

## C-17: Đăng ký với ký tự đặc biệt trong tên

| Trường | Nội dung |
|--------|----------|
| **ID** | C-17 |
| **Mục tiêu** | Kiểm tra ký tự Unicode trong tên |
| **Tiền điều kiện** | Ở form Register |
| **Các bước thực hiện** | 1. Nhập First Name = "Nguyễn Văn" |
| | 2. Nhập Last Name = "Test - Đẹp" |
| | 3. Nhập các trường khác hợp lệ |
| | 4. Bấm Continue |
| **Kết quả mong đợi** | Hệ thống chấp nhận và lưu đúng ký tự Unicode |

---

## C-18: Xem lịch sử đơn hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | C-18 |
| **Mục tiêu** | Kiểm tra xem danh sách đơn hàng đã đặt |
| **Tiền điều kiện** | Customer đã đăng nhập, đã có ít nhất 1 đơn hàng |
| **Các bước thực hiện** | 1. Vào My Account > Order History |
| **Kết quả mong đợi** | Hiển thị danh sách đơn hàng với Order ID, Date, Status, Total |

---

## C-19: Xem chi tiết đơn hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | C-19 |
| **Mục tiêu** | Kiểm tra xem chi tiết đơn hàng |
| **Tiền điều kiện** | Customer có đơn hàng trong Order History |
| **Các bước thực hiện** | 1. Vào My Account > Order History |
| | 2. Bấm View trên một đơn hàng |
| **Kết quả mong đợi** | Hiển thị chi tiết: sản phẩm, số lượng, tổng tiền, trạng thái, địa chỉ giao hàng |

---

## C-20: Sửa địa chỉ hiện có

| Trường | Nội dung |
|--------|----------|
| **ID** | C-20 |
| **Mục tiêu** | Kiểm tra chỉnh sửa địa chỉ đã lưu |
| **Tiền điều kiện** | Customer có địa chỉ trong Address Book |
| **Các bước thực hiện** | 1. Vào My Account > Address Book |
| | 2. Bấm Edit trên địa chỉ |
| | 3. Thay đổi City = "Da Nang", Telephone = "0911222333" |
| | 4. Bấm Continue |
| **Kết quả mong đợi** | Địa chỉ được cập nhật đúng |

---

## C-21: Xóa địa chỉ

| Trường | Nội dung |
|--------|----------|
| **ID** | C-21 |
| **Mục tiêu** | Kiểm tra xóa địa chỉ |
| **Tiền điều kiện** | Customer có nhiều hơn 1 địa chỉ |
| **Các bước thực hiện** | 1. Vào My Account > Address Book |
| | 2. Bấm Delete trên một địa chỉ (kh phải default) |
| **Kết quả mong đợi** | Địa chỉ bị xóa khỏi Address Book |

---

## C-22: Đặt địa chỉ mặc định

| Trường | Nội dung |
|--------|----------|
| **ID** | C-22 |
| **Mục tiêu** | Kiểm tra thay đổi địa chỉ mặc định |
| **Tiền điều kiện** | Customer có 2+ địa chỉ |
| **Các bước thực hiện** | 1. Vào My Account > Address Book |
| | 2. Chọn địa chỉ khác làm default |
| **Kết quả mong đợi** | Địa chỉ mặc định được thay đổi. Hiển thị "Default Address" trên địa chỉ mới |

---

## C-23: Đăng ký với số điện thoại

| Trường | Nội dung |
|--------|----------|
| **ID** | C-23 |
| **Mục tiêu** | Kiểm tra validate số điện thoại |
| **Tiền điều kiện** | Ở form Register |
| **Các bước thực hiện** | 1. Thử nhập Telephone = "abc" (không phải số) |
| | 2. Bấm Continue |
| | 3. Thử lại với Telephone = "0909123456" |
| | 4. Bấm Continue |
| **Kết quả mong đợi** | Lần 1: lỗi validate hoặc chấp nhận (tùy cấu hình). Lần 2: đăng ký thành công |

---

## C-24: Quên mật khẩu - kiểm tra email reset

| Trường | Nội dung |
|--------|----------|
| **ID** | C-24 |
| **Mục tiêu** | Kiểm tra nội dung email reset password |
| **Tiền điều kiện** | Có tài khoản hợp lệ |
| **Các bước thực hiện** | 1. Forgotten Password > nhập email > Continue |
| | 2. Kiểm tra email nhận được |
| **Kết quả mong đợi** | Email chứa link reset password hợp lệ |

---

## C-25: Reset password qua link

| Trường | Nội dung |
|--------|----------|
| **ID** | C-25 |
| **Mục tiêu** | Kiểm tra đặt lại mật khẩu qua link |
| **Tiền điều kiện** | Đã nhận email reset password |
| **Các bước thực hiện** | 1. Click link trong email |
| | 2. Nhập mật khẩu mới = "ResetPass@1234" |
| | 3. Xác nhận mật khẩu |
| | 4. Bấm Continue |
| | 5. Đăng nhập với mật khẩu mới |
| **Kết quả mong đợi** | Mật khẩu được đặt lại. Đăng nhập thành công với "ResetPass@1234" |

---

## C-26: Đăng ký bỏ trống email

| Trường | Nội dung |
|--------|----------|
| **ID** | C-26 |
| **Mục tiêu** | Kiểm tra validate email bắt buộc |
| **Tiền điều kiện** | Ở form Register |
| **Các bước thực hiện** | 1. Nhập First Name, Last Name, Telephone, Password hợp lệ |
| | 2. Để trống Email |
| | 3. Bấm Continue |
| **Kết quả mong đợi** | Thông báo lỗi "Warning: E-Mail Address does not appear to be valid!" |

---

## C-27: Đăng ký bỏ trống họ tên

| Trường | Nội dung |
|--------|----------|
| **ID** | C-27 |
| **Mục tiêu** | Kiểm tra validate tên bắt buộc |
| **Tiền điều kiện** | Ở form Register |
| **Các bước thực hiện** | 1. Để trống First Name và Last Name |
| | 2. Nhập Email, Telephone, Password hợp lệ |
| | 3. Bấm Continue |
| **Kết quả mong đợi** | Thông báo lỗi về First Name và Last Name |

---

## C-28: Kiểm tra newsletter subscription

| Trường | Nội dung |
|--------|----------|
| **ID** | C-28 |
| **Mục tiêu** | Kiểm tra đăng ký/hủy newsletter |
| **Tiền điều kiện** | Customer đã đăng nhập |
| **Các bước thực hiện** | 1. Vào My Account > Newsletter |
| | 2. Chọn Subscribe > Continue |
| | 3. Kiểm tra lại trạng thái |
| | 4. Chọn Unsubscribe > Continue |
| **Kết quả mong đợi** | Tùy chọn newsletter được lưu đúng. Thông báo thành công |

---

## C-29: Đăng nhập sau khi đổi mật khẩu

| Trường | Nội dung |
|--------|----------|
| **ID** | C-29 |
| **Mục tiêu** | Kiểm tra đăng nhập với mật khẩu mới sau khi đổi |
| **Tiền điều kiện** | Đã đổi mật khẩu từ "Test@1234" thành "NewPass@1234" |
| **Các bước thực hiện** | 1. Logout |
| | 2. Đăng nhập với Email = "testcustomer@example.com", Password = "NewPass@1234" |
| **Kết quả mong đợi** | Đăng nhập thành công |

---

## C-30: Kiểm tra session timeout

| Trường | Nội dung |
|--------|----------|
| **ID** | C-30 |
| **Mục tiêu** | Kiểm tra xử lý khi session hết hạn |
| **Tiền điều kiện** | Customer đã đăng nhập |
| **Các bước thực hiện** | 1. Đăng nhập |
| | 2. Đợi session hết hạn (hoặc xóa cookie session thủ công) |
| | 3. Thử mở trang My Account |
| **Kết quả mong đợi** | Hệ thống redirect về trang Login |

---

## C-31: Truy cập trang admin bằng tài khoản customer

| Trường | Nội dung |
|--------|----------|
| **ID** | C-31 |
| **Mục tiêu** | Kiểm tra phân quyền customer không được vào admin |
| **Tiền điều kiện** | Customer đã đăng nhập ở storefront |
| **Các bước thực hiện** | 1. Mở URL http://localhost/admin/ |
| **Kết quả mong đợi** | Hệ thống không cho phép truy cập. Hiển thị trang login admin hoặc lỗi permission |

---

## C-32: Đăng ký với mật khẩu có ký tự đặc biệt

| Trường | Nội dung |
|--------|----------|
| **ID** | C-32 |
| **Mục tiêu** | Kiểm tra mật khẩu với ký tự đặc biệt |
| **Tiền điều kiện** | Ở form Register |
| **Các bước thực hiện** | 1. Nhập Password = "P@ss!#$%^&*" |
| | 2. Nhập Confirm Password = "P@ss!#$%^&*" |
| | 3. Nhập các trường khác hợp lệ |
| | 4. Bấm Continue |
| | 5. Logout, đăng nhập với mật khẩu mới |
| **Kết quả mong đợi** | Đăng ký thành công. Đăng nhập được với mật khẩu chứa ký tự đặc biệt |

---

## C-33: Kiểm tra nút Back/Cancel

| Trường | Nội dung |
|--------|----------|
| **ID** | C-33 |
| **Mục tiêu** | Kiểm tra nút điều hướng Back/Cancel |
| **Tiền điều kiện** | Ở form Register hoặc Login |
| **Các bước thực hiện** | 1. Ở form Register, bấm Back hoặc breadcrumb |
| | 2. Ở form Login, bấm Back |
| **Kết quả mong đợi** | Quay về trang trước đó (Homepage hoặc My Account) |

---

## Bảng tổng hợp kết quả

| ID | Mục tiêu | Trạng thái | Pass/Fail | Ghi chú |
|----|----------|------------|-----------|---------|
| C-01 | Đăng ký hợp lệ | Chưa chạy | | |
| C-02 | Email sai định dạng | Chưa chạy | | |
| C-03 | Email đã tồn tại | Chưa chạy | | |
| C-04 | Password quá ngắn | Chưa chạy | | |
| C-05 | Confirm password không khớp | Chưa chạy | | |
| C-06 | Đăng nhập đúng | Chưa chạy | | |
| C-07 | Đăng nhập sai mật khẩu | Chưa chạy | | |
| C-08 | Quên mật khẩu - email tồn tại | Chưa chạy | | |
| C-09 | Quên mật khẩu - email không tồn tại | Chưa chạy | | |
| C-10 | Cập nhật thông tin cá nhân | Chưa chạy | | |
| C-11 | Thêm địa chỉ | Chưa chạy | | |
| C-12 | Truy cập account chưa đăng nhập | Chưa chạy | | |
| C-13 | Đăng xuất | Chưa chạy | | |
| C-14 | Đổi mật khẩu | Chưa chạy | | |
| C-15 | Đổi mật khẩu - old password sai | Chưa chạy | | |
| C-16 | Email in hoa | Chưa chạy | | |
| C-17 | Ký tự Unicode trong tên | Chưa chạy | | |
| C-18 | Xem lịch sử đơn hàng | Chưa chạy | | |
| C-19 | Xem chi tiết đơn hàng | Chưa chạy | | |
| C-20 | Sửa địa chỉ | Chưa chạy | | |
| C-21 | Xóa địa chỉ | Chưa chạy | | |
| C-22 | Đặt địa chỉ mặc định | Chưa chạy | | |
| C-23 | Validate số điện thoại | Chưa chạy | | |
| C-24 | Email reset password | Chưa chạy | | |
| C-25 | Reset password qua link | Chưa chạy | | |
| C-26 | Bỏ trống email | Chưa chạy | | |
| C-27 | Bỏ trống họ tên | Chưa chạy | | |
| C-28 | Newsletter subscription | Chưa chạy | | |
| C-29 | Đăng nhập sau đổi mật khẩu | Chưa chạy | | |
| C-30 | Session timeout | Chưa chạy | | |
| C-31 | Customer truy cập admin | Chưa chạy | | |
| C-32 | Mật khẩu ký tự đặc biệt | Chưa chạy | | |
| C-33 | Nút Back/Cancel | Chưa chạy | | |
