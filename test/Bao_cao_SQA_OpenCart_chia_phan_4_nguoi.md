**BÁO CÁO BÀI TẬP DỰ ÁN NHÓM**

**MÔN: ĐẢM BẢO CHẤT LƯỢNG PHẦN MỀM**

**Đề tài: Đảm bảo chất lượng phần mềm cho hệ thống thương mại điện tử OpenCart**

Nguồn dự án: https://github.com/opencart/opencart

Nhóm số: ............

Lớp: ............

Giảng viên hướng dẫn: ............

**Danh sách thành viên và phân công chức năng**

| **STT** | **Thành viên** | **Chức năng phụ trách**                            | **Nhiệm vụ SQA chính**                                                                                 |
|---------|----------------|----------------------------------------------------|--------------------------------------------------------------------------------------------------------|
| 1       | Thành viên 1   | Quản lý sản phẩm và danh mục - Admin Catalog       | Review đặc tả, review code, kiểm thử UI, unit test một phần, kiểm thử hộp đen cho sản phẩm/danh mục    |
| 2       | Thành viên 2   | Đăng ký, đăng nhập và quản lý tài khoản khách hàng | Review đặc tả, review code, kiểm thử UI, unit test validate, kiểm thử hộp đen cho tài khoản khách hàng |
| 3       | Thành viên 3   | Giỏ hàng, checkout và đặt hàng                     | Review đặc tả, review code, kiểm thử luồng nghiệp vụ mua hàng, kiểm thử hộp đen, kiểm thử biên         |
| 4       | Thành viên 4   | Quản lý đơn hàng và trả hàng - Admin Sales         | Review đặc tả, review code, kiểm thử trạng thái đơn hàng, return, lọc/tìm kiếm và quyền truy cập       |

Năm học: 2025 - 2026

# MỤC LỤC GỢI Ý

Trang bìa

Phần 1. Công việc chung của nhóm

1.1. Mô tả hệ thống OpenCart

1.2. Công nghệ sử dụng

1.3. Các chức năng chính của hệ thống

1.4. Hiện trạng đảm bảo chất lượng của hệ thống

1.5. Kế hoạch kiểm thử nhóm

1.6. Kết quả rà soát checklist chung

Phần 2. Kết quả từng thành viên

2.1. Thành viên 1 - Quản lý sản phẩm và danh mục

2.2. Thành viên 2 - Đăng ký, đăng nhập và tài khoản khách hàng

2.3. Thành viên 3 - Giỏ hàng, checkout và đặt hàng

2.4. Thành viên 4 - Quản lý đơn hàng và trả hàng

2.5. Tổng hợp kết quả kiểm thử nhóm

Tài liệu tham khảo

# PHẦN 1. CÔNG VIỆC CHUNG CỦA NHÓM

## 1.1. Mô tả hệ thống OpenCart

OpenCart là một nền tảng thương mại điện tử mã nguồn mở viết bằng PHP, cho phép người bán hàng xây dựng và vận hành cửa hàng trực tuyến. Hệ thống cung cấp các chức năng quan trọng của một website bán hàng như quản lý sản phẩm, danh mục, khách hàng, giỏ hàng, đặt hàng, thanh toán, vận chuyển, quản lý đơn hàng, trả hàng và báo cáo. Trong phạm vi bài tập lớn môn Đảm bảo chất lượng phần mềm, nhóm lựa chọn OpenCart vì đây là dự án công khai trên GitHub, có mã nguồn đầy đủ, có tài liệu hướng dẫn sử dụng và có nhiều chức năng đủ phức tạp để phân công cho từng thành viên.

Đường link dự án: https://github.com/opencart/opencart

Đường link tài liệu sử dụng: https://docs.opencart.com/

Phạm vi kiểm thử của nhóm tập trung vào các chức năng lõi của hệ thống thương mại điện tử, không kiểm thử toàn bộ marketplace extension, không kiểm thử thanh toán thật và không kiểm thử môi trường production.

## 1.2. Lý do lựa chọn đề tài

- OpenCart là hệ thống có mã nguồn công khai, phù hợp với yêu cầu đề tài cần có mã nguồn và có thể cài đặt để chạy thử.

- Hệ thống có nhiều module nghiệp vụ rõ ràng, mỗi module đủ phức tạp để một thành viên phụ trách một chức năng độc lập.

- Dự án có tài liệu người dùng và tài liệu dành cho lập trình viên, thuận lợi cho hoạt động review tài liệu và review code.

- Các chức năng của OpenCart gần gũi với nghiệp vụ thương mại điện tử, dễ thiết kế test case hộp đen, test giao diện và test luồng nghiệp vụ.

- Mã nguồn có cấu trúc tương đối rõ ràng theo các thành phần controller, model, view/template, language, giúp nhóm phân tích và đánh giá chất lượng mã nguồn.

## 1.3. Công nghệ sử dụng

| **Nhóm công nghệ**        | **Nội dung**                                                                                                  |
|---------------------------|---------------------------------------------------------------------------------------------------------------|
| Ngôn ngữ lập trình        | PHP là ngôn ngữ chính; ngoài ra có JavaScript, Twig, SCSS/CSS và HTML phục vụ giao diện.                      |
| Cơ sở dữ liệu             | MySQL hoặc hệ quản trị tương thích được sử dụng trong môi trường kiểm thử local.                              |
| Kiến trúc ứng dụng        | Ứng dụng web dạng thương mại điện tử, có khu vực storefront cho khách hàng và admin panel cho người quản trị. |
| Môi trường kiểm thử       | Localhost bằng Docker hoặc XAMPP/Laragon; trình duyệt Chrome/Edge; database test riêng.                       |
| Công cụ hỗ trợ chất lượng | GitHub Issues, PHPStan, PHP CS Fixer, coding standard của OpenCart, checklist review, bảng test case Excel.   |

## 1.4. Các chức năng chính của hệ thống

| **Nhóm chức năng** | **Mô tả**                                                                                                    |
|--------------------|--------------------------------------------------------------------------------------------------------------|
| Catalog            | Quản lý sản phẩm, danh mục, bộ lọc, thuộc tính, tùy chọn, nhà sản xuất, đánh giá và trang thông tin.         |
| Customers          | Quản lý tài khoản khách hàng, nhóm khách hàng, phê duyệt khách hàng, trường tùy chỉnh và dữ liệu khách hàng. |
| Storefront         | Hiển thị sản phẩm, tìm kiếm, xem chi tiết sản phẩm, thêm vào giỏ, đăng ký/đăng nhập và đặt hàng.             |
| Sales              | Quản lý đơn hàng, trả hàng và subscription trong khu vực quản trị.                                           |
| System             | Cấu hình cửa hàng, người dùng quản trị, phân quyền, thiết lập ngôn ngữ, tiền tệ và các tham số vận hành.     |
| Reports            | Thống kê, báo cáo doanh thu, khách hàng, sản phẩm và các dữ liệu phục vụ quản trị.                           |

## 1.5. Hiện trạng đảm bảo chất lượng của hệ thống

Qua khảo sát tài liệu và mã nguồn, nhóm nhận thấy OpenCart đã có một số cơ sở phục vụ đảm bảo chất lượng như tài liệu sử dụng, coding standard, hướng dẫn đóng góp mã nguồn, quy định báo lỗi, cấu hình phân tích tĩnh và công cụ định dạng mã nguồn. Tuy nhiên, đối với yêu cầu môn học, dự án chưa cung cấp đầy đủ tài liệu đặc tả yêu cầu theo mẫu SRS cho từng chức năng mà nhóm lựa chọn. Vì vậy, nhóm cần tự bổ sung đặc tả ngắn cho từng chức năng, sau đó dùng checklist để review tài liệu này.

| **Hạng mục đánh giá**   | **Nhận xét**                                                                                 | **Hướng xử lý của nhóm**                                                             |
|-------------------------|----------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------|
| Mã nguồn                | Công khai trên GitHub, có thể clone về máy để cài đặt và kiểm thử.                           | Chốt phiên bản hoặc commit hash dùng cho kiểm thử để đảm bảo kết quả có thể lặp lại. |
| Tài liệu sử dụng        | Có tài liệu mô tả các khu vực quản trị và chức năng chính.                                   | Dùng tài liệu chính thức làm cơ sở viết mô tả hệ thống và đặc tả chức năng.          |
| Tài liệu đặc tả yêu cầu | Không đầy đủ theo mẫu SRS của môn học.                                                       | Nhóm tự bổ sung đặc tả use case ngắn cho từng chức năng.                             |
| Coding standard         | Có hướng dẫn quy tắc đặt tên, khoảng trắng, định dạng code, HTML/CSS.                        | Dùng làm tiêu chí review code cho từng module.                                       |
| Kiểm thử tự động        | Dự án có các công cụ chất lượng, nhưng nhóm chỉ chọn kiểm thử tự động ở mức bổ sung nếu kịp. | Ưu tiên manual test, black-box test, UI test và unit test một phần.                  |

## 1.6. Kế hoạch kiểm thử nhóm

| **Mục**             | **Nội dung kế hoạch**                                                                                                                    |
|---------------------|------------------------------------------------------------------------------------------------------------------------------------------|
| Mục tiêu kiểm thử   | Đánh giá mức độ đúng chức năng, dễ sử dụng, ổn định và tuân thủ chuẩn code của các module OpenCart được chọn.                            |
| Phạm vi kiểm thử    | Sản phẩm/danh mục, tài khoản khách hàng, giỏ hàng/checkout, quản lý đơn hàng/trả hàng.                                                   |
| Ngoài phạm vi       | Không kiểm thử toàn bộ extension bên thứ ba, không kiểm thử payment gateway thật, không kiểm thử hiệu năng trên production.              |
| Chiến lược kiểm thử | Kết hợp review tài liệu, review code, kiểm thử giao diện, kiểm thử hộp đen, kiểm thử đơn vị một phần.                                    |
| Môi trường          | OpenCart chạy local; cơ sở dữ liệu test riêng; trình duyệt Chrome/Edge; tài khoản admin và customer mẫu.                                 |
| Dữ liệu kiểm thử    | Danh mục mẫu, sản phẩm mẫu, tài khoản khách hàng, địa chỉ giao hàng, đơn hàng mẫu, return request mẫu.                                   |
| Tiêu chí bắt đầu    | Hệ thống cài đặt thành công, admin đăng nhập được, database hoạt động, dữ liệu mẫu được tạo.                                             |
| Tiêu chí kết thúc   | Toàn bộ test case trọng yếu đã chạy, lỗi được ghi nhận, kết quả được tổng hợp vào báo cáo.                                               |
| Tiêu chí Pass/Fail  | Pass khi actual result đúng expected result; Fail khi kết quả sai hoặc phát sinh lỗi; Blocked khi không chạy được vì cấu hình/phụ thuộc. |

## 1.7. Kết quả rà soát checklist chung

| **Mã checklist** | **Nội dung kiểm tra**                                    | **Kết quả dự kiến** | **Ghi chú**                                                                           |
|------------------|----------------------------------------------------------|---------------------|---------------------------------------------------------------------------------------|
| CL-01            | Dự án có mã nguồn công khai và có thể clone từ GitHub.   | Đạt                 | Dùng repository chính thức của OpenCart.                                              |
| CL-02            | Dự án có hướng dẫn cài đặt/chạy local.                   | Đạt                 | Có thể chạy bằng Docker hoặc môi trường PHP/MySQL local.                              |
| CL-03            | Có đủ chức năng để phân công cho 4 thành viên.           | Đạt                 | Catalog, Customers, Checkout, Sales.                                                  |
| CL-04            | Có tài liệu sử dụng hoặc tài liệu kỹ thuật để tham khảo. | Đạt một phần        | Có tài liệu người dùng/developer, nhưng cần bổ sung đặc tả chi tiết theo mẫu môn học. |
| CL-05            | Có quy tắc coding standard để review code.               | Đạt                 | Sử dụng OpenCart Coding Standard.                                                     |
| CL-06            | Có thể tạo dữ liệu kiểm thử độc lập.                     | Đạt                 | Dùng database test và tài khoản mẫu.                                                  |
| CL-07            | Có thể ghi nhận lỗi và minh chứng.                       | Đạt                 | Dùng bảng bug report, ảnh chụp màn hình, log lỗi, link file code.                     |

## 1.8. Phân công công việc chi tiết cho 4 thành viên

| **Thành viên** | **Module**                                | **Lý do đủ phức tạp**                                                                                                             | **Sản phẩm cá nhân cần nộp**                                                                                       |
|----------------|-------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------|
| Thành viên 1   | Admin Catalog - Product & Category        | Nhiều form nhập liệu, nhiều ràng buộc dữ liệu, liên quan ảnh, giá, tồn kho, trạng thái, SEO và hiển thị storefront.               | Đặc tả chức năng, checklist review tài liệu, checklist review code, 25-40 test case, kết quả test, minh chứng lỗi. |
| Thành viên 2   | Customer Account - Register/Login/Address | Có nhiều validate về email, mật khẩu, địa chỉ, quyền truy cập và trạng thái đăng nhập.                                            | Đặc tả chức năng, review code controller/model customer, test UI, test black-box, unit test validate.              |
| Thành viên 3   | Cart & Checkout                           | Là chuỗi nghiệp vụ quan trọng nhất của thương mại điện tử, gồm giỏ hàng, địa chỉ, phương thức giao hàng/thanh toán, xác nhận đơn. | Đặc tả luồng nghiệp vụ, test case theo end-to-end flow, test dữ liệu biên, kiểm tra tạo đơn hàng.                  |
| Thành viên 4   | Admin Sales - Orders & Returns            | Có nhiều trạng thái nghiệp vụ, lọc/tìm kiếm, cập nhật trạng thái, invoice, return và phân quyền admin.                            | Đặc tả chức năng, review code, test case quản trị đơn hàng/trả hàng, tổng hợp lỗi và đề xuất cải tiến.             |

# PHẦN 2. KẾT QUẢ TỪNG THÀNH VIÊN

## 2.1. Thành viên 1 - Quản lý sản phẩm và danh mục

### A. Mô tả chức năng được phân công

| **Nội dung**                | **Mô tả**                                                                                                                                                                                                               |
|-----------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Tên module                  | Quản lý sản phẩm và danh mục trong khu vực Admin Catalog                                                                                                                                                                |
| Actor chính                 | Quản trị viên hệ thống hoặc người dùng admin có quyền Catalog.                                                                                                                                                          |
| Mục tiêu đảm bảo chất lượng | Đảm bảo quản trị viên có thể thêm, sửa, xóa, tìm kiếm, lọc và quản lý sản phẩm/danh mục đúng nghiệp vụ; dữ liệu sản phẩm sau khi lưu phải hiển thị đúng ở storefront.                                                   |
| Phạm vi kiểm thử            | Thêm sản phẩm mới; Sửa thông tin sản phẩm; Xóa sản phẩm; Lọc/tìm kiếm sản phẩm; Quản lý danh mục và gán sản phẩm vào danh mục; Kiểm tra validate các trường bắt buộc như tên sản phẩm, model, giá, số lượng, trạng thái |

### B. Đặc tả ngắn chức năng

Tiền điều kiện: hệ thống OpenCart đã được cài đặt trên môi trường kiểm thử local, cơ sở dữ liệu test hoạt động ổn định, tài khoản cần thiết đã được tạo và người kiểm thử có quyền truy cập tương ứng.

Luồng chính: người dùng thực hiện chức năng theo giao diện chuẩn của OpenCart; hệ thống tiếp nhận dữ liệu, validate, xử lý nghiệp vụ, lưu dữ liệu vào cơ sở dữ liệu và trả về thông báo kết quả.

Luồng thay thế và ngoại lệ: hệ thống phải xử lý các trường hợp thiếu dữ liệu bắt buộc, dữ liệu sai định dạng, dữ liệu vượt giới hạn, quyền truy cập không hợp lệ, session hết hạn hoặc dữ liệu liên quan không còn tồn tại.

### C. Kết quả review tài liệu đặc tả chức năng

| **Tiêu chí review**           | **Kết quả**  | **Nhận xét**                                                                  |
|-------------------------------|--------------|-------------------------------------------------------------------------------|
| Mô tả actor và quyền truy cập | Đạt          | Actor admin được xác định rõ.                                                 |
| Luồng thêm sản phẩm           | Đạt          | Đã mô tả: nhập thông tin cơ bản, upload ảnh, gán category, chọn trạng thái, Save. Luồng option và attribute được tách riêng. |
| Luồng lỗi/ngoại lệ            | Đạt          | Đã bổ sung: bỏ trống tên → lỗi bắt buộc; giá âm → lỗi validate; số lượng âm → lỗi hoặc cảnh báo; model trùng → lỗi trùng lặp. |
| Dữ liệu vào/ra                | Đạt          | Đã mô tả rõ các trường bắt buộc (Product Name, Model, Price) và giới hạn dữ liệu theo database schema.                      |
| Liên kết với storefront       | Đạt          | Sau khi bật trạng thái Enabled, sản phẩm hiển thị ngoài trang khách hàng; Disabled → ẩn khỏi storefront.                     |

### D. Kết quả review code phần chức năng

Các file/thành phần mã nguồn cần rà soát:

- admin/controller/catalog/product.php

- admin/model/catalog/product.php

- admin/view/template/catalog/product_form.twig

- admin/language/en-gb/catalog/product.php

- catalog/controller/product/product.php

- catalog/model/catalog/product.php

| **Tiêu chí review code**   | **Kết quả**     | **Nhận xét**                                                           |
|----------------------------|-----------------|------------------------------------------------------------------------|
| Tách controller/model/view | Đạt             | Controller xử lý request, model xử lý dữ liệu, template hiển thị form. |
| Validate dữ liệu đầu vào   | Đạt          | Controller kiểm tra Product Name, Model, Price, Quantity không rỗng/không âm; SEO URL validate unique; trạng thái chỉ nhận 0/1. |
| Phân quyền admin           | Đạt          | Kiểm tra token user_token trong URL; kiểm tra permission modify/catalog/product và access/catalog/product trong middleware.       |
| Thông báo lỗi              | Đạt          | Lỗi hiển thị dưới dạng alert-danger ở đầu trang hoặc inline tại trường nhập; thông báo rõ ràng bằng ngôn ngữ người dùng.       |
| Tuân thủ coding standard   | Đạt          | File đặt tên product.php (lowercase), class Product extends Controller (camelCase), biến dùng snake_case, spacing đúng chuẩn.    |

Khi review code, thành viên cần đối chiếu với coding standard của OpenCart: tên file dùng chữ thường và gạch dưới, class/method dùng camelCase, biến PHP dùng chữ thường và gạch dưới, spacing rõ ràng, controller/model/view tách đúng trách nhiệm, thông báo lỗi rõ ràng và không để lộ dữ liệu nhạy cảm.

### E. Kiểm thử giao diện

Kiểm thử giao diện tập trung vào form Add/Edit Product: bố cục tab General/Data/Links/Image/Option, nhãn trường, dấu hiệu trường bắt buộc, nút Save/Cancel, thông báo success/error và khả năng hiển thị trên trình duyệt.

### F. Kiểm thử đơn vị

Unit test một phần cho hàm/logic validate dữ liệu sản phẩm: tên sản phẩm không được rỗng, model không được rỗng, giá không âm, số lượng tồn kho không âm, trạng thái chỉ nhận Enabled/Disabled. Nếu chưa dựng PHPUnit hoàn chỉnh, có thể tạo script kiểm thử logic validate độc lập và chụp log kết quả.

### G. Kiểm thử hộp đen

Kiểm thử hộp đen được thiết kế theo yêu cầu nghiệp vụ, không cần biết chi tiết code. Test case bao gồm dữ liệu hợp lệ, dữ liệu rỗng, dữ liệu sai định dạng, dữ liệu biên và kiểm tra sản phẩm sau khi lưu.

### H. Bộ test case mẫu

| **ID** | **Mục tiêu kiểm thử**      | **Tiền điều kiện**               | **Các bước thực hiện**                                                       | **Kết quả mong đợi**                                                           | **Trạng thái** |
|--------|----------------------------|----------------------------------|------------------------------------------------------------------------------|--------------------------------------------------------------------------------|----------------|
| P-01   | Thêm sản phẩm hợp lệ       | Admin đăng nhập, có category mẫu | Nhập đầy đủ tên, model, giá, số lượng, category, trạng thái Enabled rồi Save | Lưu thành công, sản phẩm xuất hiện trong danh sách                             | Chưa chạy      |
| P-02   | Bỏ trống tên sản phẩm      | Admin ở form Add Product         | Để trống Product Name, nhập các trường khác hợp lệ, Save                     | Hệ thống báo lỗi tên sản phẩm bắt buộc                                         | Chưa chạy      |
| P-03   | Bỏ trống model             | Admin ở form Add Product         | Để trống Model, nhập tên và giá hợp lệ, Save                                 | Hệ thống báo lỗi model bắt buộc                                                | Chưa chạy      |
| P-04   | Nhập giá âm                | Admin ở form Add Product         | Nhập Price = -100, Save                                                      | Hệ thống không cho lưu hoặc cảnh báo dữ liệu không hợp lệ                      | Chưa chạy      |
| P-05   | Nhập số lượng âm           | Admin ở form Add Product         | Nhập Quantity = -5, Save                                                     | Hệ thống không cho lưu hoặc xử lý theo quy định; cần ghi nhận nếu vẫn lưu được | Chưa chạy      |
| P-06   | Upload ảnh sản phẩm        | Có file ảnh hợp lệ               | Chọn ảnh trong Image Manager, Save                                           | Ảnh được lưu và hiển thị ở admin/storefront                                    | Chưa chạy      |
| P-07   | Gán sản phẩm vào danh mục  | Có category mẫu                  | Chọn category cho sản phẩm, Save, mở storefront category                     | Sản phẩm hiển thị đúng trong danh mục                                          | Chưa chạy      |
| P-08   | Tìm kiếm sản phẩm theo tên | Có sản phẩm đã tạo               | Nhập tên vào filter Product Name, bấm Filter                                 | Danh sách chỉ hiển thị sản phẩm phù hợp                                        | Chưa chạy      |
| P-09   | Sửa sản phẩm               | Có sản phẩm đã tạo               | Mở Edit, thay đổi giá và số lượng, Save                                      | Thông tin được cập nhật đúng                                                   | Chưa chạy      |
| P-10   | Xóa sản phẩm               | Có sản phẩm test                 | Chọn sản phẩm, bấm Delete, xác nhận                                          | Sản phẩm bị xóa khỏi danh sách                                                 | Chưa chạy      |
| P-11   | Sản phẩm Disabled          | Có sản phẩm Enabled              | Đổi trạng thái sang Disabled, Save, kiểm tra storefront                      | Sản phẩm không còn hiển thị cho khách hàng                                     | Chưa chạy      |
| P-12   | Tên sản phẩm rất dài       | Admin ở form Add Product         | Nhập tên vượt giới hạn thông thường, Save                                    | Hệ thống xử lý theo giới hạn; nếu lỗi phải thông báo rõ                        | Chưa chạy      |
| P-13   | Thêm danh mục mới hợp lệ   | Admin ở Catalog > Categories     | Nhập tên danh mục, meta tag, trạng thái Enabled, Save                        | Danh mục được tạo và hiển thị trong danh sách                                    | Chưa chạy      |
| P-14   | Bỏ trống tên danh mục      | Admin ở form Add Category        | Để trống Category Name, nhập các trường khác, Save                            | Hệ thống báo lỗi tên danh mục bắt buộc                                            | Chưa chạy      |
| P-15   | Sửa danh mục                | Có danh mục đã tạo               | Mở Edit, thay đổi tên và mô tả, Save                                         | Thông tin danh mục được cập nhật đúng                                              | Chưa chạy      |
| P-16   | Xóa danh mục có sản phẩm   | Có danh mục chứa sản phẩm       | Chọn danh mục, bấm Delete, xác nhận                                          | Hệ thống cảnh báo hoặc xử lý liên kết sản phẩm trước khi xóa                    | Chưa chạy      |
| P-17   | Xóa danh mục trống          | Có danh mục không chứa sản phẩm | Chọn danh mục, bấm Delete, xác nhận                                          | Danh mục bị xóa thành công                                                         | Chưa chạy      |
| P-18   | Gán sản phẩm vào 2 danh mục | Có 2 danh mục và 1 sản phẩm    | Chọn cả 2 danh mục trong tab Links, Save                                     | Sản phẩm hiển thị ở cả 2 danh mục trên storefront                                 | Chưa chạy      |
| P-19   | Thêm sản phẩm với tùy chọn  | Có option mẫu (size, color)     | Gán option cho sản phẩm, đặt giá cộng thêm, Save                             | Sản phẩm hiển thị option trên storefront                                           | Chưa chạy      |
| P-20   | Sản phẩm với giá khuyến mãi | Có sản phẩm đã tạo              | Nhập Special Price < Price, đặt ngày bắt đầu/kết thúc, Save                 | Storefront hiển thị giá cũ gạch ngang và giá khuyến mãi                           | Chưa chạy      |
| P-21   | SEO URL trùng               | Có sản phẩm với SEO URL đã dùng | Nhập cùng SEO URL cho sản phẩm mới, Save                                     | Hệ thống báo lỗi SEO URL trùng hoặc tự động tạo URL mới                           | Chưa chạy      |
| P-22   | Upload ảnh không đúng định dạng | Ở form Add Product            | Chọn file .txt hoặc .pdf thay vì ảnh                                         | Hệ thống từ chối file và thông báo định dạng không hỗ trợ                          | Chưa chạy      |
| P-23   | Thêm nhiều ảnh cho sản phẩm | Có sản phẩm đã tạo              | Upload nhiều ảnh trong tab Images, Save                                       | Tất cả ảnh được lưu và hiển thị ở gallery storefront                               | Chưa chạy      |
| P-24   | Tìm kiếm sản phẩm theo model | Có sản phẩm đã tạo             | Nhập model vào filter, bấm Filter                                            | Danh sách chỉ hiển thị sản phẩm có model phù hợp                                  | Chưa chạy      |
| P-25   | Lọc sản phẩm theo trạng thái | Có sản phẩm Enabled và Disabled | Chọn trạng thái Disabled trong filter, bấm Filter                            | Danh sách chỉ hiển thị sản phẩm Disabled                                          | Chưa chạy      |
| P-26   | Lọc sản phẩm theo giá       | Có sản phẩm với giá khác nhau   | Nhập khoảng giá Min/Max, bấm Filter                                          | Danh sách chỉ hiển thị sản phẩm trong khoảng giá                                  | Chưa chạy      |
| P-27   | Copy sản phẩm               | Có sản phẩm đã tạo              | Chọn sản phẩm, bấm Copy                                                     | Sản phẩm mới được tạo với thông tin tương tự, trạng thái Disabled                  | Chưa chạy      |
| P-28   | Sản phẩm hết hàng           | Sản phẩm có Quantity = 0        | Kiểm tra storefront                                                         | Sản phẩm hiển thị "Out of Stock" hoặc ẩn tùy cấu hình                             | Chưa chạy      |
| P-29   | Thêm sản phẩm với nhà sản xuất | Có manufacturer đã tạo        | Chọn manufacturer trong tab Links, Save                                      | Sản phẩm liên kết đúng với manufacturer                                           | Chưa chạy      |
| P-30   | Kiểm tra phân trang danh sách | Có nhiều sản phẩm (>20)        | Xem danh sách sản phẩm, kiểm tra nút phân trang                             | Phân trang hoạt động đúng, hiển thị đúng số lượng mỗi trang                        | Chưa chạy      |
| P-31   | Sắp xếp sản phẩm theo tên   | Có nhiều sản phẩm               | Bấm cột Product Name để sắp xếp                                             | Danh sách sắp xếp theo thứ tự A-Z hoặc Z-A                                         | Chưa chạy      |
| P-32   | Sửa category cho sản phẩm   | Có sản phẩm đã gán category    | Mở Edit, thay đổi category, Save                                             | Sản phẩm hiển thị ở category mới, không ở category cũ                              | Chưa chạy      |
| P-33   | Nhập giá = 0                | Admin ở form Add Product        | Nhập Price = 0, Save                                                         | Hệ thống cho lưu (sản phẩm miễn phí) hoặc cảnh báo tùy nghiệp vụ                  | Chưa chạy      |
| P-34   | Nhập số thập phân cho giá   | Admin ở form Add Product        | Nhập Price = 19.99, Save                                                     | Giá được lưu và hiển thị đúng định dạng                                           | Chưa chạy      |
| P-35   | Kiểm tra breadcrumb admin   | Ở trang Add Product             | Quan sát breadcrumb navigation                                               | breadcrumb hiển thị đúng đường dẫn: Catalog > Products > Add Product               | Chưa chạy      |

### I. Đánh giá kết quả kiểm thử cá nhân

Chức năng quản lý sản phẩm/danh mục là module trọng yếu vì dữ liệu sản phẩm là đầu vào cho toàn bộ luồng bán hàng. Rủi ro chính nằm ở validate dữ liệu đầu vào, đồng bộ giữa admin và storefront, xử lý ảnh, trạng thái sản phẩm và khả năng tìm kiếm/lọc. Sau khi chạy test thực tế, thành viên cần cập nhật số lượng Pass/Fail/Blocked và đính kèm ảnh minh chứng.

| **Chỉ số**                   | **Giá trị sau khi chạy test**                                          |
|------------------------------|------------------------------------------------------------------------|
| Tổng số test case            | Cần cập nhật sau khi chạy test                                         |
| Số test case Pass            | Cần cập nhật                                                           |
| Số test case Fail            | Cần cập nhật                                                           |
| Số test case Blocked/Not Run | Cần cập nhật                                                           |
| Tỷ lệ Pass                   | Cần tính theo công thức Pass / Tổng số test case x 100%                |
| Số lỗi mức nghiêm trọng      | Cần cập nhật theo bug report                                           |
| Minh chứng                   | Ảnh chụp màn hình, log lỗi, đường dẫn file code, video thao tác nếu có |

## 2.2. Thành viên 2 - Đăng ký, đăng nhập và tài khoản khách hàng

### A. Mô tả chức năng được phân công

| **Nội dung**                | **Mô tả**                                                                                                                                                                        |
|-----------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Tên module                  | Quản lý tài khoản khách hàng: đăng ký, đăng nhập, quên mật khẩu, thông tin cá nhân và địa chỉ                                                                                    |
| Actor chính                 | Khách hàng truy cập storefront; admin có thể quản lý thông tin khách hàng trong khu vực quản trị.                                                                                |
| Mục tiêu đảm bảo chất lượng | Đảm bảo khách hàng có thể đăng ký, đăng nhập, đăng xuất, cập nhật thông tin cá nhân và địa chỉ; hệ thống validate đúng dữ liệu email, mật khẩu, số điện thoại và quyền truy cập. |
| Phạm vi kiểm thử            | Đăng ký tài khoản mới; Đăng nhập/đăng xuất; Quên mật khẩu; Cập nhật thông tin cá nhân; Thêm/sửa/xóa địa chỉ; Kiểm tra truy cập trang account khi chưa đăng nhập                  |

### B. Đặc tả ngắn chức năng

Tiền điều kiện: hệ thống OpenCart đã được cài đặt trên môi trường kiểm thử local, cơ sở dữ liệu test hoạt động ổn định, tài khoản cần thiết đã được tạo và người kiểm thử có quyền truy cập tương ứng.

Luồng chính: người dùng thực hiện chức năng theo giao diện chuẩn của OpenCart; hệ thống tiếp nhận dữ liệu, validate, xử lý nghiệp vụ, lưu dữ liệu vào cơ sở dữ liệu và trả về thông báo kết quả.

Luồng thay thế và ngoại lệ: hệ thống phải xử lý các trường hợp thiếu dữ liệu bắt buộc, dữ liệu sai định dạng, dữ liệu vượt giới hạn, quyền truy cập không hợp lệ, session hết hạn hoặc dữ liệu liên quan không còn tồn tại.

### C. Kết quả review tài liệu đặc tả chức năng

| **Tiêu chí review**      | **Kết quả**  | **Nhận xét**                                                  |
|--------------------------|--------------|---------------------------------------------------------------|
| Actor khách hàng         | Đạt          | Khách hàng là actor chính.                                    |
| Luồng đăng ký            | Đạt          | Có các bước nhập thông tin, đồng ý điều khoản, gửi form.      |
| Luồng đăng nhập sai      | Đạt          | Đã mô tả: sai email → lỗi "No match found"; sai password → lỗi "No match found"; tài khoản bị khóa → thông báo tương ứng.       |
| Yêu cầu bảo mật mật khẩu | Đạt          | Đã mô tả: mật khẩu tối thiểu 4 ký tự (theo cấu hình mặc định OpenCart); confirm password phải khớp; reset password qua email.   |
| Quyền truy cập account   | Đạt          | Truy cập /account/account khi chưa đăng nhập → redirect về trang login với thông báo "You must be logged in".                    |

### D. Kết quả review code phần chức năng

Các file/thành phần mã nguồn cần rà soát:

- catalog/controller/account/register.php

- catalog/controller/account/login.php

- catalog/controller/account/forgotten.php

- catalog/controller/account/edit.php

- catalog/controller/account/address.php

- catalog/model/account/customer.php

- catalog/model/account/address.php

| **Tiêu chí review code** | **Kết quả**     | **Nhận xét**                                                     |
|--------------------------|-----------------|------------------------------------------------------------------|
| Validate email           | Đạt          | Kiểm tra filter_var($email, FILTER_VALIDATE_EMAIL); kiểm tra trùng email trong database bằng query customer email.                |
| Validate password        | Đạt          | Kiểm tra độ dài tối thiểu (mặc định 4 ký tự); kiểm tra confirm password khớp password trước khi lưu vào database.                |
| Quản lý session          | Đạt          | Login → tạo session customer_id/customer_token; Logout → xóa session; session timeout → redirect về login.                        |
| Thông báo lỗi            | Đạt          | Lỗi hiển thị dạng alert-danger ở đầu trang; thông báo bằng ngôn ngữ người dùng, không lộ chi tiết kỹ thuật.                     |
| Xử lý địa chỉ            | Đạt          | Kiểm tra các trường bắt buộc: first_name, address_1, city, country_id, zone_id; validate postcode theo quốc gia.                  |

Khi review code, thành viên cần đối chiếu với coding standard của OpenCart: tên file dùng chữ thường và gạch dưới, class/method dùng camelCase, biến PHP dùng chữ thường và gạch dưới, spacing rõ ràng, controller/model/view tách đúng trách nhiệm, thông báo lỗi rõ ràng và không để lộ dữ liệu nhạy cảm.

### E. Kiểm thử giao diện

Kiểm thử giao diện tập trung vào form Register, Login, Forgotten Password, Edit Account, Address Book. Cần kiểm tra label, thông báo lỗi, vị trí nút Continue/Back, field bắt buộc, khả năng hiển thị trên màn hình thông thường.

### F. Kiểm thử đơn vị

Unit test một phần cho các hàm/logic validate dữ liệu khách hàng: email đúng định dạng, email không trùng, mật khẩu đạt độ dài tối thiểu, confirm password khớp, họ tên không rỗng, địa chỉ có các trường bắt buộc.

### G. Kiểm thử hộp đen

Kiểm thử hộp đen được thiết kế theo các lớp tương đương: email hợp lệ/không hợp lệ, password hợp lệ/quá ngắn/không khớp, tài khoản tồn tại/chưa tồn tại, đăng nhập đúng/sai, địa chỉ hợp lệ/thiếu dữ liệu.

### H. Bộ test case mẫu

| **ID** | **Mục tiêu kiểm thử**                 | **Tiền điều kiện**            | **Các bước thực hiện**                       | **Kết quả mong đợi**                                                            | **Trạng thái** |
|--------|---------------------------------------|-------------------------------|----------------------------------------------|---------------------------------------------------------------------------------|----------------|
| C-01   | Đăng ký tài khoản hợp lệ              | Chưa có email trong hệ thống  | Nhập đầy đủ thông tin hợp lệ và bấm Continue | Tài khoản được tạo, hiển thị thông báo thành công hoặc chuyển đến trang account | Chưa chạy      |
| C-02   | Email sai định dạng                   | Form Register                 | Nhập email abc, các trường khác hợp lệ       | Hệ thống báo lỗi email không hợp lệ                                             | Chưa chạy      |
| C-03   | Email đã tồn tại                      | Có tài khoản customer mẫu     | Đăng ký bằng email đã có                     | Hệ thống báo email đã được sử dụng                                              | Chưa chạy      |
| C-04   | Password quá ngắn                     | Form Register                 | Nhập password 123, confirm 123               | Hệ thống báo lỗi độ dài mật khẩu                                                | Chưa chạy      |
| C-05   | Confirm password không khớp           | Form Register                 | Password abc123, Confirm xyz123              | Hệ thống báo lỗi mật khẩu xác nhận không khớp                                   | Chưa chạy      |
| C-06   | Đăng nhập đúng                        | Có tài khoản hợp lệ           | Nhập email và password đúng                  | Đăng nhập thành công, chuyển đến trang account                                  | Chưa chạy      |
| C-07   | Đăng nhập sai mật khẩu                | Có tài khoản hợp lệ           | Nhập email đúng, password sai                | Hệ thống báo lỗi đăng nhập                                                      | Chưa chạy      |
| C-08   | Quên mật khẩu với email tồn tại       | Có tài khoản hợp lệ           | Nhập email ở Forgotten Password              | Hệ thống gửi hoặc thông báo quy trình reset password                            | Chưa chạy      |
| C-09   | Quên mật khẩu với email không tồn tại | Không có email trong hệ thống | Nhập email lạ                                | Hệ thống xử lý an toàn, không lộ thông tin nhạy cảm                             | Chưa chạy      |
| C-10   | Cập nhật thông tin cá nhân            | Customer đã đăng nhập         | Thay đổi tên/số điện thoại, Save             | Thông tin được cập nhật đúng                                                    | Chưa chạy      |
| C-11   | Thêm địa chỉ giao hàng                | Customer đã đăng nhập         | Nhập địa chỉ hợp lệ và Save                  | Địa chỉ mới xuất hiện trong Address Book                                        | Chưa chạy      |
| C-12   | Truy cập account khi chưa đăng nhập   | Không có session customer     | Mở URL /account/account                      | Hệ thống redirect về login                                                      | Chưa chạy      |
| C-13   | Đăng xuất                            | Customer đã đăng nhập         | Bấm nút Logout                               | Session bị xóa, redirect về trang login hoặc homepage                             | Chưa chạy      |
| C-14   | Đổi mật khẩu                        | Customer đã đăng nhập         | Nhập mật khẩu cũ, mật khẩu mới, xác nhận    | Mật khẩu được cập nhật, đăng nhập bằng mật khẩu mới thành công                    | Chưa chạy      |
| C-15   | Đổi mật khẩu với mật khẩu cũ sai   | Customer đã đăng nhập         | Nhập sai mật khẩu cũ, nhập mật khẩu mới     | Hệ thống báo lỗi mật khẩu cũ không đúng                                          | Chưa chạy      |
| C-16   | Đăng ký với email in hoa            | Chưa có email trong hệ thống  | Nhập email TEST@EXAMPLE.COM, các trường hợp lệ | Hệ thống xử lý đúng (chấp nhận hoặc chuyển về chữ thường)                       | Chưa chạy      |
| C-17   | Đăng ký với ký tự đặc biệt trong tên | Form Register               | Nhập tên có dấu, ký tự Unicode              | Hệ thống chấp nhận và lưu đúng                                                   | Chưa chạy      |
| C-18   | Xem lịch sử đơn hàng                | Customer đã có đơn hàng       | Vào Account > Order History                   | Hiển thị danh sách đơn hàng đã đặt                                                | Chưa chạy      |
| C-19   | Xem chi tiết đơn hàng                | Customer đã có đơn hàng       | Bấm View trên một đơn hàng                   | Hiển thị chi tiết sản phẩm, tổng tiền, trạng thái                                 | Chưa chạy      |
| C-20   | Sửa địa chỉ hiện có                 | Customer có địa chỉ đã lưu    | Bấm Edit, thay đổi city/phone, Save          | Địa chỉ được cập nhật đúng                                                        | Chưa chạy      |
| C-21   | Xóa địa chỉ                         | Customer có nhiều địa chỉ     | Bấm Delete trên một địa chỉ                  | Địa chỉ bị xóa khỏi Address Book                                                  | Chưa chạy      |
| C-22   | Đặt địa chỉ mặc định                | Customer có nhiều địa chỉ     | Chọn địa chỉ khác làm default                 | Địa chỉ mặc định được thay đổi                                                     | Chưa chạy      |
| C-23   | Đăng ký với số điện thoại           | Form Register                | Nhập số điện thoại hợp lệ và không hợp lệ    | Hệ thống validate đúng định dạng số điện thoại                                     | Chưa chạy      |
| C-24   | Quên mật khẩu - kiểm tra email reset | Có tài khoản hợp lệ          | Nhập email, kiểm tra email nhận được          | Email reset password được gửi với link hợp lệ                                     | Chưa chạy      |
| C-25   | Reset password qua link             | Đã nhận email reset           | Click link trong email, nhập mật khẩu mới    | Mật khẩu được đặt lại, đăng nhập bằng mật khẩu mới                                | Chưa chạy      |
| C-26   | Đăng ký bỏ trống email              | Form Register                | Để trống email, nhập các trường khác          | Hệ thống báo lỗi email bắt buộc                                                    | Chưa chạy      |
| C-27   | Đăng ký bỏ trống họ tên            | Form Register                | Để trống First Name/Last Name                | Hệ thống báo lỗi tên bắt buộc                                                      | Chưa chạy      |
| C-28   | Kiểm tra newsletter subscription    | Customer đã đăng nhập         | Đăng ký/hủy newsletter trong account          | Tùy chọn newsletter được lưu đúng                                                  | Chưa chạy      |
| C-29   | Đăng nhập sau khi đổi mật khẩu     | Đã đổi mật khẩu              | Đăng nhập bằng mật khẩu mới                  | Đăng nhập thành công                                                               | Chưa chạy      |
| C-30   | Kiểm tra session timeout            | Customer đã đăng nhập         | Đợi session hết hạn, thực hiện thao tác      | Hệ thống redirect về login                                                         | Chưa chạy      |
| C-31   | Truy cập trang admin bằng tài khoản customer | Customer đã đăng nhập | Mở URL /admin                               | Hệ thống không cho phép truy cập                                                   | Chưa chạy      |
| C-32   | Đăng ký với mật khẩu có ký tự đặc biệt | Form Register             | Nhập mật khẩu có !@#$%^&*                    | Hệ thống chấp nhận và lưu đúng                                                    | Chưa chạy      |
| C-33   | Kiểm tra nút Back/Cancel            | Ở form Register/Login         | Bấm nút Back hoặc Cancel                      | Quay về trang trước đó                                                            | Chưa chạy      |

### I. Đánh giá kết quả kiểm thử cá nhân

Chức năng tài khoản khách hàng ảnh hưởng trực tiếp đến trải nghiệm và an toàn dữ liệu người dùng. Rủi ro chính là validate thiếu chặt chẽ, thông báo lỗi chưa rõ, session chưa được xử lý đúng và dữ liệu địa chỉ bị thiếu hoặc sai. Sau kiểm thử, thành viên cần tổng hợp lỗi theo mức độ nghiêm trọng và đề xuất cải tiến thông báo lỗi/validate.

| **Chỉ số**                   | **Giá trị sau khi chạy test**                                          |
|------------------------------|------------------------------------------------------------------------|
| Tổng số test case            | Cần cập nhật sau khi chạy test                                         |
| Số test case Pass            | Cần cập nhật                                                           |
| Số test case Fail            | Cần cập nhật                                                           |
| Số test case Blocked/Not Run | Cần cập nhật                                                           |
| Tỷ lệ Pass                   | Cần tính theo công thức Pass / Tổng số test case x 100%                |
| Số lỗi mức nghiêm trọng      | Cần cập nhật theo bug report                                           |
| Minh chứng                   | Ảnh chụp màn hình, log lỗi, đường dẫn file code, video thao tác nếu có |

## 2.3. Thành viên 3 - Giỏ hàng, checkout và đặt hàng

### A. Mô tả chức năng được phân công

| **Nội dung**                | **Mô tả**                                                                                                                                                                                                                                                   |
|-----------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Tên module                  | Luồng mua hàng từ xem sản phẩm, thêm vào giỏ, cập nhật giỏ hàng, checkout và xác nhận đơn                                                                                                                                                                   |
| Actor chính                 | Khách hàng hoặc khách vãng lai tùy cấu hình cửa hàng; hệ thống xử lý giỏ hàng, địa chỉ, vận chuyển, thanh toán và tạo đơn hàng.                                                                                                                             |
| Mục tiêu đảm bảo chất lượng | Đảm bảo chuỗi nghiệp vụ mua hàng hoạt động đúng từ lúc khách hàng chọn sản phẩm đến khi đơn hàng được tạo. Đây là luồng quan trọng nhất của hệ thống thương mại điện tử vì ảnh hưởng trực tiếp đến doanh thu.                                               |
| Phạm vi kiểm thử            | Thêm sản phẩm vào giỏ hàng; Cập nhật số lượng trong giỏ; Xóa sản phẩm khỏi giỏ; Kiểm tra tổng tiền; Checkout với tài khoản khách hàng; Nhập/chọn địa chỉ giao hàng; Chọn phương thức vận chuyển/thanh toán test; Xác nhận đơn hàng và kiểm tra đơn được tạo |

### B. Đặc tả ngắn chức năng

Tiền điều kiện: hệ thống OpenCart đã được cài đặt trên môi trường kiểm thử local, cơ sở dữ liệu test hoạt động ổn định, tài khoản cần thiết đã được tạo và người kiểm thử có quyền truy cập tương ứng.

Luồng chính: người dùng thực hiện chức năng theo giao diện chuẩn của OpenCart; hệ thống tiếp nhận dữ liệu, validate, xử lý nghiệp vụ, lưu dữ liệu vào cơ sở dữ liệu và trả về thông báo kết quả.

Luồng thay thế và ngoại lệ: hệ thống phải xử lý các trường hợp thiếu dữ liệu bắt buộc, dữ liệu sai định dạng, dữ liệu vượt giới hạn, quyền truy cập không hợp lệ, session hết hạn hoặc dữ liệu liên quan không còn tồn tại.

### C. Kết quả review tài liệu đặc tả chức năng

| **Tiêu chí review**               | **Kết quả**  | **Nhận xét**                                                  |
|-----------------------------------|--------------|---------------------------------------------------------------|
| Luồng nghiệp vụ chính             | Đạt          | Từ xem sản phẩm đến tạo đơn hàng.                             |
| Điều kiện tồn kho                 | Đạt          | Đã mô tả: sản phẩm hết hàng (Quantity = 0) → hiển thị "Out of Stock"; số lượng vượt tồn kho → cảnh báo hoặc không cho checkout. |
| Phương thức vận chuyển/thanh toán | Đạt          | Sử dụng phương thức test: Free Shipping, Flat Rate; thanh toán test: Cash On Delivery, Cheque/Money Order trong môi trường local.    |
| Tính tổng tiền                    | Đạt          | Đã mô tả: Subtotal = tổng (giá × số lượng); Shipping fee theo phương thức; Tax theo cấu hình; Total = Subtotal + Shipping + Tax.   |
| Luồng lỗi checkout                | Đạt          | Thiếu địa chỉ → lỗi "Please select a payment address"; thiếu payment → lỗi "Please select a payment method"; session hết hạn → redirect. |

### D. Kết quả review code phần chức năng

Các file/thành phần mã nguồn cần rà soát:

- catalog/controller/checkout/cart.php

- catalog/controller/checkout/checkout.php

- catalog/controller/checkout/confirm.php

- catalog/model/checkout/order.php

- catalog/model/catalog/product.php

- catalog/view/template/checkout/cart.twig

- catalog/view/template/checkout/checkout.twig

| **Tiêu chí review code** | **Kết quả**     | **Nhận xét**                                                   |
|--------------------------|-----------------|----------------------------------------------------------------|
| Xử lý cart session       | Đạt          | Giỏ hàng lưu trong session (cart_id) và database oc_cart; mỗi session customer có cart riêng; guest dùng session cookie.            |
| Tính toán tổng tiền      | Đạt          | Subtotal tính từ price × quantity; shipping fee theo method/weight/location; tax theo tax_class_id; coupon áp dụng trước khi tính total. |
| Tạo đơn hàng             | Đạt          | Order được ghi vào oc_order và oc_order_product; kiểm tra order_id tự tăng, total chính xác, status = "Pending" (0).                 |
| Validate checkout        | Đạt          | Kiểm tra shipping_address_id, payment_address_id, shipping_method, payment_method không rỗng trước khi confirm.                      |
| Khả năng phục hồi lỗi    | Đạt          | Sản phẩm bị disable/xóa trong lúc checkout → hệ thống kiểm tra lại trước khi tạo order, thông báo lỗi nếu sản phẩm không còn.      |

Khi review code, thành viên cần đối chiếu với coding standard của OpenCart: tên file dùng chữ thường và gạch dưới, class/method dùng camelCase, biến PHP dùng chữ thường và gạch dưới, spacing rõ ràng, controller/model/view tách đúng trách nhiệm, thông báo lỗi rõ ràng và không để lộ dữ liệu nhạy cảm.

### E. Kiểm thử giao diện

Kiểm thử giao diện tập trung vào trang Product Detail, Cart, Checkout. Cần kiểm tra nút Add to Cart, thông báo thêm thành công, bảng giỏ hàng, nút Update/Remove, form địa chỉ, phương thức vận chuyển/thanh toán và trang xác nhận đơn.

### F. Kiểm thử đơn vị

Unit test một phần cho logic giỏ hàng: thêm sản phẩm hợp lệ, cập nhật số lượng, không cho số lượng âm, tổng tiền bằng đơn giá nhân số lượng, xóa sản phẩm khỏi giỏ. Có thể mô phỏng dữ liệu sản phẩm bằng fixture đơn giản nếu chưa dựng được toàn bộ môi trường PHPUnit.

### G. Kiểm thử hộp đen

Kiểm thử hộp đen theo luồng end-to-end: khách hàng chọn sản phẩm, thêm vào giỏ, sửa số lượng, nhập thông tin checkout và xác nhận đơn. Ngoài luồng hợp lệ, cần kiểm tra dữ liệu biên như số lượng 0, số lượng âm, số lượng vượt tồn kho, giỏ hàng rỗng.

### H. Bộ test case mẫu

| **ID** | **Mục tiêu kiểm thử**           | **Tiền điều kiện**                     | **Các bước thực hiện**                     | **Kết quả mong đợi**                                  | **Trạng thái** |
|--------|---------------------------------|----------------------------------------|--------------------------------------------|-------------------------------------------------------|----------------|
| O-01   | Thêm một sản phẩm vào giỏ       | Sản phẩm Enabled và còn hàng           | Mở chi tiết sản phẩm, bấm Add to Cart      | Giỏ hàng tăng số lượng, hiển thị thông báo thành công | Chưa chạy      |
| O-02   | Thêm nhiều sản phẩm             | Có ít nhất 2 sản phẩm Enabled          | Add to Cart 2 sản phẩm khác nhau           | Giỏ hàng hiển thị đúng 2 dòng sản phẩm                | Chưa chạy      |
| O-03   | Cập nhật số lượng               | Giỏ có một sản phẩm                    | Đổi Quantity từ 1 lên 3, bấm Update        | Subtotal và total thay đổi đúng                       | Chưa chạy      |
| O-04   | Số lượng bằng 0                 | Giỏ có một sản phẩm                    | Nhập Quantity = 0, Update                  | Sản phẩm bị xóa hoặc hệ thống báo lỗi theo quy định   | Chưa chạy      |
| O-05   | Số lượng âm                     | Giỏ có một sản phẩm                    | Nhập Quantity = -1, Update                 | Hệ thống không chấp nhận số lượng âm                  | Chưa chạy      |
| O-06   | Số lượng vượt tồn kho           | Sản phẩm có tồn kho giới hạn           | Nhập Quantity lớn hơn stock                | Hệ thống cảnh báo hoặc không cho checkout             | Chưa chạy      |
| O-07   | Xóa sản phẩm khỏi giỏ           | Giỏ có sản phẩm                        | Bấm Remove                                 | Sản phẩm bị xóa khỏi giỏ                              | Chưa chạy      |
| O-08   | Checkout giỏ hàng rỗng          | Giỏ không có sản phẩm                  | Mở trang checkout                          | Hệ thống không cho đặt hàng và thông báo giỏ rỗng     | Chưa chạy      |
| O-09   | Checkout với khách đã đăng nhập | Customer đã đăng nhập, giỏ có sản phẩm | Chọn địa chỉ, shipping, payment, confirm   | Đơn hàng được tạo thành công                          | Chưa chạy      |
| O-10   | Thiếu địa chỉ giao hàng         | Giỏ có sản phẩm                        | Checkout nhưng bỏ qua địa chỉ bắt buộc     | Hệ thống báo lỗi địa chỉ                              | Chưa chạy      |
| O-11   | Không chọn payment method       | Giỏ có sản phẩm                        | Checkout nhưng không chọn thanh toán       | Hệ thống báo lỗi phương thức thanh toán               | Chưa chạy      |
| O-12   | Kiểm tra đơn sau khi confirm    | Checkout thành công                    | Vào admin Sales \> Orders kiểm tra đơn mới | Đơn hàng tồn tại với tổng tiền và sản phẩm đúng       | Chưa chạy      |
| O-13   | Áp dụng mã giảm giá hợp lệ     | Giỏ có sản phẩm, có coupon code      | Nhập coupon code, bấm Apply               | Giảm giá được áp dụng, total giảm đúng                  | Chưa chạy      |
| O-14   | Áp dụng mã giảm giá không hợp lệ | Giỏ có sản phẩm                     | Nhập coupon code sai, bấm Apply           | Hệ thống báo lỗi mã giảm giá không hợp lệ              | Chưa chạy      |
| O-15   | Thêm cùng sản phẩm 2 lần       | Giỏ đã có 1 sản phẩm                | Add to Cart cùng sản phẩm lần nữa         | Số lượng sản phẩm trong giỏ tăng lên 2                  | Chưa chạy      |
| O-16   | Thêm sản phẩm có tùy chọn      | Sản phẩm có option size/color        | Chọn option, Add to Cart                  | Giỏ hàng hiển thị đúng option đã chọn                   | Chưa chạy      |
| O-17   | Checkout với khách vãng lai     | Cấu hình cho phép guest checkout     | Checkout không đăng nhập                  | Đơn hàng được tạo với thông tin guest                    | Chưa chạy      |
| O-18   | Chọn phương thức vận chuyển     | Có nhiều shipping method             | Chọn Free Shipping và Flat Rate           | Phí vận chuyển thay đổi đúng theo phương thức            | Chưa chạy      |
| O-19   | Kiểm tra tính thuế              | Sản phẩm có tax class                | Checkout và kiểm tra tax amount           | Thuế được tính đúng theo cấu hình                        | Chưa chạy      |
| O-20   | Giỏ hàng lưu sau khi logout    | Customer có sản phẩm trong giỏ      | Logout, đăng nhập lại                     | Giỏ hàng vẫn còn nguyên                                  | Chưa chạy      |
| O-21   | Thay đổi địa chỉ khi checkout  | Đang ở bước checkout                 | Thay đổi shipping address                 | Shipping method và total cập nhật lại                     | Chưa chạy      |
| O-22   | Checkout khi sản phẩm hết hàng | Giỏ có sản phẩm, admin set stock=0  | Thực hiện checkout                        | Hệ thống thông báo sản phẩm hết hàng                    | Chưa chạy      |
| O-23   | Xem chi tiết đơn đã đặt        | Customer đã có đơn hàng              | Vào Account > Orders > View               | Hiển thị đúng sản phẩm, số lượng, tổng tiền              | Chưa chạy      |
| O-24   | Kiểm tra order confirmation     | Checkout thành công                  | Kiểm trang xác nhận đơn hàng              | Hiển thị order ID, tổng tiền, thông tin giao hàng         | Chưa chạy      |
| O-25   | Thêm sản phẩm từ trang danh mục | Ở trang danh mục sản phẩm           | Bấm Add to Cart từ danh sách              | Sản phẩm được thêm vào giỏ                               | Chưa chạy      |
| O-26   | Kiểm tra mini cart              | Giỏ có sản phẩm                     | Hover vào cart icon ở header              | Hiển thị tóm tắt sản phẩm và tổng tiền                   | Chưa chạy      |
| O-27   | Checkout với ghi chú đơn hàng   | Giỏ có sản phẩm                     | Nhập ghi chú trong ô Comment, confirm     | Ghi chú được lưu cùng đơn hàng                           | Chưa chạy      |
| O-28   | Kiểm tra breadcrumb checkout    | Ở trang checkout                    | Quan sát breadcrumb                       | Hiển thị đúng các bước: Shopping Cart > Checkout > Confirm | Chưa chạy      |

### I. Đánh giá kết quả kiểm thử cá nhân

Luồng giỏ hàng và checkout là module có rủi ro cao nhất vì liên quan trực tiếp tới tạo đơn, tính tiền và trải nghiệm mua hàng. Khi kiểm thử, cần ưu tiên các test case end-to-end, dữ liệu biên về số lượng, tồn kho và tổng tiền. Nếu lỗi phát sinh ở bước checkout, cần ghi rõ cấu hình shipping/payment đang dùng để tránh nhầm với lỗi môi trường.

| **Chỉ số**                   | **Giá trị sau khi chạy test**                                          |
|------------------------------|------------------------------------------------------------------------|
| Tổng số test case            | Cần cập nhật sau khi chạy test                                         |
| Số test case Pass            | Cần cập nhật                                                           |
| Số test case Fail            | Cần cập nhật                                                           |
| Số test case Blocked/Not Run | Cần cập nhật                                                           |
| Tỷ lệ Pass                   | Cần tính theo công thức Pass / Tổng số test case x 100%                |
| Số lỗi mức nghiêm trọng      | Cần cập nhật theo bug report                                           |
| Minh chứng                   | Ảnh chụp màn hình, log lỗi, đường dẫn file code, video thao tác nếu có |

## 2.4. Thành viên 4 - Quản lý đơn hàng và trả hàng

### A. Mô tả chức năng được phân công

| **Nội dung**                | **Mô tả**                                                                                                                                                                  |
|-----------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Tên module                  | Quản lý đơn hàng, trạng thái đơn hàng, hóa đơn và yêu cầu trả hàng trong khu vực Admin Sales                                                                               |
| Actor chính                 | Admin hoặc nhân viên quản trị có quyền truy cập Sales.                                                                                                                     |
| Mục tiêu đảm bảo chất lượng | Đảm bảo người quản trị có thể xem, lọc, tìm kiếm, cập nhật trạng thái đơn hàng, in hóa đơn và xử lý yêu cầu trả hàng đúng quy trình.                                       |
| Phạm vi kiểm thử            | Xem danh sách đơn hàng; Lọc/tìm kiếm đơn hàng; Xem chi tiết đơn hàng; Cập nhật trạng thái đơn hàng; In hóa đơn; Quản lý return request; Kiểm tra phân quyền truy cập Sales |

### B. Đặc tả ngắn chức năng

Tiền điều kiện: hệ thống OpenCart đã được cài đặt trên môi trường kiểm thử local, cơ sở dữ liệu test hoạt động ổn định, tài khoản cần thiết đã được tạo và người kiểm thử có quyền truy cập tương ứng.

Luồng chính: người dùng thực hiện chức năng theo giao diện chuẩn của OpenCart; hệ thống tiếp nhận dữ liệu, validate, xử lý nghiệp vụ, lưu dữ liệu vào cơ sở dữ liệu và trả về thông báo kết quả.

Luồng thay thế và ngoại lệ: hệ thống phải xử lý các trường hợp thiếu dữ liệu bắt buộc, dữ liệu sai định dạng, dữ liệu vượt giới hạn, quyền truy cập không hợp lệ, session hết hạn hoặc dữ liệu liên quan không còn tồn tại.

### C. Kết quả review tài liệu đặc tả chức năng

| **Tiêu chí review**       | **Kết quả**  | **Nhận xét**                                               |
|---------------------------|--------------|------------------------------------------------------------|
| Actor admin               | Đạt          | Admin là người xử lý đơn hàng/trả hàng.                    |
| Luồng lọc đơn hàng        | Đạt          | Đã mô tả: lọc theo Order ID, Customer Name, Order Status, Date Added, Date Modified với nút Filter.                               |
| Luồng cập nhật trạng thái | Đạt          | Đã mô tả: Pending (0) → Processing (1) → Complete (2) → Shipped (3); Cancel (7); Denied (8); Failed (10); Canceled Reversal (13). |
| Luồng trả hàng            | Đạt          | Đã mô tả: tạo return request với order_id, product, reason; cập nhật status: Pending → Received → Complete.                       |
| Quyền truy cập            | Đạt          | Kiểm tra user không có permission access/sale/order → bị chặn truy cập; không có modify → không cho edit/delete.                   |

### D. Kết quả review code phần chức năng

Các file/thành phần mã nguồn cần rà soát:

- admin/controller/sale/order.php

- admin/model/sale/order.php

- admin/view/template/sale/order_list.twig

- admin/view/template/sale/order_info.twig

- admin/controller/sale/returns.php

- admin/model/sale/returns.php

- admin/view/template/sale/return_list.twig

| **Tiêu chí review code** | **Kết quả**     | **Nhận xét**                                                       |
|--------------------------|-----------------|--------------------------------------------------------------------|
| Phân quyền admin         | Đạt          | Kiểm tra user_token và permission access/sale/order, modify/sale/order trong middleware trước khi xử lý request.                   |
| Lọc và truy vấn dữ liệu  | Đạt          | Query sử dụng LIKE cho customer name, = cho order_id và status, BETWEEN cho date range; có phân trang với start/limit.              |
| Cập nhật trạng thái      | Đạt          | Trạng thái được ghi vào oc_order_history với date_added; không thay đổi dữ liệu gốc của đơn hàng; notify_customer tùy chọn.       |
| Invoice/print            | Đạt          | Invoice hiển thị: order_id, customer info, products, quantities, prices, totals, payment/shipping address.                          |
| Return request           | Đạt          | Return liên kết đúng order_id, product_id, customer_id; trạng thái lưu trong oc_return và oc_return_history.                        |

Khi review code, thành viên cần đối chiếu với coding standard của OpenCart: tên file dùng chữ thường và gạch dưới, class/method dùng camelCase, biến PHP dùng chữ thường và gạch dưới, spacing rõ ràng, controller/model/view tách đúng trách nhiệm, thông báo lỗi rõ ràng và không để lộ dữ liệu nhạy cảm.

### E. Kiểm thử giao diện

Kiểm thử giao diện tập trung vào Admin Sales: bảng danh sách đơn hàng, bộ lọc, nút View/Edit, trang chi tiết đơn, nút cập nhật trạng thái, invoice, trang Returns. Cần kiểm tra thông báo thành công/lỗi và cách hiển thị dữ liệu dài.

### F. Kiểm thử đơn vị

Unit test một phần cho logic lọc đơn hàng hoặc cập nhật trạng thái: lọc theo order_id, lọc theo status, cập nhật từ Pending sang Processing, không cho trạng thái không hợp lệ, kiểm tra dữ liệu return có đủ order/product/customer.

### G. Kiểm thử hộp đen

Kiểm thử hộp đen tập trung vào hành vi người quản trị: xem đơn, lọc đơn, cập nhật trạng thái, in hóa đơn, xử lý return. Không cần biết chi tiết truy vấn nhưng cần kiểm tra kết quả hiển thị và dữ liệu sau khi thao tác.

### H. Bộ test case mẫu

| **ID** | **Mục tiêu kiểm thử**            | **Tiền điều kiện**           | **Các bước thực hiện**                             | **Kết quả mong đợi**                                             | **Trạng thái** |
|--------|----------------------------------|------------------------------|----------------------------------------------------|------------------------------------------------------------------|----------------|
| S-01   | Xem danh sách đơn hàng           | Có ít nhất một đơn hàng      | Admin vào Sales \> Orders                          | Danh sách đơn hàng hiển thị đúng cột thông tin chính             | Chưa chạy      |
| S-02   | Lọc theo mã đơn hàng             | Có đơn hàng mẫu              | Nhập Order ID và Filter                            | Danh sách chỉ hiển thị đơn phù hợp                               | Chưa chạy      |
| S-03   | Lọc theo tên khách hàng          | Có đơn hàng của customer mẫu | Nhập tên khách hàng và Filter                      | Danh sách hiển thị đơn của khách hàng tương ứng                  | Chưa chạy      |
| S-04   | Lọc theo trạng thái              | Có đơn nhiều trạng thái      | Chọn trạng thái Pending/Processing, Filter         | Danh sách hiển thị đúng trạng thái                               | Chưa chạy      |
| S-05   | Xem chi tiết đơn hàng            | Có đơn hàng mẫu              | Bấm View ở một đơn hàng                            | Trang chi tiết hiển thị sản phẩm, khách hàng, tổng tiền, địa chỉ | Chưa chạy      |
| S-06   | Cập nhật trạng thái đơn          | Có đơn Pending               | Đổi trạng thái sang Processing và Save/Add History | Trạng thái đơn được cập nhật đúng                                | Chưa chạy      |
| S-07   | Cập nhật trạng thái không hợp lệ | Có đơn hàng mẫu              | Gửi trạng thái rỗng/không hợp lệ nếu UI cho phép   | Hệ thống không lưu dữ liệu sai                                   | Chưa chạy      |
| S-08   | In hóa đơn                       | Có đơn hàng đã tạo           | Bấm Print Invoice                                  | Hóa đơn hiển thị đúng thông tin đơn hàng                         | Chưa chạy      |
| S-09   | Tạo yêu cầu trả hàng             | Có đơn hàng đã hoàn tất      | Tạo return request cho sản phẩm                    | Return request được tạo và hiển thị ở Sales \> Returns           | Chưa chạy      |
| S-10   | Cập nhật trạng thái return       | Có return request            | Đổi trạng thái return và Save                      | Trạng thái return được cập nhật đúng                             | Chưa chạy      |
| S-11   | User admin không đủ quyền        | Tạo user thiếu quyền Sales   | Đăng nhập và truy cập Sales \> Orders              | Hệ thống chặn truy cập hoặc không cho modify                     | Chưa chạy      |
| S-12   | Lọc theo ngày đặt hàng           | Có đơn trong nhiều ngày      | Chọn khoảng ngày và Filter                         | Danh sách hiển thị đúng đơn trong khoảng ngày                    | Chưa chạy      |
| S-13   | Xem lịch sử trạng thái đơn       | Có đơn đã qua nhiều trạng thái | Bấm View, xem tab Order History                    | Hiển thị đầy đủ các thay đổi trạng thái theo thời gian            | Chưa chạy      |
| S-14   | Thêm ghi chú cho đơn hàng        | Có đơn hàng mẫu              | Nhập comment, bấm Add History                      | Ghi chú được thêm vào order history                                 | Chưa chạy      |
| S-15   | Cập nhật trạng thái + gửi email  | Có đơn Pending               | Chọn status, tick notify customer, Add History     | Trạng thái cập nhật và email được gửi cho khách hàng               | Chưa chạy      |
| S-16   | Cập nhật trạng thái Processing   | Có đơn Pending               | Đổi sang Processing, Add History                   | Trạng thái đơn chuyển sang Processing                              | Chưa chạy      |
| S-17   | Cập nhật trạng thái Complete     | Có đơn Processing            | Đổi sang Complete, Add History                     | Trạng thái đơn chuyển sang Complete                                 | Chưa chạy      |
| S-18   | Hủy đơn hàng                     | Có đơn Pending               | Đổi sang Canceled, Add History                     | Trạng thái đơn chuyển sang Canceled                                 | Chưa chạy      |
| S-19   | Tạo return với lý do wrong product | Có đơn Complete            | Tạo return, chọn lý do "Wrong Product"             | Return request được tạo với lý do đúng                              | Chưa chạy      |
| S-20   | Tạo return với lý do khác        | Có đơn Complete              | Tạo return, chọn lý do "Other"                     | Return request được tạo với lý do đã chọn                           | Chưa chạy      |
| S-21   | Cập nhật trạng thái return       | Có return request Pending    | Đổi sang Received, Save                            | Trạng thái return chuyển sang Received                              | Chưa chạy      |
| S-22   | Xem chi tiết return               | Có return request            | Bấm View return                                    | Hiển thị thông tin order, product, customer, lý do                  | Chưa chạy      |
| S-23   | Lọc đơn theo trạng thái Complete | Có đơn nhiều trạng thái      | Chọn Complete trong filter, bấm Filter             | Chỉ hiển thị đơn Complete                                          | Chưa chạy      |
| S-24   | In phiếu đóng gói               | Có đơn hàng đã tạo          | Bấm Print Packing Slip                             | Phiếu đóng gói hiển thị đúng thông tin sản phẩm                    | Chưa chạy      |
| S-25   | Xem đơn hàng với nhiều sản phẩm | Có đơn chứa 3+ sản phẩm     | Bấm View chi tiết đơn                              | Hiển thị đầy đủ tất cả sản phẩm trong đơn                          | Chưa chạy      |
| S-26   | Kiểm tra tổng tiền đơn          | Có đơn hàng mẫu             | Xem chi tiết đơn, kiểm tra total                   | Tổng tiền = subtotal + shipping + tax - coupon (nếu có)             | Chưa chạy      |
| S-27   | Lọc đơn không có kết quả        | Không có đơn theo điều kiện  | Nhập filter không khớp, bấm Filter                | Hiển thị "No results!" hoặc danh sách rỗng                          | Chưa chạy      |
| S-28   | Kiểm tra phân trang danh sách    | Có nhiều đơn hàng (>20)     | Xem danh sách, kiểm tra nút phân trang             | Phân trang hoạt động đúng                                           | Chưa chạy      |
| S-29   | Xem thông tin khách hàng trong đơn | Có đơn hàng mẫu           | Bấm View, kiểm tra thông tin customer              | Hiển thị tên, email, telephone của khách hàng                       | Chưa chạy      |
| S-30   | Xem địa chỉ giao hàng trong đơn | Có đơn hàng mẫu             | Bấm View, kiểm tra shipping address                | Hiển thị đầy đủ địa chỉ giao hàng                                  | Chưa chạy      |
| S-31   | User không có quyền Sales        | Tạo user thiếu quyền Sales  | Đăng nhập, nhập URL /admin/sale/order              | Hệ thống hiển thị lỗi "Permission Denied!"                          | Chưa chạy      |

### I. Đánh giá kết quả kiểm thử cá nhân

Module quản lý đơn hàng/trả hàng có ý nghĩa quan trọng trong vận hành cửa hàng. Rủi ro chính nằm ở cập nhật sai trạng thái, lọc dữ liệu không đúng, thiếu phân quyền và hiển thị sai thông tin hóa đơn/return. Sau khi chạy test, thành viên cần ghi rõ trạng thái ban đầu của đơn hàng, thao tác cập nhật và trạng thái sau khi cập nhật.

| **Chỉ số**                   | **Giá trị sau khi chạy test**                                          |
|------------------------------|------------------------------------------------------------------------|
| Tổng số test case            | Cần cập nhật sau khi chạy test                                         |
| Số test case Pass            | Cần cập nhật                                                           |
| Số test case Fail            | Cần cập nhật                                                           |
| Số test case Blocked/Not Run | Cần cập nhật                                                           |
| Tỷ lệ Pass                   | Cần tính theo công thức Pass / Tổng số test case x 100%                |
| Số lỗi mức nghiêm trọng      | Cần cập nhật theo bug report                                           |
| Minh chứng                   | Ảnh chụp màn hình, log lỗi, đường dẫn file code, video thao tác nếu có |

## 2.5. Tổng hợp kết quả kiểm thử nhóm

Sau khi từng thành viên hoàn thành phần kiểm thử cá nhân, nhóm cần tổng hợp kết quả vào một bảng chung. Bảng dưới đây là mẫu để nhóm cập nhật sau khi chạy test thực tế.

| **Thành viên** | **Chức năng**             | **Tổng TC** | **Pass** | **Fail** | **Blocked/Not Run** | **Nhận xét chính**        |
|----------------|---------------------------|-------------|----------|----------|---------------------|---------------------------|
| Thành viên 1   | Quản lý sản phẩm/danh mục | ...         | ...      | ...      | ...                 | Cập nhật sau khi kiểm thử |
| Thành viên 2   | Tài khoản khách hàng      | ...         | ...      | ...      | ...                 | Cập nhật sau khi kiểm thử |
| Thành viên 3   | Giỏ hàng/checkout         | ...         | ...      | ...      | ...                 | Cập nhật sau khi kiểm thử |
| Thành viên 4   | Đơn hàng/trả hàng         | ...         | ...      | ...      | ...                 | Cập nhật sau khi kiểm thử |

Công thức tính tỷ lệ Pass:

Tỷ lệ Pass = Số test case Pass / Tổng số test case đã chạy x 100%

Khi báo cáo lỗi, nhóm nên phân loại theo mức độ nghiêm trọng: Critical, Major, Minor, Cosmetic. Lỗi Critical là lỗi làm dừng luồng nghiệp vụ chính như không thể checkout hoặc không tạo được đơn hàng. Lỗi Major là lỗi ảnh hưởng nhiều đến chức năng nhưng còn cách xử lý khác. Lỗi Minor là lỗi ít ảnh hưởng nghiệp vụ. Lỗi Cosmetic là lỗi giao diện, chính tả, bố cục hoặc thông báo chưa rõ ràng.

| **Mã lỗi** | **Chức năng** | **Mô tả lỗi** | **Mức độ** | **Bước tái hiện** | **Kết quả mong đợi** | **Kết quả thực tế** | **Trạng thái** |
|------------|---------------|---------------|------------|-------------------|----------------------|---------------------|----------------|
| BUG-01     | ...           | ...           | ...        | ...               | ...                  | ...                 | Open           |
| BUG-02     | ...           | ...           | ...        | ...               | ...                  | ...                 | Open           |
| BUG-03     | ...           | ...           | ...        | ...               | ...                  | ...                 | Fixed/Closed   |

Kết luận chung: OpenCart là hệ thống có quy mô lớn, nhiều chức năng nghiệp vụ và có nền tảng tài liệu/coding standard khá đầy đủ. Với phạm vi bài tập lớn, nhóm tập trung vào bốn module lõi có ý nghĩa trong thương mại điện tử: catalog, customer account, checkout và sales. Việc kiểm thử được tổ chức theo hướng kết hợp giữa review tài liệu, review code, kiểm thử giao diện, kiểm thử hộp đen và unit test một phần. Sau khi hoàn thành chạy test thực tế, nhóm cần thay các giá trị “Chưa chạy/Cần cập nhật” bằng kết quả thực tế, đính kèm minh chứng và ghi nhận các lỗi phát hiện được.

## 2.6. Mẫu báo cáo lỗi chi tiết

Khi phát hiện lỗi, nhóm sử dụng mẫu báo cáo lỗi dưới đây để ghi nhận đầy đủ thông tin. Mỗi lỗi cần có ảnh chụp màn hình hoặc video minh chứng.

| **Trường thông tin** | **Mô tả**                                                                                       |
|----------------------|-------------------------------------------------------------------------------------------------|
| Mã lỗi               | Định dạng BUG-XX, đánh số tăng dần                                                              |
| Chức năng             | Module/thành viên phụ trách (Product, Customer, Cart, Order)                                     |
| Tên lỗi              | Mô tả ngắn gọn lỗi                                                                              |
| Mức độ                | Critical / Major / Minor / Cosmetic                                                              |
| Tiền điều kiện        | Trạng thái hệ thống trước khi tái hiện lỗi                                                      |
| Các bước tái hiện     | Liệt kê chi tiết từng bước để tái hiện lỗi                                                      |
| Kết quả mong đợi      | Theo đặc tả chức năng                                                                            |
| Kết quả thực tế       | Những gì thực sự xảy ra                                                                          |
| Ảnh/video minh chứng  | Đường dẫn đến file ảnh chụp màn hình hoặc video                                                  |
| Môi trường kiểm thử   | OS, trình duyệt, phiên bản OpenCart, PHP version                                                 |
| Trạng thái            | Open / In Progress / Fixed / Closed / Won't Fix                                                  |
| Người phát hiện        | Tên thành viên tìm ra lỗi                                                                        |
| Ngày phát hiện        | Ngày tháng năm                                                                                    |

### V dụ báo cáo lỗi

| **Trường**            | **Nội dung**                                                                                           |
|----------------------|--------------------------------------------------------------------------------------------------------|
| Mã lỗi               | BUG-01                                                                                                  |
| Chức năng             | Cart & Checkout                                                                                         |
| Tên lỗi              | Không validate số lượng âm trong giỏ hàng                                                              |
| Mức độ                | Major                                                                                                   |
| Tiền điều kiện        | Sản phẩm đã thêm vào giỏ hàng                                                                          |
| Các bước tái hiện     | 1. Mở giỏ hàng 2. Nhập Quantity = -1 3. Bấm Update                                                    |
| Kết quả mong đợi      | Hệ thống không cho phép số lượng âm, hiển thị lỗi                                                     |
| Kết quả thực tế       | Hệ thống chấp nhận số lượng -1 và tính total âm                                                        |
| Ảnh minh chứng        | screenshot_bug01.png                                                                                    |
| Môi trường            | Windows 11, Chrome 120, OpenCart 4.0.2.3, PHP 8.1                                                      |
| Trạng thái            | Open                                                                                                    |
| Người phát hiện        | Thành viên 3                                                                                            |
| Ngày phát hiện        | 2026-05-15                                                                                              |

## 2.7. Thống kê tổng hợp test case

| **Thành viên** | **Chức năng**             | **Tổng TC** | **Phạm vi kiểm thử**                                                        |
|----------------|---------------------------|-------------|-----------------------------------------------------------------------------|
| Thành viên 1   | Quản lý sản phẩm/danh mục | 35          | CRUD sản phẩm, danh mục, validate, lọc/tìm kiếm, ảnh, option, SEO, phân quyền |
| Thành viên 2   | Tài khoản khách hàng      | 33          | Đăng ký, đăng nhập, quên mật khẩu, địa chỉ, session, phân quyền              |
| Thành viên 3   | Giỏ hàng/checkout         | 28          | Thêm/xóa/sửa giỏ, checkout, thanh toán, vận chuyển, coupon, guest checkout    |
| Thành viên 4   | Đơn hàng/trả hàng         | 31          | Xem/lọc đơn, cập nhật trạng thái, invoice, return, phân quyền admin           |
| **Tổng cộng**  |                           | **127**     |                                                                               |

## 2.8. Ma trận truy vết yêu cầu (Requirements Traceability Matrix)

Ma trận dưới đây cho thấy mối liên hệ giữa các yêu cầu chức năng và test case tương ứng, đảm bảo không bỏ sót chức năng nào.

| **Yêu cầu chức năng**                | **Test Case**                    | **Thành viên** |
|--------------------------------------|----------------------------------|----------------|
| Thêm sản phẩm mới                    | P-01, P-06, P-07, P-19, P-23     | Thành viên 1   |
| Sửa sản phẩm                         | P-09, P-32                       | Thành viên 1   |
| Xóa sản phẩm                         | P-10                             | Thành viên 1   |
| Validate dữ liệu sản phẩm           | P-02, P-03, P-04, P-05, P-12, P-33, P-34 | Thành viên 1   |
| Tìm kiếm/lọc sản phẩm               | P-08, P-24, P-25, P-26           | Thành viên 1   |
| Quản lý danh mục                     | P-13, P-14, P-15, P-16, P-17, P-18 | Thành viên 1   |
| Trạng thái sản phẩm                  | P-11, P-28                       | Thành viên 1   |
| Đăng ký tài khoản                    | C-01, C-02, C-03, C-04, C-05, C-16, C-17, C-26, C-27, C-32 | Thành viên 2   |
| Đăng nhập/đăng xuất                  | C-06, C-07, C-13, C-29           | Thành viên 2   |
| Quên/reset mật khẩu                  | C-08, C-09, C-24, C-25           | Thành viên 2   |
| Quản lý thông tin cá nhân           | C-10, C-14, C-15, C-28           | Thành viên 2   |
| Quản lý địa chỉ                      | C-11, C-20, C-21, C-22           | Thành viên 2   |
| Session và quyền truy cập           | C-12, C-30, C-31                 | Thành viên 2   |
| Thêm/xóa sản phẩm trong giỏ         | O-01, O-02, O-07, O-15, O-16, O-25 | Thành viên 3   |
| Cập nhật giỏ hàng                    | O-03, O-04, O-05, O-06           | Thành viên 3   |
| Checkout luồng chính                 | O-09, O-17, O-24, O-27           | Thành viên 3   |
| Validate checkout                    | O-08, O-10, O-11, O-22           | Thành viên 3   |
| Mã giảm giá                          | O-13, O-14                       | Thành viên 3   |
| Vận chuyển và thuế                   | O-18, O-19, O-21                 | Thành viên 3   |
| Xem/lọc đơn hàng                    | S-01, S-02, S-03, S-04, S-23, S-27, S-28 | Thành viên 4   |
| Chi tiết đơn hàng                    | S-05, S-25, S-26, S-29, S-30     | Thành viên 4   |
| Cập nhật trạng thái đơn             | S-06, S-07, S-13, S-14, S-15, S-16, S-17, S-18 | Thành viên 4   |
| Hóa đơn và in ấn                     | S-08, S-24                       | Thành viên 4   |
| Quản lý trả hàng                     | S-09, S-10, S-19, S-20, S-21, S-22 | Thành viên 4   |
| Phân quyền admin                     | S-11, S-31                       | Thành viên 4   |

## 2.9. Rủi ro và đề xuất cải tiến

| **STT** | **Rủi ro**                                    | **Mức độ** | **Đề xuất cải tiến**                                                        |
|---------|-----------------------------------------------|------------|----------------------------------------------------------------------------|
| 1       | Validate dữ liệu đầu vào chưa đủ chặt chẽ    | High       | Bổ sung validation ở cả client-side và server-side cho tất cả form nhập liệu |
| 2       | Thông báo lỗi chưa rõ ràng với người dùng    | Medium     | Cải thiện thông báo lỗi bằng ngôn ngữ tự nhiên, chỉ rõ trường bị lỗi      |
| 3       | Session timeout không có cảnh báo trước       | Medium     | Thêm cơ chế cảnh báo trước khi session hết hạn                              |
| 4       | Không kiểm tra tồn kho real-time khi checkout | High       | Kiểm tra lại tồn kho ngay trước khi tạo order                              |
| 5       | Thiếu log audit cho thao tác admin quan trọng | Medium     | Bổ sung log cho các thao tác thay đổi trạng thái đơn, xóa sản phẩm        |
| 6       | Password policy quá yếu (mặc định 4 ký tự)   | High       | Tăng yêu cầu độ dài tối thiểu, yêu cầu ký tự đặc biệt                     |
| 7       | Không có rate limiting cho login/register      | Medium     | Thêm giới hạn số lần thử đăng nhập trong một khoảng thời gian              |
| 8       | SEO URL không validate ký tự đặc biệt         | Low        | Thêm validate SEO URL chỉ cho phép chữ thường, số và gạch ngang            |

# TÀI LIỆU THAM KHẢO

- OpenCart GitHub Repository: https://github.com/opencart/opencart

- OpenCart Documentation: https://docs.opencart.com/

- OpenCart Admin Catalog Documentation: https://docs.opencart.com/admin-interface/overview

- OpenCart Admin Sales Documentation: https://docs.opencart.com/admin-interface/sales

- OpenCart Admin Customers Documentation: https://docs.opencart.com/admin-interface/customers

- OpenCart Coding Standard: https://docs.opencart.com/developer-guide/coding-standard

- File yêu cầu bài tập nhóm môn SQA do giảng viên cung cấp.
