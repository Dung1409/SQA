# Test Case - Thành viên 1: Quản lý Sản phẩm & Danh mục (Admin Catalog)

**Module:** Product & Category Management
**Tổng số test case:** 35
**Tester:** Thành viên 1
**Môi trường:** OpenCart 4.1.0.3, Docker, Chrome/Edge

---

## Dữ liệu kiểm thử chuẩn

| Loại | Giá trị mẫu |
|------|-------------|
| Product Name | "Test Product Automation" |
| Model | "TEST-001" |
| Price | "100000" |
| Quantity | "50" |
| Category | "Laptops" (sample data) |
| Manufacturer | "Apple" (sample data) |
| SEO Keyword | "test-product-automation" |

---

## P-01: Thêm sản phẩm hợp lệ

| Trường | Nội dung |
|--------|----------|
| **ID** | P-01 |
| **Mục tiêu** | Kiểm tra thêm sản phẩm mới với dữ liệu hợp lệ |
| **Tiền điều kiện** | Admin đã đăng nhập. Có ít nhất 1 category trong hệ thống |
| **Các bước thực hiện** | 1. Vào Admin > Catalog > Products > bấm Add New (+) |
| | 2. Tab General: nhập Product Name = "Test Product Automation" |
| | 3. Tab Data: nhập Model = "TEST-001", Price = "100000", Quantity = "50" |
| | 4. Tab Links: chọn Category = "Laptops" |
| | 5. Đặt Status = Enabled |
| | 6. Bấm Save (disk icon) |
| **Kết quả mong đợi** | Thông báo "Success: You have modified products!" hiển thị. Sản phẩm mới xuất hiện trong danh sách Products |

---

## P-02: Bỏ trống tên sản phẩm

| Trường | Nội dung |
|--------|----------|
| **ID** | P-02 |
| **Mục tiêu** | Kiểm tra validate trường Product Name bắt buộc |
| **Tiền điều kiện** | Admin ở form Add Product |
| **Các bước thực hiện** | 1. Vào Admin > Catalog > Products > Add New |
| | 2. Để trống Product Name |
| | 3. Nhập Model = "TEST-001", Price = "100000", Quantity = "50" |
| | 4. Bấm Save |
| **Kết quả mong đợi** | Thông báo lỗi "Warning: Product Name must be greater than 1 and less than 255 characters!" hiển thị. Sản phẩm không được lưu |

---

## P-03: Bỏ trống model

| Trường | Nội dung |
|--------|----------|
| **ID** | P-03 |
| **Mục tiêu** | Kiểm tra validate trường Model bắt buộc |
| **Tiền điều kiện** | Admin ở form Add Product |
| **Các bước thực hiện** | 1. Vào Admin > Catalog > Products > Add New |
| | 2. Nhập Product Name = "Test Product" |
| | 3. Tab Data: để trống Model |
| | 4. Nhập Price = "100000" |
| | 5. Bấm Save |
| **Kết quả mong đợi** | Thông báo lỗi "Warning: Model must be greater than 1 and less than 64 characters!" hiển thị |

---

## P-04: Nhập giá âm

| Trường | Nội dung |
|--------|----------|
| **ID** | P-04 |
| **Mục tiêu** | Kiểm tra validate giá không được âm |
| **Tiền điều kiện** | Admin ở form Add Product |
| **Các bước thực hiện** | 1. Vào Admin > Catalog > Products > Add New |
| | 2. Nhập Product Name = "Test Negative Price", Model = "NEG-001" |
| | 3. Tab Data: nhập Price = "-100" |
| | 4. Bấm Save |
| **Kết quả mong đợi** | Hệ thống không cho lưu hoặc cảnh báo dữ liệu không hợp lệ |

---

## P-05: Nhập số lượng âm

| Trường | Nội dung |
|--------|----------|
| **ID** | P-05 |
| **Mục tiêu** | Kiểm tra validate số lượng tồn kho không được âm |
| **Tiền điều kiện** | Admin ở form Add Product |
| **Các bước thực hiện** | 1. Vào Admin > Catalog > Products > Add New |
| | 2. Nhập Product Name = "Test Negative Qty", Model = "NEG-QTY" |
| | 3. Tab Data: nhập Quantity = "-5" |
| | 4. Bấm Save |
| **Kết quả mong đợi** | Hệ thống không cho lưu hoặc xử lý theo quy định. Ghi nhận nếu vẫn lưu được |

---

## P-06: Upload ảnh sản phẩm

| Trường | Nội dung |
|--------|----------|
| **ID** | P-06 |
| **Mục tiêu** | Kiểm tra upload ảnh sản phẩm thành công |
| **Tiền điều kiện** | Có file ảnh hợp lệ (jpg/png, < 300KB) |
| **Các bước thực hiện** | 1. Ở form Add/Edit Product |
| | 2. Tab General: bấm Edit ở trường Image |
| | 3. Image Manager mở ra, upload ảnh mới |
| | 4. Chọn ảnh vừa upload |
| | 5. Bấm Save |
| **Kết quả mong đợi** | Ảnh được lưu. Xem lại form Edit thấy ảnh hiển thị. Kiểm tra storefront sản phẩm có ảnh |

---

## P-07: Gán sản phẩm vào danh mục

| Trường | Nội dung |
|--------|----------|
| **ID** | P-07 |
| **Mục tiêu** | Kiểm tra gán sản phẩm vào category và hiển thị trên storefront |
| **Tiền điều kiện** | Có category mẫu "Laptops". Có sản phẩm đã tạo |
| **Các bước thực hiện** | 1. Mở Edit sản phẩm |
| | 2. Tab Links: chọn Category = "Laptops" |
| | 3. Bấm Save |
| | 4. Mở storefront > Categories > Laptops |
| **Kết quả mong đợi** | Sản phẩm hiển thị trong danh mục Laptops trên storefront |

---

## P-08: Tìm kiếm sản phẩm theo tên

| Trường | Nội dung |
|--------|----------|
| **ID** | P-08 |
| **Mục tiêu** | Kiểm tra filter tìm kiếm theo Product Name |
| **Tiền điều kiện** | Có ít nhất 2 sản phẩm với tên khác nhau |
| **Các bước thực hiện** | 1. Vào Admin > Catalog > Products |
| | 2. Nhập "Test Product Automation" vào filter Product Name |
| | 3. Bấm Filter |
| **Kết quả mong đợi** | Danh sách chỉ hiển thị sản phẩm có tên chứa chuỗi tìm kiếm |

---

## P-09: Sửa sản phẩm

| Trường | Nội dung |
|--------|----------|
| **ID** | P-09 |
| **Mục tiêu** | Kiểm tra chỉnh sửa thông tin sản phẩm |
| **Tiền điều kiện** | Có sản phẩm "Test Product Automation" đã tạo |
| **Các bước thực hiện** | 1. Vào Admin > Catalog > Products |
| | 2. Bấm Edit (bút chì) sản phẩm |
| | 3. Thay đổi Price = "200000", Quantity = "100" |
| | 4. Bấm Save |
| **Kết quả mong đợi** | Thông báo "Success". Mở lại sản phẩm thấy Price = 200000, Quantity = 100 |

---

## P-10: Xóa sản phẩm

| Trường | Nội dung |
|--------|----------|
| **ID** | P-10 |
| **Mục tiêu** | Kiểm tra xóa sản phẩm |
| **Tiền điều kiện** | Có sản phẩm test cần xóa |
| **Các bước thực hiện** | 1. Vào Admin > Catalog > Products |
| | 2. Chọn sản phẩm (tick checkbox) |
| | 3. Bấm Delete (thùng rác icon) |
| | 4. Xác nhận dialog "Are you sure?" |
| **Kết quả mong đợi** | Thông báo "Success". Sản phẩm biến mất khỏi danh sách |

---

## P-11: Sản phẩm Disabled

| Trường | Nội dung |
|--------|----------|
| **ID** | P-11 |
| **Mục tiêu** | Kiểm tra sản phẩm Disabled không hiển thị trên storefront |
| **Tiền điều kiện** | Có sản phẩm đang Enabled |
| **Các bước thực hiện** | 1. Mở Edit sản phẩm |
| | 2. Tab Data: đổi Status = Disabled |
| | 3. Bấm Save |
| | 4. Mở storefront, tìm sản phẩm theo tên |
| **Kết quả mong đợi** | Sản phẩm không hiển thị trên storefront cho khách hàng |

---

## P-12: Tên sản phẩm rất dài

| Trường | Nội dung |
|--------|----------|
| **ID** | P-12 |
| **Mục tiêu** | Kiểm tra giới hạn độ dài Product Name |
| **Tiền điều kiện** | Admin ở form Add Product |
| **Các bước thực hiện** | 1. Nhập Product Name = chuỗi 256 ký tự "A" |
| | 2. Nhập các trường khác hợp lệ |
| | 3. Bấm Save |
| **Kết quả mong đợi** | Hệ thống báo lỗi hoặc cắt ngắn. Nếu lỗi phải thông báo rõ ràng |

---

## P-13: Thêm danh mục mới hợp lệ

| Trường | Nội dung |
|--------|----------|
| **ID** | P-13 |
| **Mục tiêu** | Kiểm tra thêm category mới |
| **Tiền điều kiện** | Admin ở Catalog > Categories |
| **Các bước thực hiện** | 1. Bấm Add New (+) |
| | 2. Tab General: nhập Category Name = "Test Category" |
| | 3. Nhập Meta Tag Title = "Test Category" |
| | 4. Tab Data: đặt Status = Enabled |
| | 5. Bấm Save |
| **Kết quả mong đợi** | Thông báo "Success". Danh mục mới xuất hiện trong danh sách |

---

## P-14: Bỏ trống tên danh mục

| Trường | Nội dung |
|--------|----------|
| **ID** | P-14 |
| **Mục tiêu** | Kiểm tra validate Category Name bắt buộc |
| **Tiền điều kiện** | Admin ở form Add Category |
| **Các bước thực hiện** | 1. Vào Catalog > Categories > Add New |
| | 2. Để trống Category Name |
| | 3. Nhập Meta Tag Title = "Test" |
| | 4. Bấm Save |
| **Kết quả mong đợi** | Thông báo lỗi "Warning: Category Name must be between 1 and 255 characters!" |

---

## P-15: Sửa danh mục

| Trường | Nội dung |
|--------|----------|
| **ID** | P-15 |
| **Mục tiêu** | Kiểm tra chỉnh sửa category |
| **Tiền điều kiện** | Có category "Test Category" đã tạo |
| **Các bước thực hiện** | 1. Vào Catalog > Categories |
| | 2. Bấm Edit category "Test Category" |
| | 3. Đổi tên = "Test Category Updated", mô tả mới |
| | 4. Bấm Save |
| **Kết quả mong đợi** | Thông báo "Success". Tên category được cập nhật trong danh sách |

---

## P-16: Xóa danh mục có sản phẩm

| Trường | Nội dung |
|--------|----------|
| **ID** | P-16 |
| **Mục tiêu** | Kiểm tra xóa category đang chứa sản phẩm |
| **Tiền điều kiện** | Có category chứa ít nhất 1 sản phẩm |
| **Các bước thực hiện** | 1. Vào Catalog > Categories |
| | 2. Chọn category có sản phẩm |
| | 3. Bấm Delete, xác nhận |
| **Kết quả mong đợi** | Hệ thống cảnh báo hoặc xử lý liên kết sản phẩm trước khi xóa |

---

## P-17: Xóa danh mục trống

| Trường | Nội dung |
|--------|----------|
| **ID** | P-17 |
| **Mục tiêu** | Kiểm tra xóa category không chứa sản phẩm |
| **Tiền điều kiện** | Có category trống (không chứa sản phẩm) |
| **Các bước thực hiện** | 1. Vào Catalog > Categories |
| | 2. Chọn category trống |
| | 3. Bấm Delete, xác nhận |
| **Kết quả mong đợi** | Thông báo "Success". Category bị xóa khỏi danh sách |

---

## P-18: Gán sản phẩm vào 2 danh mục

| Trường | Nội dung |
|--------|----------|
| **ID** | P-18 |
| **Mục tiêu** | Kiểm tra sản phẩm hiển thị ở nhiều category |
| **Tiền điều kiện** | Có 2 category: "Laptops" và "Components". Có sản phẩm |
| **Các bước thực hiện** | 1. Mở Edit sản phẩm |
| | 2. Tab Links: chọn cả "Laptops" và "Components" |
| | 3. Bấm Save |
| | 4. Kiểm tra storefront > Laptops và Components |
| **Kết quả mong đợi** | Sản phẩm hiển thị ở cả 2 danh mục trên storefront |

---

## P-19: Thêm sản phẩm với tùy chọn

| Trường | Nội dung |
|--------|----------|
| **ID** | P-19 |
| **Mục tiêu** | Kiểm tra sản phẩm có option (size, color) |
| **Tiền điều kiện** | Có option mẫu đã tạo (Catalog > Options) |
| **Các bước thực hiện** | 1. Mở Edit sản phẩm |
| | 2. Tab Option: thêm option "Color" với giá trị Red, Blue |
| | 3. Đặt giá cộng thêm cho mỗi giá trị |
| | 4. Bấm Save |
| | 5. Kiểm tra storefront |
| **Kết quả mong đợi** | Sản phẩm hiển thị dropdown/radio cho option Color trên storefront |

---

## P-20: Sản phẩm với giá khuyến mãi

| Trường | Nội dung |
|--------|----------|
| **ID** | P-20 |
| **Mục tiêu** | Kiểm tra special price (giá khuyến mãi) |
| **Tiền điều kiện** | Có sản phẩm với Price = 100000 |
| **Các bước thực hiện** | 1. Mở Edit sản phẩm |
| | 2. Tab Data: thêm Special Price = "80000" |
| | 3. Đặt ngày bắt đầu/kết thúc |
| | 4. Bấm Save |
| | 5. Kiểm tra storefront |
| **Kết quả mong đợi** | Storefront hiển thị giá cũ "100,000" gạch ngang và giá khuyến mãi "80,000" |

---

## P-21: SEO URL trùng

| Trường | Nội dung |
|--------|----------|
| **ID** | P-21 |
| **Mục tiêu** | Kiểm tra validate SEO URL không được trùng |
| **Tiền điều kiện** | Có sản phẩm với SEO Keyword = "test-product" |
| **Các bước thực hiện** | 1. Tạo sản phẩm mới |
| | 2. Tab SEO: nhập SEO Keyword = "test-product" (trùng với sản phẩm cũ) |
| | 3. Bấm Save |
| **Kết quả mong đợi** | Hệ thống báo lỗi SEO URL trùng hoặc tự động tạo URL mới |

---

## P-22: Upload ảnh sai định dạng

| Trường | Nội dung |
|--------|----------|
| **ID** | P-22 |
| **Mục tiêu** | Kiểm tra upload file không phải ảnh |
| **Tiền điều kiện** | Có file .txt hoặc .pdf |
| **Các bước thực hiện** | 1. Ở form Add Product |
| | 2. Tab General: bấm Edit Image |
| | 3. Image Manager: upload file test.txt |
| **Kết quả mong đợi** | Hệ thống từ chối file và thông báo định dạng không hỗ trợ |

---

## P-23: Thêm nhiều ảnh cho sản phẩm

| Trường | Nội dung |
|--------|----------|
| **ID** | P-23 |
| **Mục tiêu** | Kiểm tra upload nhiều ảnh (image gallery) |
| **Tiền điều kiện** | Có 3 file ảnh hợp lệ |
| **Các bước thực hiện** | 1. Mở Edit sản phẩm |
| | 2. Tab Images: bấm Add Image |
| | 3. Upload và chọn 3 ảnh |
| | 4. Bấm Save |
| | 5. Kiểm tra storefront |
| **Kết quả mong đợi** | Tất cả ảnh được lưu. Storefront hiển thị gallery ảnh |

---

## P-24: Tìm kiếm sản phẩm theo model

| Trường | Nội dung |
|--------|----------|
| **ID** | P-24 |
| **Mục tiêu** | Kiểm tra filter theo Model |
| **Tiền điều kiện** | Có sản phẩm với Model = "TEST-001" |
| **Các bước thực hiện** | 1. Vào Catalog > Products |
| | 2. Nhập "TEST-001" vào filter Model |
| | 3. Bấm Filter |
| **Kết quả mong đợi** | Danh sách chỉ hiển thị sản phẩm có model "TEST-001" |

---

## P-25: Lọc sản phẩm theo trạng thái

| Trường | Nội dung |
|--------|----------|
| **ID** | P-25 |
| **Mục tiêu** | Kiểm tra filter theo Status |
| **Tiền điều kiện** | Có sản phẩm Enabled và Disabled |
| **Các bước thực hiện** | 1. Vào Catalog > Products |
| | 2. Chọn filter Status = "Disabled" |
| | 3. Bấm Filter |
| **Kết quả mong đợi** | Danh sách chỉ hiển thị sản phẩm Disabled |

---

## P-26: Lọc sản phẩm theo giá

| Trường | Nội dung |
|--------|----------|
| **ID** | P-26 |
| **Mục tiêu** | Kiểm tra filter theo khoảng giá |
| **Tiền điều kiện** | Có sản phẩm với giá khác nhau (50000, 100000, 200000) |
| **Các bước thực hiện** | 1. Vào Catalog > Products |
| | 2. Nhập Price Min = "80000", Price Max = "150000" |
| | 3. Bấm Filter |
| **Kết quả mong đợi** | Chỉ hiển thị sản phẩm có giá trong khoảng 80000 - 150000 |

---

## P-27: Copy sản phẩm

| Trường | Nội dung |
|--------|----------|
| **ID** | P-27 |
| **Mục tiêu** | Kiểm tra copy/duplicate sản phẩm |
| **Tiền điều kiện** | Có sản phẩm "Test Product Automation" |
| **Các bước thực hiện** | 1. Vào Catalog > Products |
| | 2. Chọn sản phẩm, bấm Copy |
| **Kết quả mong đợi** | Sản phẩm mới được tạo với thông tin tương tự, trạng thái Disabled, có thể chỉnh sửa và lưu riêng |

---

## P-28: Sản phẩm hết hàng

| Trường | Nội dung |
|--------|----------|
| **ID** | P-28 |
| **Mục tiêu** | Kiểm tra hiển thị khi sản phẩm hết hàng |
| **Tiền điều kiện** | Sản phẩm có Quantity = 0 |
| **Các bước thực hiện** | 1. Mở Edit sản phẩm, đặt Quantity = 0, Save |
| | 2. Kiểm tra storefront sản phẩm đó |
| **Kết quả mong đợi** | Sản phẩm hiển thị "Out of Stock" hoặc ẩn tùy cấu hình Out of Stock |

---

## P-29: Thêm sản phẩm với nhà sản xuất

| Trường | Nội dung |
|--------|----------|
| **ID** | P-29 |
| **Mục tiêu** | Kiểm tra gán manufacturer cho sản phẩm |
| **Tiền điều kiện** | Có manufacturer "Apple" trong hệ thống |
| **Các bước thực hiện** | 1. Mở Edit sản phẩm |
| | 2. Tab Links: chọn Manufacturer = "Apple" |
| | 3. Bấm Save |
| | 4. Kiểm tra storefront sản phẩm |
| **Kết quả mong đợi** | Sản phẩm liên kết đúng với manufacturer. Storefront hiển thị thương hiệu |

---

## P-30: Kiểm tra phân trang danh sách

| Trường | Nội dung |
|--------|----------|
| **ID** | P-30 |
| **Mục tiêu** | Kiểm tra phân trang khi có nhiều sản phẩm |
| **Tiền điều kiện** | Có hơn 20 sản phẩm trong hệ thống |
| **Các bước thực hiện** | 1. Vào Catalog > Products |
| | 2. Quan sát phân trang phía dưới danh sách |
| | 3. Bấm trang 2 |
| **Kết quả mong đợi** | Phân trang hoạt động đúng. Hiển thị đúng số lượng mỗi trang (mặc định 20). Chuyển trang thành công |

---

## P-31: Sắp xếp sản phẩm theo tên

| Trường | Nội dung |
|--------|----------|
| **ID** | P-31 |
| **Mục tiêu** | Kiểm tra sort danh sách sản phẩm |
| **Tiền điều kiện** | Có nhiều sản phẩm với tên khác nhau |
| **Các bước thực hiện** | 1. Vào Catalog > Products |
| | 2. Bấm cột "Product Name" |
| **Kết quả mong đợi** | Danh sách sắp xếp theo thứ tự A-Z. Bấm lại thì Z-A |

---

## P-32: Sửa category cho sản phẩm

| Trường | Nội dung |
|--------|----------|
| **ID** | P-32 |
| **Mục tiêu** | Kiểm tra thay đổi category của sản phẩm |
| **Tiền điều kiện** | Sản phẩm đang gán category "Laptops" |
| **Các bước thực hiện** | 1. Mở Edit sản phẩm |
| | 2. Tab Links: bỏ chọn "Laptops", chọn "Components" |
| | 3. Bấm Save |
| | 4. Kiểm tra storefront: Laptops và Components |
| **Kết quả mong đợi** | Sản phẩm hiển thị ở "Components", không còn ở "Laptops" |

---

## P-33: Nhập giá = 0

| Trường | Nội dung |
|--------|----------|
| **ID** | P-33 |
| **Mục tiêu** | Kiểm tra sản phẩm miễn phí (giá = 0) |
| **Tiền điều kiện** | Admin ở form Add Product |
| **Các bước thực hiện** | 1. Nhập Product Name = "Free Product", Model = "FREE-001" |
| | 2. Tab Data: nhập Price = "0" |
| | 3. Bấm Save |
| **Kết quả mong đợi** | Hệ thống cho lưu (sản phẩm miễn phí) hoặc cảnh báo tùy nghiệp vụ |

---

## P-34: Nhập số thập phân cho giá

| Trường | Nội dung |
|--------|----------|
| **ID** | P-34 |
| **Mục tiêu** | Kiểm tra giá thập phân |
| **Tiền điều kiện** | Admin ở form Add Product |
| **Các bước thực hiện** | 1. Nhập Product Name = "Decimal Price", Model = "DEC-001" |
| | 2. Tab Data: nhập Price = "199000.50" |
| | 3. Bấm Save |
| | 4. Kiểm tra lại giá trong Edit và storefront |
| **Kết quả mong đợi** | Giá được lưu và hiển thị đúng định dạng |

---

## P-35: Kiểm tra breadcrumb admin

| Trường | Nội dung |
|--------|----------|
| **ID** | P-35 |
| **Mục tiêu** | Kiểm tra breadcrumb navigation |
| **Tiền điều kiện** | Ở trang Add Product |
| **Các bước thực hiện** | 1. Vào Catalog > Products > Add New |
| | 2. Quan sát breadcrumb phía trên |
| **Kết quả mong đợi** | Breadcrumb hiển thị: Dashboard > Catalog > Products > Add Product |

---

## Bảng tổng hợp kết quả

| ID | Mục tiêu | Trạng thái | Pass/Fail | Ghi chú |
|----|----------|------------|-----------|---------|
| P-01 | Thêm sản phẩm hợp lệ | Chưa chạy | | |
| P-02 | Bỏ trống tên sản phẩm | Chưa chạy | | |
| P-03 | Bỏ trống model | Chưa chạy | | |
| P-04 | Nhập giá âm | Chưa chạy | | |
| P-05 | Nhập số lượng âm | Chưa chạy | | |
| P-06 | Upload ảnh sản phẩm | Chưa chạy | | |
| P-07 | Gán sản phẩm vào danh mục | Chưa chạy | | |
| P-08 | Tìm kiếm theo tên | Chưa chạy | | |
| P-09 | Sửa sản phẩm | Chưa chạy | | |
| P-10 | Xóa sản phẩm | Chưa chạy | | |
| P-11 | Sản phẩm Disabled | Chưa chạy | | |
| P-12 | Tên sản phẩm rất dài | Chưa chạy | | |
| P-13 | Thêm danh mục hợp lệ | Chưa chạy | | |
| P-14 | Bỏ trống tên danh mục | Chưa chạy | | |
| P-15 | Sửa danh mục | Chưa chạy | | |
| P-16 | Xóa danh mục có sản phẩm | Chưa chạy | | |
| P-17 | Xóa danh mục trống | Chưa chạy | | |
| P-18 | Gán sản phẩm vào 2 danh mục | Chưa chạy | | |
| P-19 | Sản phẩm với tùy chọn | Chưa chạy | | |
| P-20 | Giá khuyến mãi | Chưa chạy | | |
| P-21 | SEO URL trùng | Chưa chạy | | |
| P-22 | Upload ảnh sai định dạng | Chưa chạy | | |
| P-23 | Nhiều ảnh cho sản phẩm | Chưa chạy | | |
| P-24 | Tìm kiếm theo model | Chưa chạy | | |
| P-25 | Lọc theo trạng thái | Chưa chạy | | |
| P-26 | Lọc theo giá | Chưa chạy | | |
| P-27 | Copy sản phẩm | Chưa chạy | | |
| P-28 | Sản phẩm hết hàng | Chưa chạy | | |
| P-29 | Gán manufacturer | Chưa chạy | | |
| P-30 | Phân trang | Chưa chạy | | |
| P-31 | Sắp xếp theo tên | Chưa chạy | | |
| P-32 | Sửa category | Chưa chạy | | |
| P-33 | Giá = 0 | Chưa chạy | | |
| P-34 | Giá thập phân | Chưa chạy | | |
| P-35 | Breadcrumb | Chưa chạy | | |
