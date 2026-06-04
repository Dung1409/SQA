# Test Case - Thành viên 3: Giỏ hàng, Checkout & Đặt hàng

**Module:** Cart & Checkout
**Tổng số test case:** 28
**Tester:** Thành viên 3
**Môi trường:** OpenCart 4.1.0.3, Docker, Chrome/Edge

---

## Dữ liệu kiểm thử chuẩn

| Loại | Giá trị mẫu |
|------|-------------|
| Customer Email | "testcustomer@example.com" |
| Customer Password | "Test@1234" |
| Sản phẩm mẫu 1 | "MacBook" (còn hàng, Price = 100000) |
| Sản phẩm mẫu 2 | "iPhone" (còn hàng, Price = 50000) |
| Địa chỉ giao hàng | Địa chỉ đã lưu trong Address Book |
| Shipping Method | Free Shipping |
| Payment Method | Cash On Delivery |
| Coupon Code | "TESTCOUPON" (nếu có) |

---

## O-01: Thêm một sản phẩm vào giỏ

| Trường | Nội dung |
|--------|----------|
| **ID** | O-01 |
| **Mục tiêu** | Kiểm tra thêm sản phẩm vào giỏ hàng |
| **Tiền điều kiện** | Sản phẩm "MacBook" Enabled và còn hàng (Quantity > 0) |
| **Các bước thực hiện** | 1. Mở storefront |
| | 2. Tìm sản phẩm "MacBook" |
| | 3. Mở trang chi tiết sản phẩm |
| | 4. Bấm "Add to Cart" |
| **Kết quả mong đợi** | Thông báo "Success: You have added MacBook to your shopping cart!" hiển thị. Cart icon ở header tăng số lượng |

---

## O-02: Thêm nhiều sản phẩm

| Trường | Nội dung |
|--------|----------|
| **ID** | O-02 |
| **Mục tiêu** | Kiểm tra giỏ hàng chứa nhiều sản phẩm khác nhau |
| **Tiền điều kiện** | Có 2 sản phẩm "MacBook" và "iPhone" đều Enabled |
| **Các bước thực hiện** | 1. Add to Cart sản phẩm "MacBook" |
| | 2. Add to Cart sản phẩm "iPhone" |
| | 3. Mở trang Shopping Cart |
| **Kết quả mong đợi** | Giỏ hàng hiển thị đúng 2 dòng: MacBook (qty 1) và iPhone (qty 1) |

---

## O-03: Cập nhật số lượng

| Trường | Nội dung |
|--------|----------|
| **ID** | O-03 |
| **Mục tiêu** | Kiểm tra thay đổi số lượng trong giỏ |
| **Tiền điều kiện** | Giỏ có sản phẩm "MacBook" với Quantity = 1 |
| **Các bước thực hiện** | 1. Mở trang Shopping Cart |
| | 2. Đổi Quantity của MacBook từ 1 thành 3 |
| | 3. Bấm nút Update (icon refresh) |
| **Kết quả mong đợi** | Subtotal của MacBook = Price × 3. Total cập nhật đúng |

---

## O-04: Số lượng bằng 0

| Trường | Nội dung |
|--------|----------|
| **ID** | O-04 |
| **Mục tiêu** | Kiểm tra nhập số lượng = 0 |
| **Tiền điều kiện** | Giỏ có sản phẩm |
| **Các bước thực hiện** | 1. Mở trang Shopping Cart |
| | 2. Đổi Quantity = 0 |
| | 3. Bấm Update |
| **Kết quả mong đợi** | Sản phẩm bị xóa khỏi giỏ hoặc hệ thống báo lỗi theo quy định |

---

## O-05: Số lượng âm

| Trường | Nội dung |
|--------|----------|
| **ID** | O-05 |
| **Mục tiêu** | Kiểm tra validate số lượng không được âm |
| **Tiền điều kiện** | Giỏ có sản phẩm |
| **Các bước thực hiện** | 1. Mở trang Shopping Cart |
| | 2. Đổi Quantity = -1 |
| | 3. Bấm Update |
| **Kết quả mong đợi** | Hệ thống không chấp nhận số lượng âm. Sản phẩm bị xóa hoặc hiển thị lỗi |

---

## O-06: Số lượng vượt tồn kho

| Trường | Nội dung |
|--------|----------|
| **ID** | O-06 |
| **Mục tiêu** | Kiểm tra khi số lượng đặt vượt tồn kho |
| **Tiền điều kiện** | Sản phẩm có Quantity trong kho = 10 |
| **Các bước thực hiện** | 1. Mở trang Shopping Cart |
| | 2. Đổi Quantity = 999 |
| | 3. Bấm Update |
| | 4. Thử tiến hành Checkout |
| **Kết quả mong đợi** | Hệ thống cảnh báo "not enough stock" hoặc không cho checkout |

---

## O-07: Xóa sản phẩm khỏi giỏ

| Trường | Nội dung |
|--------|----------|
| **ID** | O-07 |
| **Mục tiêu** | Kiểm tra xóa sản phẩm khỏi giỏ |
| **Tiền điều kiện** | Giỏ có ít nhất 1 sản phẩm |
| **Các bước thực hiện** | 1. Mở trang Shopping Cart |
| | 2. Bấm nút Remove (X) bên cạnh sản phẩm |
| **Kết quả mong đợi** | Sản phẩm bị xóa khỏi giỏ. Nếu giỏ trống, hiển thị "Your shopping cart is empty!" |

---

## O-08: Checkout giỏ hàng rỗng

| Trường | Nội dung |
|--------|----------|
| **ID** | O-08 |
| **Mục tiêu** | Kiểm tra không cho checkout khi giỏ trống |
| **Tiền điều kiện** | Giỏ hàng không có sản phẩm |
| **Các bước thực hiện** | 1. Mở URL http://localhost/index.php?route=checkout/checkout |
| **Kết quả mong đợi** | Hệ thống không cho đặt hàng. Hiển thị thông báo giỏ hàng trống |

---

## O-09: Checkout với khách đã đăng nhập

| Trường | Nội dung |
|--------|----------|
| **ID** | O-09 |
| **Mục tiêu** | Kiểm tra checkout end-to-end với tài khoản customer |
| **Tiền điều kiện** | Customer đã đăng nhập. Giỏ có sản phẩm. Địa chỉ đã lưu |
| **Các bước thực hiện** | 1. Mở Shopping Cart, bấm Checkout |
| | 2. Step 1: chọn địa chỉ giao hàng (đã lưu) |
| | 3. Step 2: chọn Shipping Method = "Free Shipping" |
| | 4. Step 3: chọn Payment Method = "Cash On Delivery" |
| | 5. Step 4: kiểm tra đơn hàng trong tab Confirm |
| | 6. Bấm "Confirm Order" |
| **Kết quả mong đợi** | Đơn hàng được tạo thành công. Hiển thị trang "Your order has been placed!" với Order ID |

---

## O-10: Thiếu địa chỉ giao hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | O-10 |
| **Mục tiêu** | Kiểm tra validate địa chỉ khi checkout |
| **Tiền điều kiện** | Customer đăng nhập nhưng chưa có địa chỉ trong Address Book |
| **Các bước thực hiện** | 1. Thêm sản phẩm vào giỏ |
| | 2. Mở Checkout |
| | 3. Ở bước Payment Address, không có địa chỉ để chọn |
| **Kết quả mong đợi** | Hệ thống yêu cầu thêm địa chỉ hoặc báo lỗi "Please select a payment address" |

---

## O-11: Không chọn payment method

| Trường | Nội dung |
|--------|----------|
| **ID** | O-11 |
| **Mục tiêu** | Kiểm tra validate phương thức thanh toán |
| **Tiền điều kiện** | Đang ở bước checkout, có sản phẩm trong giỏ |
| **Các bước thực hiện** | 1. Checkout đến bước Payment Method |
| | 2. Không chọn phương thức thanh toán nào |
| | 3. Thử Confirm Order |
| **Kết quả mong đợi** | Hệ thống báo lỗi "Please select a payment method!" |

---

## O-12: Kiểm tra đơn sau khi confirm

| Trường | Nội dung |
|--------|----------|
| **ID** | O-12 |
| **Mục tiêu** | Kiểm tra đơn hàng được tạo đúng trong admin |
| **Tiền điều kiện** | Checkout thành công, có Order ID |
| **Các bước thực hiện** | 1. Đăng nhập Admin |
| | 2. Vào Sales > Orders |
| | 3. Tìm đơn hàng vừa tạo theo Order ID |
| | 4. Bấm View |
| **Kết quả mong đợi** | Đơn hàng tồn tại với tổng tiền, sản phẩm, khách hàng đúng |

---

## O-13: Áp dụng mã giảm giá hợp lệ

| Trường | Nội dung |
|--------|----------|
| **ID** | O-13 |
| **Mục tiêu** | Kiểm tra áp dụng coupon code |
| **Tiền điều kiện** | Giỏ có sản phẩm. Có coupon code "TESTCOUPON" đã tạo trong admin |
| **Các bước thực hiện** | 1. Mở Shopping Cart |
| | 2. Nhập coupon code "TESTCOUPON" vào ô Coupon |
| | 3. Bấm Apply Coupon |
| **Kết quả mong đợi** | Giảm giá được áp dụng. Total giảm đúng theo coupon |

---

## O-14: Áp dụng mã giảm giá không hợp lệ

| Trường | Nội dung |
|--------|----------|
| **ID** | O-14 |
| **Mục tiêu** | Kiểm tra coupon code sai |
| **Tiền điều kiện** | Giỏ có sản phẩm |
| **Các bước thực hiện** | 1. Mở Shopping Cart |
| | 2. Nhập coupon code = "INVALIDCODE" |
| | 3. Bấm Apply Coupon |
| **Kết quả mong đợi** | Thông báo lỗi "Warning: Coupon is either invalid, expired or reached its usage limit!" |

---

## O-15: Thêm cùng sản phẩm 2 lần

| Trường | Nội dung |
|--------|----------|
| **ID** | O-15 |
| **Mục tiêu** | Kiểm tra cộng dồn số lượng khi add trùng sản phẩm |
| **Tiền điều kiện** | Sản phẩm "MacBook" đã có trong giỏ với qty = 1 |
| **Các bước thực hiện** | 1. Mở trang sản phẩm "MacBook" |
| | 2. Bấm "Add to Cart" lần nữa |
| | 3. Mở Shopping Cart |
| **Kết quả mong đợi** | MacBook hiển thị Quantity = 2 trong giỏ (không tạo 2 dòng riêng) |

---

## O-16: Thêm sản phẩm có tùy chọn

| Trường | Nội dung |
|--------|----------|
| **ID** | O-16 |
| **Mục tiêu** | Kiểm tra thêm sản phẩm có option vào giỏ |
| **Tiền điều kiện** | Sản phẩm có option (ví dụ: Color = Red/Blue) |
| **Các bước thực hiện** | 1. Mở trang sản phẩm có option |
| | 2. Chọn Color = "Red" |
| | 3. Bấm Add to Cart |
| | 4. Mở Shopping Cart |
| **Kết quả mong đợi** | Giỏ hàng hiển thị sản phẩm với option "Color: Red" đã chọn |

---

## O-17: Checkout với khách vãng lai

| Trường | Nội dung |
|--------|----------|
| **ID** | O-17 |
| **Mục tiêu** | Kiểm tra guest checkout |
| **Tiền điều kiện** | Cấu hình cho phép guest checkout (Admin > System > Settings > Option > Allow Guest Checkout = Yes) |
| **Các bước thực hiện** | 1. Không đăng nhập |
| | 2. Thêm sản phẩm vào giỏ |
| | 3. Mở Checkout |
| | 4. Chọn "Guest Checkout" |
| | 5. Nhập thông tin guest: tên, email, địa chỉ |
| | 6. Chọn shipping, payment, Confirm |
| **Kết quả mong đợi** | Đơn hàng được tạo với thông tin guest |

---

## O-18: Chọn phương thức vận chuyển

| Trường | Nội dung |
|--------|----------|
| **ID** | O-18 |
| **Mục tiêu** | Kiểm tra thay đổi shipping method |
| **Tiền điều kiện** | Có nhiều shipping method: Free Shipping, Flat Rate |
| **Các bước thực hiện** | 1. Checkout đến bước Shipping Method |
| | 2. Chọn "Free Shipping" |
| | 3. Quan sát Total |
| | 4. Chọn "Flat Rate" |
| | 5. Quan sát Total |
| **Kết quả mong đợi** | Phí vận chuyển thay đổi đúng theo phương thức. Total cập nhật |

---

## O-19: Kiểm tra tính thuế

| Trường | Nội dung |
|--------|----------|
| **ID** | O-19 |
| **Mục tiêu** | Kiểm tra thuế được tính đúng |
| **Tiền điều kiện** | Sản phẩm có tax class. Khu vực giao hàng có thuế |
| **Các bước thực hiện** | 1. Thêm sản phẩm có tax class vào giỏ |
| | 2. Checkout với địa chỉ có thuế |
| | 3. Kiểm tra bảng tổng tiền |
| **Kết quả mong đợi** | Tax amount hiển thị đúng theo cấu hình. Total = Subtotal + Shipping + Tax |

---

## O-20: Giỏ hàng lưu sau khi logout

| Trường | Nội dung |
|--------|----------|
| **ID** | O-20 |
| **Mục tiêu** | Kiểm tra giỏ hàng persist qua session |
| **Tiền điều kiện** | Customer đã đăng nhập, có sản phẩm trong giỏ |
| **Các bước thực hiện** | 1. Đăng nhập, thêm sản phẩm vào giỏ |
| | 2. Logout |
| | 3. Đăng nhập lại cùng tài khoản |
| | 4. Kiểm tra giỏ hàng |
| **Kết quả mong đợi** | Giỏ hàng vẫn còn nguyên sản phẩm và số lượng |

---

## O-21: Thay đổi địa chỉ khi checkout

| Trường | Nội dung |
|--------|----------|
| **ID** | O-21 |
| **Mục tiêu** | Kiểm tra shipping method cập nhật khi đổi địa chỉ |
| **Tiền điều kiện** | Customer có 2 địa chỉ khác khu vực |
| **Các bước thực hiện** | 1. Checkout, chọn địa chỉ A |
| | 2. Ghi nhận shipping method và total |
| | 3. Quay lại, đổi sang địa chỉ B |
| | 4. Kiểm tra shipping method và total |
| **Kết quả mong đợi** | Shipping method và total cập nhật lại theo địa chỉ mới |

---

## O-22: Checkout khi sản phẩm hết hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | O-22 |
| **Mục tiêu** | Kiểm tra xử lý sản phẩm hết hàng khi checkout |
| **Tiền điều kiện** | Giỏ có sản phẩm. Admin đã set sản phẩm đó Quantity = 0 |
| **Các bước thực hiện** | 1. Mở giỏ hàng |
| | 2. Thử tiến hành Checkout |
| **Kết quả mong đợi** | Hệ thống thông báo sản phẩm hết hàng, không cho checkout |

---

## O-23: Xem chi tiết đơn đã đặt

| Trường | Nội dung |
|--------|----------|
| **ID** | O-23 |
| **Mục tiêu** | Kiểm tra customer xem đơn hàng đã đặt |
| **Tiền điều kiện** | Customer đã có đơn hàng |
| **Các bước thực hiện** | 1. Đăng nhập > My Account > Order History |
| | 2. Bấm View trên đơn hàng |
| **Kết quả mong đợi** | Hiển thị đúng sản phẩm, số lượng, tổng tiền, trạng thái đơn |

---

## O-24: Kiểm tra order confirmation

| Trường | Nội dung |
|--------|----------|
| **ID** | O-24 |
| **Mục tiêu** | Kiểm tra trang xác nhận đơn hàng |
| **Tiền điều kiện** | Checkout thành công |
| **Các bước thực hiện** | 1. Sau khi Confirm Order |
| | 2. Quan sát trang xác nhận |
| **Kết quả mong đợi** | Hiển thị Order ID, tổng tiền, thông tin giao hàng, thông báo "Your order has been placed!" |

---

## O-25: Thêm sản phẩm từ trang danh mục

| Trường | Nội dung |
|--------|----------|
| **ID** | O-25 |
| **Mục tiêu** | Kiểm tra Add to Cart từ trang danh mục (không cần vào chi tiết) |
| **Tiền điều kiện** | Ở trang danh mục có sản phẩm |
| **Các bước thực hiện** | 1. Mở storefront > Categories > chọn danh mục |
| | 2. Bấm "Add to Cart" trên sản phẩm trong danh sách |
| **Kết quả mong đợi** | Sản phẩm được thêm vào giỏ. Thông báo success hiển thị |

---

## O-26: Kiểm tra mini cart

| Trường | Nội dung |
|--------|----------|
| **ID** | O-26 |
| **Mục tiêu** | Kiểm tra mini cart ở header |
| **Tiền điều kiện** | Giỏ có sản phẩm |
| **Các bước thực hiện** | 1. Hover chuột vào cart icon ở header |
| **Kết quả mong đợi** | Hiển thị dropdown mini cart: tên sản phẩm, số lượng, tổng tiền, nút View Cart/Checkout |

---

## O-27: Checkout với ghi chú đơn hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | O-27 |
| **Mục tiêu** | Kiểm tra lưu comment khi checkout |
| **Tiền điều kiện** | Giỏ có sản phẩm, đang ở checkout |
| **Các bước thực hiện** | 1. Ở bước Confirm, nhập comment = "Giao giờ hành chính" vào ô Comment |
| | 2. Bấm Confirm Order |
| | 3. Vào admin xem chi tiết đơn hàng |
| **Kết quả mong đợi** | Ghi chú được lưu cùng đơn hàng. Admin thấy comment trong order detail |

---

## O-28: Kiểm tra breadcrumb checkout

| Trường | Nội dung |
|--------|----------|
| **ID** | O-28 |
| **Mục tiêu** | Kiểm tra breadcrumb trên trang checkout |
| **Tiền điều kiện** | Ở trang checkout |
| **Các bước thực hiện** | 1. Mở trang Checkout |
| | 2. Quan sát breadcrumb phía trên |
| **Kết quả mong đợi** | Breadcrumb hiển thị: Shopping Cart > Checkout |

---

## Bảng tổng hợp kết quả

| ID | Mục tiêu | Trạng thái | Pass/Fail | Ghi chú |
|----|----------|------------|-----------|---------|
| O-01 | Thêm 1 sản phẩm vào giỏ | Chưa chạy | | |
| O-02 | Thêm nhiều sản phẩm | Chưa chạy | | |
| O-03 | Cập nhật số lượng | Chưa chạy | | |
| O-04 | Số lượng = 0 | Chưa chạy | | |
| O-05 | Số lượng âm | Chưa chạy | | |
| O-06 | Số lượng vượt tồn kho | Chưa chạy | | |
| O-07 | Xóa sản phẩm khỏi giỏ | Chưa chạy | | |
| O-08 | Checkout giỏ rỗng | Chưa chạy | | |
| O-09 | Checkout customer đăng nhập | Chưa chạy | | |
| O-10 | Thiếu địa chỉ | Chưa chạy | | |
| O-11 | Không chọn payment | Chưa chạy | | |
| O-12 | Kiểm tra đơn trong admin | Chưa chạy | | |
| O-13 | Coupon hợp lệ | Chưa chạy | | |
| O-14 | Coupon không hợp lệ | Chưa chạy | | |
| O-15 | Thêm trùng sản phẩm | Chưa chạy | | |
| O-16 | Sản phẩm có option | Chưa chạy | | |
| O-17 | Guest checkout | Chưa chạy | | |
| O-18 | Chọn shipping method | Chưa chạy | | |
| O-19 | Tính thuế | Chưa chạy | | |
| O-20 | Giỏ hàng persist | Chưa chạy | | |
| O-21 | Đổi địa chỉ checkout | Chưa chạy | | |
| O-22 | Sản phẩm hết hàng | Chưa chạy | | |
| O-23 | Xem đơn đã đặt | Chưa chạy | | |
| O-24 | Order confirmation | Chưa chạy | | |
| O-25 | Add to Cart từ danh mục | Chưa chạy | | |
| O-26 | Mini cart | Chưa chạy | | |
| O-27 | Ghi chú đơn hàng | Chưa chạy | | |
| O-28 | Breadcrumb checkout | Chưa chạy | | |
