-- ============================================
-- SQL Script for PTTK Library Management System
-- Database: pttk
-- Dựa theo ERD Diagram
-- ============================================

-- Tạo database nếu chưa có
CREATE DATABASE IF NOT EXISTS pttk CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE pttk;

-- Xóa các bảng theo thứ tự ngược (tránh lỗi foreign key)
DROP TABLE IF EXISTS LoanSlipDetail;
DROP TABLE IF EXISTS PenaltySlip;
DROP TABLE IF EXISTS BorrowReturn;
DROP TABLE IF EXISTS ReaderCard;
DROP TABLE IF EXISTS Reader;
DROP TABLE IF EXISTS ImportDetail;
DROP TABLE IF EXISTS DocumentImport;
DROP TABLE IF EXISTS DocumentCopy;
DROP TABLE IF EXISTS Document;
DROP TABLE IF EXISTS Supplier;
DROP TABLE IF EXISTS Librarian;
DROP TABLE IF EXISTS Manager;
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS User;

-- ============================================
-- 1. Bảng User (Người dùng) - Bảng độc lập
-- ============================================
CREATE TABLE User (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten VARCHAR(255) NOT NULL,
    taiKhoan VARCHAR(100) UNIQUE NOT NULL,
    matKhau VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    dienThoai VARCHAR(20),
    diaChi VARCHAR(255),
    ngaySinh DATE,
    vaiTro VARCHAR(50) NOT NULL COMMENT 'admin, manager, staff, librarian, reader',
    INDEX idx_taiKhoan (taiKhoan),
    INDEX idx_vaiTro (vaiTro)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 2. Bảng Staff (Nhân viên)
-- ============================================
CREATE TABLE Staff (
    id INT AUTO_INCREMENT PRIMARY KEY,
    maNV VARCHAR(50) UNIQUE NOT NULL,
    chucVu VARCHAR(100),
    UserId INT NOT NULL,
    FOREIGN KEY (UserId) REFERENCES User(id) ON DELETE CASCADE,
    INDEX idx_maNV (maNV),
    INDEX idx_UserId (UserId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 3. Bảng Manager (Quản lý)
-- ============================================
CREATE TABLE Manager (
    id INT AUTO_INCREMENT PRIMARY KEY,
    StaffId INT NOT NULL,
    FOREIGN KEY (StaffId) REFERENCES Staff(id) ON DELETE CASCADE,
    INDEX idx_StaffId (StaffId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 4. Bảng Librarian (Thủ thư)
-- ============================================
CREATE TABLE Librarian (
    id INT AUTO_INCREMENT PRIMARY KEY,
    StaffId INT NOT NULL,
    FOREIGN KEY (StaffId) REFERENCES Staff(id) ON DELETE CASCADE,
    INDEX idx_StaffId (StaffId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 5. Bảng Reader (Bạn đọc)
-- ============================================
CREATE TABLE Reader (
    id INT AUTO_INCREMENT PRIMARY KEY,
    UserId INT NOT NULL,
    FOREIGN KEY (UserId) REFERENCES User(id) ON DELETE CASCADE,
    INDEX idx_UserId (UserId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 6. Bảng ReaderCard (Thẻ bạn đọc)
-- ============================================
CREATE TABLE ReaderCard (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ngayLap DATE NOT NULL,
    ngayHetHan DATE NOT NULL,
    loaiThe VARCHAR(50),
    ReaderId INT NOT NULL,
    FOREIGN KEY (ReaderId) REFERENCES Reader(id) ON DELETE CASCADE,
    INDEX idx_ngayHetHan (ngayHetHan),
    INDEX idx_ReaderId (ReaderId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 7. Bảng Supplier (Nhà cung cấp)
-- ============================================
CREATE TABLE Supplier (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tenNCC VARCHAR(255) NOT NULL,
    diaChi VARCHAR(255),
    dienThoai VARCHAR(20),
    INDEX idx_tenNCC (tenNCC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 8. Bảng Document (Tài liệu)
-- ============================================
CREATE TABLE Document (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten VARCHAR(255) NOT NULL,
    tacGia VARCHAR(255),
    namXB INT,
    soLuong INT DEFAULT 0,
    loai VARCHAR(50) COMMENT 'book, magazine, newspaper, etc.',
    INDEX idx_ten (ten),
    INDEX idx_loai (loai)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 9. Bảng DocumentCopy (Bản sao tài liệu)
-- ============================================
CREATE TABLE DocumentCopy (
    id INT AUTO_INCREMENT PRIMARY KEY,
    trangThai VARCHAR(50) NOT NULL COMMENT 'available, borrowed, damaged, lost',
    DocumentId INT NOT NULL,
    ImportDetailId INT,
    FOREIGN KEY (DocumentId) REFERENCES Document(id) ON DELETE CASCADE,
    INDEX idx_trangThai (trangThai),
    INDEX idx_DocumentId (DocumentId),
    INDEX idx_ImportDetailId (ImportDetailId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 10. Bảng DocumentImport (Phiếu nhập tài liệu)
-- ============================================
CREATE TABLE DocumentImport (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ngayNhap DATE NOT NULL,
    SupplierId INT NOT NULL,
    LibrarianId INT NOT NULL,
    FOREIGN KEY (SupplierId) REFERENCES Supplier(id) ON DELETE RESTRICT,
    FOREIGN KEY (LibrarianId) REFERENCES Librarian(id) ON DELETE RESTRICT,
    INDEX idx_ngayNhap (ngayNhap),
    INDEX idx_SupplierId (SupplierId),
    INDEX idx_LibrarianId (LibrarianId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 11. Bảng ImportDetail (Chi tiết phiếu nhập)
-- ============================================
CREATE TABLE ImportDetail (
    id INT AUTO_INCREMENT PRIMARY KEY,
    soLuong INT NOT NULL,
    donGia DECIMAL(15, 2) NOT NULL,
    tongTien DECIMAL(15, 2) NOT NULL,
    DocumentImportId INT NOT NULL,
    DocumentId INT NOT NULL,
    FOREIGN KEY (DocumentImportId) REFERENCES DocumentImport(id) ON DELETE CASCADE,
    FOREIGN KEY (DocumentId) REFERENCES Document(id) ON DELETE RESTRICT,
    INDEX idx_DocumentImportId (DocumentImportId),
    INDEX idx_DocumentId (DocumentId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Thêm foreign key cho DocumentCopy sau khi tạo ImportDetail
ALTER TABLE DocumentCopy
ADD CONSTRAINT fk_documentcopy_importdetail 
FOREIGN KEY (ImportDetailId) REFERENCES ImportDetail(id) ON DELETE SET NULL;

-- ============================================
-- 12. Bảng BorrowReturn (Mượn trả)
-- ============================================
CREATE TABLE BorrowReturn (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ngayMuon DATE NOT NULL,
    ngayHenTra DATE NOT NULL,
    ngayTraThuc DATE,
    ReaderId INT NOT NULL,
    LibrarianId INT NOT NULL,
    FOREIGN KEY (ReaderId) REFERENCES Reader(id) ON DELETE CASCADE,
    FOREIGN KEY (LibrarianId) REFERENCES Librarian(id) ON DELETE RESTRICT,
    INDEX idx_ngayMuon (ngayMuon),
    INDEX idx_ReaderId (ReaderId),
    INDEX idx_LibrarianId (LibrarianId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 13. Bảng LoanSlipDetail (Chi tiết phiếu mượn)
-- ============================================
CREATE TABLE LoanSlipDetail (
    id INT AUTO_INCREMENT PRIMARY KEY,
    trangThai VARCHAR(50) COMMENT 'borrowed, returned, overdue',
    DocumentCopyId INT NOT NULL,
    BorrowReturnId INT NOT NULL,
    FOREIGN KEY (DocumentCopyId) REFERENCES DocumentCopy(id) ON DELETE RESTRICT,
    FOREIGN KEY (BorrowReturnId) REFERENCES BorrowReturn(id) ON DELETE CASCADE,
    INDEX idx_trangThai (trangThai),
    INDEX idx_DocumentCopyId (DocumentCopyId),
    INDEX idx_BorrowReturnId (BorrowReturnId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 14. Bảng PenaltySlip (Phiếu phạt)
-- ============================================
CREATE TABLE PenaltySlip (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ngayPhat DATE NOT NULL,
    soTien DECIMAL(15, 2) NOT NULL,
    lyDo VARCHAR(255),
    LoanSlipDetailId INT NOT NULL,
    FOREIGN KEY (LoanSlipDetailId) REFERENCES LoanSlipDetail(id) ON DELETE CASCADE,
    INDEX idx_ngayPhat (ngayPhat),
    INDEX idx_LoanSlipDetailId (LoanSlipDetailId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Insert dữ liệu mẫu
-- ============================================

-- Thêm User mẫu
INSERT INTO User (ten, taiKhoan, matKhau, email, dienThoai, diaChi, ngaySinh, vaiTro) VALUES
('Quản trị viên', 'admin', '123456', 'admin@libman.com', '0123456789', 'Hà Nội', '1990-01-01', 'admin'),
('Nguyễn Văn A', 'staff1', '123456', 'staff1@libman.com', '0987654321', 'Hà Nội', '1992-05-15', 'staff'),
('Trần Thị B', 'librarian1', '123456', 'librarian1@libman.com', '0901234567', 'Hà Nội', '1995-03-20', 'librarian'),
('Lê Văn C', 'reader1', '123456', 'reader1@gmail.com', '0909123456', 'Hà Nội', '2000-03-20', 'reader'),
('Phạm Thị D', 'reader2', '123456', 'reader2@gmail.com', '0912345678', 'Hà Nội', '1998-07-10', 'reader'),
('Hoàng Văn E', 'manager1', '123456', 'manager1@libman.com', '0923456789', 'Hà Nội', '1988-11-25', 'manager');

-- Thêm Staff
INSERT INTO Staff (maNV, chucVu, UserId) VALUES
('NV001', 'Nhân viên', 2),
('NV002', 'Thủ thư', 3),
('NV003', 'Quản lý', 6);

-- Thêm Manager
INSERT INTO Manager (StaffId) VALUES
(3);

-- Thêm Librarian
INSERT INTO Librarian (StaffId) VALUES
(2);

-- Thêm Reader
INSERT INTO Reader (UserId) VALUES
(4),
(5);

-- Thêm ReaderCard
INSERT INTO ReaderCard (ngayLap, ngayHetHan, loaiThe, ReaderId) VALUES
('2024-01-01', '2025-12-31', 'Thẻ sinh viên', 1),
('2024-06-01', '2025-05-31', 'Thẻ thường', 2);

-- Thêm Supplier
INSERT INTO Supplier (tenNCC, diaChi, dienThoai) VALUES
('Nhà xuất bản Giáo dục', '81 Trần Hưng Đạo, Hoàn Kiếm, Hà Nội', '024 3822 5340'),
('Nhà xuất bản Trẻ', '161B Lý Chính Thắng, Quận 3, TP.HCM', '028 3930 2841'),
('Nhà xuất bản Kim Đồng', '55 Quang Trung, Hai Bà Trưng, Hà Nội', '024 3943 4730');

-- Thêm Document
INSERT INTO Document (ten, tacGia, namXB, soLuong, loai) VALUES
('Lập trình Java cơ bản', 'Nguyễn Văn X', 2023, 25, 'book'),
('Cơ sở dữ liệu MySQL', 'Trần Thị Y', 2023, 15, 'book'),
('Web Development với Spring Boot', 'Lê Văn Z', 2024, 13, 'book'),
('Tạp chí Khoa học & Đời sống số 1/2024', 'Nhiều tác giả', 2024, 20, 'magazine'),
('Báo Tuổi Trẻ ngày 01/01/2024', 'Nhiều tác giả', 2024, 50, 'newspaper');

-- Thêm DocumentImport
INSERT INTO DocumentImport (ngayNhap, SupplierId, LibrarianId) VALUES
('2024-01-15', 1, 1),
('2024-02-20', 2, 1),
('2024-03-10', 1, 1),
('2024-04-05', 3, 1);

-- Thêm ImportDetail
INSERT INTO ImportDetail (soLuong, donGia, tongTien, DocumentImportId, DocumentId) VALUES
(10, 150000, 1500000, 1, 1),
(5, 200000, 1000000, 1, 2),
(8, 250000, 2000000, 2, 3),
(20, 30000, 600000, 2, 4),
(15, 150000, 2250000, 3, 1),
(50, 5000, 250000, 3, 5),
(10, 200000, 2000000, 4, 2),
(5, 250000, 1250000, 4, 3);

-- Thêm DocumentCopy
INSERT INTO DocumentCopy (trangThai, DocumentId, ImportDetailId) VALUES
-- Bản sao cho Document 1 (Lập trình Java) - 25 bản
('available', 1, 1), ('available', 1, 1), ('available', 1, 1), ('available', 1, 1), ('available', 1, 1),
('available', 1, 1), ('available', 1, 1), ('available', 1, 1), ('available', 1, 1), ('available', 1, 1),
('available', 1, 5), ('available', 1, 5), ('available', 1, 5), ('available', 1, 5), ('available', 1, 5),
('available', 1, 5), ('available', 1, 5), ('available', 1, 5), ('available', 1, 5), ('available', 1, 5),
('available', 1, 5), ('available', 1, 5), ('available', 1, 5), ('available', 1, 5), ('available', 1, 5),
-- Bản sao cho Document 2 (MySQL) - 15 bản
('available', 2, 2), ('available', 2, 2), ('available', 2, 2), ('available', 2, 2), ('available', 2, 2),
('available', 2, 7), ('available', 2, 7), ('available', 2, 7), ('available', 2, 7), ('available', 2, 7),
('available', 2, 7), ('available', 2, 7), ('available', 2, 7), ('available', 2, 7), ('available', 2, 7),
-- Bản sao cho Document 3 (Spring Boot) - 13 bản
('available', 3, 3), ('available', 3, 3), ('available', 3, 3), ('available', 3, 3), ('available', 3, 3),
('available', 3, 3), ('available', 3, 3), ('available', 3, 3), ('available', 3, 8), ('available', 3, 8),
('available', 3, 8), ('available', 3, 8), ('available', 3, 8),
-- Bản sao cho Document 4 (Tạp chí) - 20 bản
('available', 4, 4), ('available', 4, 4), ('available', 4, 4), ('available', 4, 4), ('available', 4, 4),
('available', 4, 4), ('available', 4, 4), ('available', 4, 4), ('available', 4, 4), ('available', 4, 4),
('available', 4, 4), ('available', 4, 4), ('available', 4, 4), ('available', 4, 4), ('available', 4, 4),
('available', 4, 4), ('available', 4, 4), ('available', 4, 4), ('available', 4, 4), ('available', 4, 4),
-- Bản sao cho Document 5 (Báo) - 50 bản (chỉ insert 10 bản mẫu)
('available', 5, 6), ('available', 5, 6), ('available', 5, 6), ('available', 5, 6), ('available', 5, 6),
('available', 5, 6), ('available', 5, 6), ('available', 5, 6), ('available', 5, 6), ('available', 5, 6);

-- Thêm BorrowReturn (Phiếu mượn)
INSERT INTO BorrowReturn (ngayMuon, ngayHenTra, ngayTraThuc, ReaderId, LibrarianId) VALUES
('2024-10-01', '2024-10-15', '2024-10-14', 1, 1),
('2024-10-05', '2024-10-19', NULL, 1, 1),
('2024-10-10', '2024-10-24', NULL, 2, 1);

-- Thêm LoanSlipDetail (Chi tiết phiếu mượn)
INSERT INTO LoanSlipDetail (trangThai, DocumentCopyId, BorrowReturnId) VALUES
('returned', 1, 1),
('returned', 26, 1),
('borrowed', 41, 2),
('borrowed', 54, 2),
('borrowed', 74, 3);

-- Thêm PenaltySlip (Phiếu phạt - nếu trả trễ)
INSERT INTO PenaltySlip (ngayPhat, soTien, lyDo, LoanSlipDetailId) VALUES
('2024-10-20', 10000, 'Trả trễ hạn 5 ngày', 2);

-- ============================================
-- Tạo View cho thống kê (Optional)
-- ============================================

-- View: Thống kê tổng quan nhà cung cấp
CREATE OR REPLACE VIEW vw_SupplierStatistics AS
SELECT 
    s.id,
    s.tenNCC,
    s.diaChi,
    s.dienThoai,
    COUNT(DISTINCT di.id) AS soLanNhap,
    COALESCE(SUM(imd.soLuong), 0) AS tongSoLuongNhap,
    COALESCE(SUM(imd.tongTien), 0) AS tongTien
FROM Supplier s
LEFT JOIN DocumentImport di ON s.id = di.SupplierId
LEFT JOIN ImportDetail imd ON di.id = imd.DocumentImportId
GROUP BY s.id, s.tenNCC, s.diaChi, s.dienThoai;

-- View: Chi tiết nhập hàng theo phiếu  
CREATE OR REPLACE VIEW vw_ImportDetailFull AS
SELECT 
    di.id AS documentImportId,
    di.ngayNhap,
    s.tenNCC AS supplierName,
    u.ten AS librarianName,
    d.ten AS documentName,
    d.tacGia,
    imd.soLuong,
    imd.donGia,
    imd.tongTien
FROM DocumentImport di
JOIN Supplier s ON di.SupplierId = s.id
JOIN Librarian lib ON di.LibrarianId = lib.id
JOIN Staff st ON lib.StaffId = st.id
JOIN User u ON st.UserId = u.id
JOIN ImportDetail imd ON di.id = imd.DocumentImportId
JOIN Document d ON imd.DocumentId = d.id;

-- View: Thông tin thẻ bạn đọc đầy đủ
CREATE OR REPLACE VIEW vw_ReaderCardInfo AS
SELECT 
    rc.id AS cardId,
    rc.ngayLap,
    rc.ngayHetHan,
    rc.loaiThe,
    u.id AS userId,
    u.ten AS tenBanDoc,
    u.email,
    u.dienThoai,
    u.diaChi,
    r.id AS readerId,
    CASE 
        WHEN rc.ngayHetHan < CURDATE() THEN 'expired'
        WHEN rc.ngayHetHan >= CURDATE() THEN 'active'
    END AS trangThai
FROM ReaderCard rc
JOIN Reader r ON rc.ReaderId = r.id
JOIN User u ON r.UserId = u.id;

-- View: Thống kê mượn trả
CREATE OR REPLACE VIEW vw_BorrowReturnStats AS
SELECT 
    br.id AS borrowReturnId,
    br.ngayMuon,
    br.ngayHenTra,
    br.ngayTraThuc,
    u.ten AS tenBanDoc,
    lib_user.ten AS tenThuThu,
    COUNT(lsd.id) AS soLuongSach,
    CASE 
        WHEN br.ngayTraThuc IS NULL AND br.ngayHenTra < CURDATE() THEN 'overdue'
        WHEN br.ngayTraThuc IS NULL THEN 'borrowing'
        WHEN br.ngayTraThuc > br.ngayHenTra THEN 'returned_late'
        ELSE 'returned_ontime'
    END AS trangThai
FROM BorrowReturn br
JOIN Reader r ON br.ReaderId = r.id
JOIN User u ON r.UserId = u.id
JOIN Librarian lib ON br.LibrarianId = lib.id
JOIN Staff st ON lib.StaffId = st.id
JOIN User lib_user ON st.UserId = lib_user.id
LEFT JOIN LoanSlipDetail lsd ON br.id = lsd.BorrowReturnId
GROUP BY br.id, br.ngayMuon, br.ngayHenTra, br.ngayTraThuc, u.ten, lib_user.ten;

-- ============================================
-- Tạo Stored Procedures
-- ============================================

DELIMITER //

-- Procedure: Lấy thống kê theo nhà cung cấp theo thời gian
DROP PROCEDURE IF EXISTS sp_GetSupplierStatisticsByTime//
CREATE PROCEDURE sp_GetSupplierStatisticsByTime(
    IN p_startDate DATE,
    IN p_endDate DATE
)
BEGIN
    SELECT 
        s.id,
        s.tenNCC,
        s.diaChi,
        s.dienThoai,
        COALESCE(SUM(imd.soLuong), 0) AS tongSoLuongNhap,
        COALESCE(SUM(imd.tongTien), 0) AS tongTien
    FROM Supplier s
    LEFT JOIN DocumentImport di ON s.id = di.SupplierId
    LEFT JOIN ImportDetail imd ON di.id = imd.DocumentImportId
    WHERE di.ngayNhap BETWEEN p_startDate AND p_endDate
    GROUP BY s.id, s.tenNCC, s.diaChi, s.dienThoai
    HAVING tongTien > 0
    ORDER BY tongTien DESC;
END //

-- Procedure: Lấy chi tiết nhập theo supplier và thời gian
DROP PROCEDURE IF EXISTS sp_GetImportDetailsBySupplier//
CREATE PROCEDURE sp_GetImportDetailsBySupplier(
    IN p_supplierId INT,
    IN p_startDate DATE,
    IN p_endDate DATE
)
BEGIN
    SELECT 
        di.id AS documentImportId,
        di.ngayNhap,
        u.ten AS librarianName,
        COALESCE(SUM(imd.soLuong), 0) AS tongSoLuongNhap,
        COALESCE(SUM(imd.tongTien), 0) AS tongTien
    FROM DocumentImport di
    JOIN Librarian lib ON di.LibrarianId = lib.id
    JOIN Staff st ON lib.StaffId = st.id
    JOIN User u ON st.UserId = u.id
    LEFT JOIN ImportDetail imd ON di.id = imd.DocumentImportId
    WHERE di.SupplierId = p_supplierId
      AND di.ngayNhap BETWEEN p_startDate AND p_endDate
    GROUP BY di.id, di.ngayNhap, u.ten
    ORDER BY di.ngayNhap DESC;
END //

-- Procedure: Tạo thẻ bạn đọc mới
DROP PROCEDURE IF EXISTS sp_CreateReaderCard//
CREATE PROCEDURE sp_CreateReaderCard(
    IN p_readerId INT,
    IN p_loaiThe VARCHAR(50),
    IN p_soThang INT,
    OUT p_cardId INT
)
BEGIN
    DECLARE v_ngayLap DATE;
    DECLARE v_ngayHetHan DATE;
    
    SET v_ngayLap = CURDATE();
    SET v_ngayHetHan = DATE_ADD(v_ngayLap, INTERVAL p_soThang MONTH);
    
    INSERT INTO ReaderCard (ngayLap, ngayHetHan, loaiThe, ReaderId)
    VALUES (v_ngayLap, v_ngayHetHan, p_loaiThe, p_readerId);
    
    SET p_cardId = LAST_INSERT_ID();
END //

DELIMITER ;

-- ============================================
-- Queries để test
-- ============================================

-- Test 1: Xem tất cả user
SELECT * FROM User;

-- Test 2: Xem thống kê nhà cung cấp
SELECT * FROM vw_SupplierStatistics;

-- Test 3: Xem chi tiết nhập hàng
SELECT * FROM vw_ImportDetailFull;

-- Test 4: Xem thông tin thẻ bạn đọc
SELECT * FROM vw_ReaderCardInfo;

-- Test 5: Xem thống kê mượn trả
SELECT * FROM vw_BorrowReturnStats;

-- Test 6: Test stored procedure - Thống kê theo thời gian
CALL sp_GetSupplierStatisticsByTime('2024-01-01', '2024-12-31');

-- Test 7: Test stored procedure - Chi tiết nhập theo supplier
CALL sp_GetImportDetailsBySupplier(1, '2024-01-01', '2024-12-31');

-- Test 8: Xem thẻ bạn đọc đang hoạt động
SELECT * FROM vw_ReaderCardInfo WHERE trangThai = 'active';

-- Test 9: Xem sách đang được mượn
SELECT 
    lsd.id,
    d.ten AS tenSach,
    dc.id AS maBanSao,
    u.ten AS tenBanDoc,
    br.ngayMuon,
    br.ngayHenTra,
    DATEDIFF(CURDATE(), br.ngayHenTra) AS soNgayTre
FROM LoanSlipDetail lsd
JOIN DocumentCopy dc ON lsd.DocumentCopyId = dc.id
JOIN Document d ON dc.DocumentId = d.id
JOIN BorrowReturn br ON lsd.BorrowReturnId = br.id
JOIN Reader r ON br.ReaderId = r.id
JOIN User u ON r.UserId = u.id
WHERE lsd.trangThai = 'borrowed' AND br.ngayTraThuc IS NULL;

-- Test 10: Thống kê sách theo trạng thái
SELECT 
    d.id,
    d.ten,
    d.tacGia,
    COUNT(dc.id) AS tongSoBanSao,
    SUM(CASE WHEN dc.trangThai = 'available' THEN 1 ELSE 0 END) AS sanSang,
    SUM(CASE WHEN dc.trangThai = 'borrowed' THEN 1 ELSE 0 END) AS dangMuon,
    SUM(CASE WHEN dc.trangThai = 'damaged' THEN 1 ELSE 0 END) AS hỏng,
    SUM(CASE WHEN dc.trangThai = 'lost' THEN 1 ELSE 0 END) AS mat
FROM Document d
LEFT JOIN DocumentCopy dc ON d.id = dc.DocumentId
GROUP BY d.id, d.ten, d.tacGia
ORDER BY d.ten;

-- ============================================
-- END OF SCRIPT
-- ============================================

