# Test Case - Thành viên 4: Quản lý Đơn hàng & Trả hàng (Admin Sales)

**Module:** Admin Sales - Orders & Returns
**Tổng số test case:** 31
**Tester:** Thành viên 4
**Môi trường:** OpenCart 4.1.0.3, Docker, Chrome/Edge

---

## Dữ liệu kiểm thử chuẩn

| Loại | Giá trị mẫu |
|------|-------------|
| Admin Username | "admin" |
| Admin Password | "admin" |
| Order mẫu | Đơn hàng đã tạo từ checkout (Status = Pending) |
| Customer mẫu | "testcustomer@example.com" |
| Return Reason | "Wrong Product", "Other" |

---

## S-01: Xem danh sách đơn hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | S-01 |
| **Mục tiêu** | Kiểm tra hiển thị danh sách đơn hàng |
| **Tiền điều kiện** | Có ít nhất 1 đơn hàng trong hệ thống |
| **Các bước thực hiện** | 1. Đăng nhập Admin |
| | 2. Vào Sales > Orders |
| **Kết quả mong đợi** | Danh sách đơn hàng hiển thị với các cột: Order ID, Customer, Status, Date Added, Total, Action |

---

## S-02: Lọc theo mã đơn hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | S-02 |
| **Mục tiêu** | Kiểm tra filter theo Order ID |
| **Tiền điều kiện** | Có đơn hàng với Order ID = 1 |
| **Các bước thực hiện** | 1. Vào Sales > Orders |
| | 2. Nhập Order ID = "1" vào filter |
| | 3. Bấm Filter |
| **Kết quả mong đợi** | Danh sách chỉ hiển thị đơn hàng có ID = 1 |

---

## S-03: Lọc theo tên khách hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | S-03 |
| **Mục tiêu** | Kiểm tra filter theo Customer Name |
| **Tiền điều kiện** | Có đơn hàng của customer "testcustomer" |
| **Các bước thực hiện** | 1. Vào Sales > Orders |
| | 2. Nhập "testcustomer" vào filter Customer Name |
| | 3. Bấm Filter |
| **Kết quả mong đợi** | Danh sách hiển thị đơn hàng của khách hàng "testcustomer" |

---

## S-04: Lọc theo trạng thái

| Trường | Nội dung |
|--------|----------|
| **ID** | S-04 |
| **Mục tiêu** | Kiểm tra filter theo Order Status |
| **Tiền điều kiện** | Có đơn hàng với nhiều trạng thái khác nhau |
| **Các bước thực hiện** | 1. Vào Sales > Orders |
| | 2. Chọn filter Order Status = "Pending" |
| | 3. Bấm Filter |
| **Kết quả mong đợi** | Danh sách chỉ hiển thị đơn hàng có trạng thái Pending |

---

## S-05: Xem chi tiết đơn hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | S-05 |
| **Mục tiêu** | Kiểm tra trang chi tiết đơn hàng |
| **Tiền điều kiện** | Có đơn hàng mẫu |
| **Các bước thực hiện** | 1. Vào Sales > Orders |
| | 2. Bấm nút View (eye icon) trên đơn hàng |
| **Kết quả mong đợi** | Hiển thị chi tiết: Order ID, Customer info, Products, Quantities, Prices, Totals, Payment/Shipping Address |

---

## S-06: Cập nhật trạng thái đơn

| Trường | Nội dung |
|--------|----------|
| **ID** | S-06 |
| **Mục tiêu** | Kiểm tra thay đổi trạng thái đơn hàng |
| **Tiền điều kiện** | Có đơn hàng với Status = "Pending" (0) |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng (View) |
| | 2. Ở tab Order History > Add Order History |
| | 3. Chọn Order Status = "Processing" (1) |
| | 4. Nhập Comment = "Processing order" |
| | 5. Bấm Add History |
| **Kết quả mong đợi** | Thông báo "Success". Trạng thái đơn chuyển sang Processing. Lịch sử cập nhật |

---

## S-07: Cập nhật trạng thái không hợp lệ

| Trường | Nội dung |
|--------|----------|
| **ID** | S-07 |
| **Mục tiêu** | Kiểm tra validate trạng thái khi cập nhật |
| **Tiền điều kiện** | Có đơn hàng mẫu |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Ở Add Order History |
| | 3. Không chọn Order Status (để trống nếu UI cho phép) |
| | 4. Bấm Add History |
| **Kết quả mong đợi** | Hệ thống không lưu dữ liệu sai. Hiển thị lỗi hoặc bắt buộc chọn trạng thái |

---

## S-08: In hóa đơn

| Trường | Nội dung |
|--------|----------|
| **ID** | S-08 |
| **Mục tiêu** | Kiểm tra in hóa đơn đơn hàng |
| **Tiền điều kiện** | Có đơn hàng đã tạo |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Bấm nút Print Invoice (printer icon) |
| **Kết quả mong đợi** | Hóa đơn hiển thị đúng: Order ID, Customer info, Products, Quantities, Prices, Totals, Payment/Shipping Address. Có thể in hoặc lưu PDF |

---

## S-09: Tạo yêu cầu trả hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | S-09 |
| **Mục tiêu** | Kiểm tra tạo return request |
| **Tiền điều kiện** | Có đơn hàng đã hoàn tất (Status = Complete) |
| **Các bước thực hiện** | 1. Vào Sales > Returns > Add New (+) |
| | 2. Nhập Order ID = ID đơn hàng |
| | 3. Nhập First Name, Last Name, Email |
| | 4. Nhập Telephone |
| | 5. Chọn Product liên quan |
| | 6. Nhập Product opened = No |
| | 7. Chọn Return Reason = "Wrong Product" |
| | 8. Nhập comment |
| | 9. Bấm Save |
| **Kết quả mong đợi** | Return request được tạo. Hiển thị trong danh sách Sales > Returns |

---

## S-10: Cập nhật trạng thái return

| Trường | Nội dung |
|--------|----------|
| **ID** | S-10 |
| **Mục tiêu** | Kiểm tra thay đổi trạng thái return |
| **Tiền điều kiện** | Có return request với Status = "Pending" |
| **Các bước thực hiện** | 1. Vào Sales > Returns |
| | 2. Mở chi tiết return request |
| | 3. Đổi Return Status = "Received" |
| | 4. Bấm Save |
| **Kết quả mong đợi** | Trạng thái return được cập nhật thành "Received" |

---

## S-11: User admin không đủ quyền

| Trường | Nội dung |
|--------|----------|
| **ID** | S-11 |
| **Mục tiêu** | Kiểm tra phân quyền truy cập Sales |
| **Tiền điều kiện** | Tạo admin user mới KHÔNG có quyền access/sale/order |
| **Các bước thực hiện** | 1. Đăng nhập bằng user thiếu quyền |
| | 2. Thử mở Sales > Orders |
| **Kết quả mong đợi** | Hệ thống chặn truy cập. Hiển thị lỗi "Warning: You do not have permission to access this page!" hoặc không thấy menu Sales |

---

## S-12: Lọc theo ngày đặt hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | S-12 |
| **Mục tiêu** | Kiểm tra filter theo Date Added |
| **Tiền điều kiện** | Có đơn hàng trong nhiều ngày khác nhau |
| **Các bước thực hiện** | 1. Vào Sales > Orders |
| | 2. Nhập Date Added From = "2026-01-01" |
| | 3. Nhập Date Added To = "2026-06-01" |
| | 4. Bấm Filter |
| **Kết quả mong đợi** | Danh sách chỉ hiển thị đơn hàng trong khoảng ngày đã chọn |

---

## S-13: Xem lịch sử trạng thái đơn

| Trường | Nội dung |
|--------|----------|
| **ID** | S-13 |
| **Mục tiêu** | Kiểm tra hiển thị lịch sử thay đổi trạng thái |
| **Tiền điều kiện** | Đơn hàng đã qua nhiều trạng thái (Pending → Processing → Complete) |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Xem tab/partial Order History |
| **Kết quả mong đợi** | Hiển thị đầy đủ các thay đổi trạng thái theo thời gian: Date Added, Status, Notify, Comment |

---

## S-14: Thêm ghi chú cho đơn hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | S-14 |
| **Mục tiêu** | Kiểm tra thêm comment vào order history |
| **Tiền điều kiện** | Có đơn hàng mẫu |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Ở Add Order History: nhập Comment = "Khách yêu cầu giao nhanh" |
| | 3. Chọn Status = "Processing" |
| | 4. Bấm Add History |
| **Kết quả mong đợi** | Ghi chú được thêm vào order history. Hiển thị trong danh sách lịch sử |

---

## S-15: Cập nhật trạng thái + gửi email

| Trường | Nội dung |
|--------|----------|
| **ID** | S-15 |
| **Mục tiêu** | Kiểm tra notify customer khi cập nhật trạng thái |
| **Tiền điều kiện** | Có đơn hàng Status = "Pending" |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Chọn Order Status = "Processing" |
| | 3. Tick checkbox "Notify Customer" |
| | 4. Nhập Comment = "Your order is being processed" |
| | 5. Bấm Add History |
| **Kết quả mong đợi** | Trạng thái cập nhật. Email thông báo được gửi cho khách hàng |

---

## S-16: Cập nhật trạng thái Processing

| Trường | Nội dung |
|--------|----------|
| **ID** | S-16 |
| **Mục tiêu** | Kiểm tra chuyển trạng thái Pending → Processing |
| **Tiền điều kiện** | Đơn hàng Status = "Pending" |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Chọn Status = "Processing" |
| | 3. Bấm Add History |
| **Kết quả mong đợi** | Trạng thái đơn chuyển sang Processing |

---

## S-17: Cập nhật trạng thái Complete

| Trường | Nội dung |
|--------|----------|
| **ID** | S-17 |
| **Mục tiêu** | Kiểm tra chuyển trạng thái Processing → Complete |
| **Tiền điều kiện** | Đơn hàng Status = "Processing" |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Chọn Status = "Complete" |
| | 3. Bấm Add History |
| **Kết quả mong đợi** | Trạng thái đơn chuyển sang Complete |

---

## S-18: Hủy đơn hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | S-18 |
| **Mục tiêu** | Kiểm tra hủy đơn hàng |
| **Tiền điều kiện** | Đơn hàng Status = "Pending" |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Chọn Status = "Canceled" |
| | 3. Nhập Comment = "Khách yêu cầu hủy" |
| | 4. Bấm Add History |
| **Kết quả mong đợi** | Trạng thái đơn chuyển sang Canceled |

---

## S-19: Tạo return với lý do wrong product

| Trường | Nội dung |
|--------|----------|
| **ID** | S-19 |
| **Mục tiêu** | Kiểm tra return reason "Wrong Product" |
| **Tiền điều kiện** | Có đơn hàng Complete |
| **Các bước thực hiện** | 1. Sales > Returns > Add New |
| | 2. Nhập thông tin return |
| | 3. Chọn Return Reason = "Wrong Product" |
| | 4. Bấm Save |
| **Kết quả mong đợi** | Return request được tạo với lý do "Wrong Product" |

---

## S-20: Tạo return với lý do Other

| Trường | Nội dung |
|--------|----------|
| **ID** | S-20 |
| **Mục tiêu** | Kiểm tra return reason "Other" |
| **Tiền điều kiện** | Có đơn hàng Complete |
| **Các bước thực hiện** | 1. Sales > Returns > Add New |
| | 2. Nhập thông tin return |
| | 3. Chọn Return Reason = "Other" |
| | 4. Nhập Comment mô tả lý do |
| | 5. Bấm Save |
| **Kết quả mong đợi** | Return request được tạo với lý do "Other" và comment |

---

## S-21: Cập nhật trạng thái return Received

| Trường | Nội dung |
|--------|----------|
| **ID** | S-21 |
| **Mục tiêu** | Kiểm tra chuyển return Pending → Received |
| **Tiền điều kiện** | Return request Status = "Pending" |
| **Các bước thực hiện** | 1. Sales > Returns |
| | 2. Mở chi tiết return |
| | 3. Đổi Status = "Received" |
| | 4. Bấm Save |
| **Kết quả mong đợi** | Trạng thái return chuyển sang Received |

---

## S-22: Xem chi tiết return

| Trường | Nội dung |
|--------|----------|
| **ID** | S-22 |
| **Mục tiêu** | Kiểm tra hiển thị chi tiết return request |
| **Tiền điều kiện** | Có return request đã tạo |
| **Các bước thực hiện** | 1. Sales > Returns |
| | 2. Bấm View trên return request |
| **Kết quả mong đợi** | Hiển thị: Return ID, Order ID, Customer info, Product, Reason, Status, Date |

---

## S-23: Lọc đơn theo trạng thái Complete

| Trường | Nội dung |
|--------|----------|
| **ID** | S-23 |
| **Mục tiêu** | Kiểm tra filter đơn Complete |
| **Tiền điều kiện** | Có đơn với nhiều trạng thái |
| **Các bước thực hiện** | 1. Sales > Orders |
| | 2. Chọn Order Status = "Complete" |
| | 3. Bấm Filter |
| **Kết quả mong đợi** | Chỉ hiển thị đơn hàng có trạng thái Complete |

---

## S-24: In phiếu đóng gói

| Trường | Nội dung |
|--------|----------|
| **ID** | S-24 |
| **Mục tiêu** | Kiểm tra in Packing Slip |
| **Tiền điều kiện** | Có đơn hàng đã tạo |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Bấm nút Print Packing Slip |
| **Kết quả mong đợi** | Phiếu đóng gói hiển thị đúng: Order ID, Customer, Products, Quantities, Shipping Address |

---

## S-25: Xem đơn hàng với nhiều sản phẩm

| Trường | Nội dung |
|--------|----------|
| **ID** | S-25 |
| **Mục tiêu** | Kiểm tra đơn hàng có 3+ sản phẩm |
| **Tiền điều kiện** | Có đơn hàng chứa 3 sản phẩm khác nhau |
| **Các bước thực hiện** | 1. Sales > Orders |
| | 2. Bấm View đơn hàng có nhiều sản phẩm |
| **Kết quả mong đợi** | Hiển thị đầy đủ tất cả sản phẩm trong đơn với tên, số lượng, giá, tổng |

---

## S-26: Kiểm tra tổng tiền đơn

| Trường | Nội dung |
|--------|----------|
| **ID** | S-26 |
| **Mục tiêu** | Kiểm tra tính toán tổng tiền đơn hàng |
| **Tiền điều kiện** | Có đơn hàng mẫu |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Kiểm tra bảng Total: Sub-Total, Shipping, Tax, Total |
| **Kết quả mong đợi** | Total = Sub-Total + Shipping + Tax - Coupon (nếu có). Các giá trị chính xác |

---

## S-27: Lọc đơn không có kết quả

| Trường | Nội dung |
|--------|----------|
| **ID** | S-27 |
| **Mục tiêu** | Kiểm tra filter không khớp |
| **Tiền điều kiện** | Không có đơn với Order ID = "99999" |
| **Các bước thực hiện** | 1. Sales > Orders |
| | 2. Nhập Order ID = "99999" |
| | 3. Bấm Filter |
| **Kết quả mong đợi** | Hiển thị "No results!" hoặc danh sách rỗng |

---

## S-28: Kiểm tra phân trang danh sách

| Trường | Nội dung |
|--------|----------|
| **ID** | S-28 |
| **Mục tiêu** | Kiểm tra phân trang danh sách đơn hàng |
| **Tiền điều kiện** | Có nhiều đơn hàng (>20) |
| **Các bước thực hiện** | 1. Sales > Orders |
| | 2. Quan sát phân trang phía dưới |
| | 3. Bấm trang 2 |
| **Kết quả mong đợi** | Phân trang hoạt động đúng. Chuyển trang hiển thị đúng đơn hàng tiếp theo |

---

## S-29: Xem thông tin khách hàng trong đơn

| Trường | Nội dung |
|--------|----------|
| **ID** | S-29 |
| **Mục tiêu** | Kiểm tra hiển thị customer info trong đơn |
| **Tiền điều kiện** | Có đơn hàng mẫu |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Kiểm tra phần Customer Details |
| **Kết quả mong đợi** | Hiển thị: Customer Name, Email, Telephone, IP Address |

---

## S-30: Xem địa chỉ giao hàng trong đơn

| Trường | Nội dung |
|--------|----------|
| **ID** | S-30 |
| **Mục tiêu** | Kiểm tra hiển thị shipping address |
| **Tiền điều kiện** | Có đơn hàng mẫu |
| **Các bước thực hiện** | 1. Mở chi tiết đơn hàng |
| | 2. Kiểm tra phần Shipping Address |
| **Kết quả mong đợi** | Hiển thị đầy đủ: Name, Address, City, Zone, Country, Postcode |

---

## S-31: User không có quyền Sales

| Trường | Nội dung |
|--------|----------|
| **ID** | S-31 |
| **Mục tiêu** | Kiểm tra truy cập trực tiếp URL khi không có quyền |
| **Tiền điều kiện** | Admin user không có quyền access/sale/order |
| **Các bước thực hiện** | 1. Đăng nhập bằng user thiếu quyền |
| | 2. Nhập URL trực tiếp: http://localhost/admin/index.php?route=sale/order |
| **Kết quả mong đợi** | Hệ thống hiển thị lỗi "Warning: You do not have permission to access!" |

---

## Bảng tổng hợp kết quả

| ID | Mục tiêu | Trạng thái | Pass/Fail | Ghi chú |
|----|----------|------------|-----------|---------|
| S-01 | Xem danh sách đơn | Chưa chạy | | |
| S-02 | Lọc theo Order ID | Chưa chạy | | |
| S-03 | Lọc theo Customer Name | Chưa chạy | | |
| S-04 | Lọc theo Status | Chưa chạy | | |
| S-05 | Xem chi tiết đơn | Chưa chạy | | |
| S-06 | Cập nhật trạng thái | Chưa chạy | | |
| S-07 | Trạng thái không hợp lệ | Chưa chạy | | |
| S-08 | In hóa đơn | Chưa chạy | | |
| S-09 | Tạo return request | Chưa chạy | | |
| S-10 | Cập nhật trạng thái return | Chưa chạy | | |
| S-11 | User không đủ quyền | Chưa chạy | | |
| S-12 | Lọc theo ngày | Chưa chạy | | |
| S-13 | Lịch sử trạng thái | Chưa chạy | | |
| S-14 | Thêm ghi chú | Chưa chạy | | |
| S-15 | Cập nhật + gửi email | Chưa chạy | | |
| S-16 | Trạng thái Processing | Chưa chạy | | |
| S-17 | Trạng thái Complete | Chưa chạy | | |
| S-18 | Hủy đơn hàng | Chưa chạy | | |
| S-19 | Return - Wrong Product | Chưa chạy | | |
| S-20 | Return - Other | Chưa chạy | | |
| S-21 | Return Received | Chưa chạy | | |
| S-22 | Chi tiết return | Chưa chạy | | |
| S-23 | Lọc đơn Complete | Chưa chạy | | |
| S-24 | In phiếu đóng gói | Chưa chạy | | |
| S-25 | Đơn nhiều sản phẩm | Chưa chạy | | |
| S-26 | Tổng tiền đơn | Chưa chạy | | |
| S-27 | Filter không có kết quả | Chưa chạy | | |
| S-28 | Phân trang | Chưa chạy | | |
| S-29 | Customer info | Chưa chạy | | |
| S-30 | Shipping address | Chưa chạy | | |
| S-31 | URL trực tiếp không quyền | Chưa chạy | | |
