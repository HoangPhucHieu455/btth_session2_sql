 CREATE DATABASE btth;
 USER btth;
 CREATE TABLE BOOK (
    MaSach CHAR(5) PRIMARY KEY,                -- Mã sách cố định 5 ký tự
    TenSach VARCHAR(200) NOT NULL,             -- Tên sách, không được để trống
    SoLuong INT NOT NULL CHECK (SoLuong >= 0), -- Số lượng, không âm
    GiaThue DECIMAL(10,2) NOT NULL DEFAULT 5000 -- Giá thuê, mặc định 5000
);
ALTER TABLE BOOK
ADD NgayNhap DATE;
CREATE TABLE BORROW_BOOKS (
    MaMuon INT PRIMARY KEY AUTO_INCREMENT,     -- Mã mượn, tự tăng
    MaSach CHAR(5) NOT NULL,                   -- Mã sách, liên kết với BOOK
    NgayMuon DATE NOT NULL DEFAULT CURRENT_DATE, -- Ngày mượn, mặc định ngày hiện tại
    FOREIGN KEY (MaSach) REFERENCES BOOK(MaSach)
);
