INSERT INTO KhachHang (MaKH, HoTen, Email, SoDienThoai, NgayDangKy) 
VALUES
(4, 'Phạm Thị Dung', 'dung.pham@email.com', '0934567890', '2023-11-02');
INSERT INTO KhachHang (MaKH, HoTen, Email, SoDienThoai, NgayDangKy) 
VALUES
(5, 'Hoàng Văn Em', 'em.hoang@email.com', '0945678901', '2023-11-03');
SELECT HoTen, Email
FROM KhachHang;

UPDATE Sach
SET GiaBan = 180000
WHERE MaSach = 'SKD04';
UPDATE Sach
SET TacGia = 'Paulo Coelho'
WHERE MaSach = 'SVK02';
DELETE FROM Sach
WHERE MaSach = 'SGK01';

SELECT MaDonHang, NgayDatHang, TongGiaTri, ThanhPhoGiaoHang
FROM DonHang
WHERE TongGiaTri > 1000000;
SELECT MaDonHang, NgayDatHang, TongGiaTri
FROM DonHang
WHERE ThanhPhoGiaoHang = 'TP. Hồ Chí Minh';
SELECT MaDonHang, NgayDatHang, TongGiaTri, ThanhPhoGiaoHang
FROM DonHang
ORDER BY TongGiaTri DESC;
SELECT DISTINCT ThanhPhoGiaoHang
FROM DonHang;

SELECT MaNV, HoTen, PhongBan, NamSinh
FROM NhanVien
WHERE PhongBan = 'Kinh doanh' AND NamSinh < 1996;
SELECT MaNV, HoTen, ChucVu
FROM NhanVien
WHERE ChucVu = 'Trưởng phòng' OR ChucVu = 'Trưởng nhóm';
SELECT MaNV, HoTen, PhongBan
FROM NhanVien
WHERE NOT PhongBan = 'Kỹ thuật';
-- Hoặc: WHERE PhongBan <> 'Kỹ thuật';
SELECT MaNV, HoTen, PhongBan, ChucVu
FROM NhanVien
WHERE PhongBan = 'Marketing' AND ChucVu = 'Trưởng phòng';

SELECT MaKH, HoTen, TongChiTieu, SoDonHang
FROM KhachHangThanThiet
WHERE TongChiTieu > 10000000 AND SoDonHang >= 10
ORDER BY TongChiTieu DESC;
SELECT MaKH, HoTen, ThanhPho, TongChiTieu, SoDonHang
FROM KhachHangThanThiet
WHERE ThanhPho = 'Hà Nội' AND SoDonHang < 5 AND TongChiTieu > 2000000;
SELECT MaKH, HoTen, LanCuoiMuaHang
FROM KhachHangThanThiet
WHERE LanCuoiMuaHang < '2023-09-01';
UPDATE KhachHangThanThiet
SET ThanhPho = 'Khách hàng cũ'
WHERE LanCuoiMuaHang < '2023-09-01';

UPDATE SanPham
SET NhaCungCap = 'Tập đoàn Sunhouse'
WHERE NhaCungCap = 'Sunhouse Group';
SELECT MaSP, TenSP, NgayNhapKho, NhaCungCap
FROM SanPham
WHERE DanhMuc = 'Đồ bếp' AND NgayNhapKho < '2023-05-01';
UPDATE SanPham
SET TrangThai = 'Xả hàng tồn kho'
WHERE DanhMuc = 'Đồ bếp' AND NgayNhapKho < '2023-05-01';
SELECT MaSP, TenSP, DanhMuc, SoLuongTon, TrangThai
FROM SanPham
WHERE TrangThai = 'Xả hàng tồn kho' OR SoLuongTon < 10
ORDER BY SoLuongTon ASC;

SELECT
    customer_id,
    amount,
    payment_date
FROM
    sakila.payment
WHERE
    payment_date > '2005-08-01'
    AND amount > 9.00
ORDER BY
    amount DESC;
    SELECT
    payment_id,
    customer_id,
    staff_id,
    amount
FROM
    sakila.payment
WHERE
    amount = 0.00
    OR (staff_id = 1 AND amount > 10.00)
ORDER BY
    customer_id ASC;
    /*
Phân tích dữ liệu từ Nhiệm vụ 1 và 2:

1. Khách hàng VIP:
   - Nhận xét: Việc sắp xếp theo amount giảm dần (DESC) giúp Quản lý Cửa hàng dễ dàng xác định được các customer_id có mức chi tiêu cao nhất, đây chính là nhóm Khách hàng VIP. Nhóm này tuy chiếm số lượng nhỏ nhưng đóng góp đáng kể vào doanh thu và là mục tiêu chính của các chương trình chăm sóc đặc biệt (loyalty program).
   - Lợi ích của việc sắp xếp: Cho phép nhìn thấy ngay các giao dịch lớn nhất (ví dụ: amount = 11.99) và các customer_id lặp lại trong danh sách, từ đó xác định khách hàng có thói quen thuê nhiều phim hoặc thuê các phim có giá trị cao nhất.

2. Giao dịch Bất thường (amount = 0.00):
   - Ý nghĩa: Các giao dịch có amount bằng 0.00 có thể là dấu hiệu của:
     - Chương trình khuyến mãi: Ví dụ, khách hàng sử dụng voucher/điểm thưởng để thanh toán toàn bộ giá trị thuê phim.
     - Lỗi hệ thống: Lỗi nhập liệu hoặc lỗi trong quá trình xử lý thanh toán.
     - Thanh toán cho các khoản phí trễ hẹn đã được miễn (waived fees).
   - Tại sao cần quan tâm: Quản lý cần kiểm tra các giao dịch này để xác minh tính hợp lệ. Nếu là giao dịch khuyến mãi, cần đảm bảo chúng được ghi nhận đúng theo quy trình. Nếu là lỗi, cần khắc phục ngay để tránh thất thoát doanh thu hoặc sai lệch báo cáo tài chính.

3. Hiệu suất Nhân viên (staff_id = 1):
   - Dấu hiệu: Việc staff_id = 1 xử lý các giao dịch giá trị rất cao (amount > 10.00) là một dấu hiệu tốt, cho thấy nhân viên này có thể:
     - Có năng lực giao tiếp và tư vấn tốt, thành công trong việc bán các gói thuê đắt tiền hoặc xử lý các giao dịch lớn.
     - Hoặc đang làm việc tại một cửa hàng/chi nhánh có lưu lượng khách hàng chi tiêu cao hơn.
   - Thông tin cần bổ sung để kết luận chắc chắn:
     - Số lượng giao dịch TỔNG CỘNG của staff_id = 1 so với staff_id = 2.
     - Tổng doanh thu (SUM(amount)) mà staff_id = 1 mang lại so với staff_id = 2.
     - Tỷ lệ hoàn trả (return rate) hoặc các giao dịch có vấn đề do staff_id = 1 xử lý.
     - Vị trí làm việc (store_id) của nhân viên này để so sánh bối cảnh kinh doanh.
*/

INSERT INTO sakila.customer (store_id, first_name, last_name, email, address_id, active)
VALUES (2, 'ANNA', 'HILL', 'ANNA.HILL@sakilacustomer.org', 5, 1);
UPDATE sakila.customer
SET email = REPLACE(email, '@sakilacustomer.org', '@sakilacustomer.com')
WHERE first_name = 'JENNIFER';
UPDATE sakila.customer
SET active = 0
WHERE customer_id = 25;
/*
Tại sao "đánh dấu" bản ghi là không hoạt động (Soft Delete) được ưu tiên hơn là xóa vĩnh viễn (Hard Delete) bằng lệnh DELETE:

1. Lý do về Phân tích Dữ liệu và Báo cáo (Data Integrity & Auditing):
   - Tính toàn vẹn lịch sử: Giữ lại bản ghi lịch sử cho phép các nhà phân tích kinh doanh (Business Analysts) truy vấn dữ liệu giao dịch trước đây của khách hàng đó. Mặc dù tài khoản đã khóa, thông tin về các lần thuê phim (rental) và thanh toán (payment) vẫn cần thiết cho việc lập báo cáo tổng quan về doanh thu, xu hướng thuê phim, hoặc phân tích hành vi khách hàng trước khi họ ngừng sử dụng dịch vụ. Xóa vĩnh viễn sẽ phá vỡ các mối quan hệ (Foreign Keys) trong cơ sở dữ liệu và làm sai lệch các chỉ số tổng hợp (SUM, COUNT, AVG) trong quá khứ.
   
2. Lý do về Pháp lý, Tuân thủ và Khôi phục (Compliance & Recovery):
   - Yêu cầu pháp lý: Nhiều quy định (như lưu trữ hồ sơ tài chính, giao dịch) yêu cầu doanh nghiệp phải lưu giữ dữ liệu khách hàng trong một khoảng thời gian nhất định. Soft delete đảm bảo tuân thủ các quy tắc này.
   - Khả năng khôi phục: Nếu khách hàng quyết định quay lại dịch vụ, việc khôi phục tài khoản (chỉ cần UPDATE active = 1) sẽ nhanh chóng và dễ dàng hơn rất nhiều so với việc phải tạo lại toàn bộ bản ghi và khôi phục lại các liên kết giao dịch phức tạp (nếu có).
*/

SELECT
    film_id,
    title,
    rating,
    length,
    rental_rate
FROM
    sakila.film
WHERE
    (rating = 'PG' OR rating = 'G')
    AND length > 100
    AND rental_rate >= 2.99
ORDER BY
    rental_rate DESC;
    UPDATE sakila.film
SET rental_rate = rental_rate / 2
WHERE
    (rating = 'PG' OR rating = 'G')
    AND length > 100
    AND rental_rate >= 2.99;
    /*
Kế hoạch Hoàn tác (Rollback Plan) và Phân tích Rủi ro:

1. Rủi ro lớn nhất:
   - Rủi ro lớn nhất là chạy câu lệnh UPDATE **mà không có mệnh đề WHERE hoặc mệnh đề WHERE bị sai** (ví dụ: thiếu điều kiện rating).
   - Hậu quả: Toàn bộ (hoặc một nhóm lớn) các bộ phim trong kho (ví dụ: tất cả 1000 bộ phim) sẽ bị giảm giá 50% một cách không kiểm soát. Điều này dẫn đến **sụt giảm doanh thu nghiêm trọng** vì cả những bộ phim hot, mới và có giá thuê cao đáng lẽ không được giảm giá đều bị tính phí chỉ bằng một nửa. Hậu quả này có thể cần đến sự can thiệp của bộ phận tài chính và gây khủng hoảng dữ liệu nội bộ.

2. Kế hoạch Hoàn tác (Rollback Plan):
   - Câu lệnh hoàn tác: Để khôi phục lại giá thuê ban đầu, ta nhân lại giá thuê với 2. Điều kiện WHERE phải được giữ nguyên để chỉ tác động đến những bản ghi đã bị thay đổi:
     ```sql
     -- Kế hoạch Hoàn tác (Rollback Plan)
     UPDATE sakila.film
     SET rental_rate = rental_rate * 2
     WHERE
         (rating = 'PG' OR rating = 'G')
         AND length > 100
         AND rental_rate < 2.99; -- Dùng điều kiện mới: rental_rate < 2.99 (giá sau khi chia 2)
     ```
   - Tầm quan trọng của Kế hoạch Hoàn tác: Kế hoạch hoàn tác là **không thể thiếu** trong quy trình quản trị dữ liệu chuyên nghiệp. Nó đảm bảo tính toàn vẹn của dữ liệu (Data Integrity). Trong trường hợp xảy ra lỗi, kế hoạch này cho phép doanh nghiệp **giảm thiểu thời gian ngừng hoạt động (downtime)** và **hạn chế tối đa tổn thất tài chính/dữ liệu** bằng cách nhanh chóng đưa hệ thống trở lại trạng thái ổn định trước đó.

3. Đề xuất Cải tiến:
   - Đề xuất tốt nhất để đảm bảo an toàn cho các chiến dịch sau này là **thêm một cột mới** vào bảng `film`, ví dụ: `original_rental_rate` (FLOAT/DECIMAL).
   - Quy trình mới:
     1. Tải giá trị từ `rental_rate` sang `original_rental_rate`.
     2. Sau đó, chạy lệnh UPDATE để giảm giá `rental_rate`.
     3. Khi chiến dịch kết thúc, chỉ cần chạy lệnh `UPDATE film SET rental_rate = original_rental_rate` (hoặc sử dụng `rental_rate = original_rental_rate` trong câu lệnh hoàn tác), đảm bảo khôi phục 100% giá gốc mà không cần phải nhân/chia lại.
*/

