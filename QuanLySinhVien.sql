CREATE DATABASE IF NOT EXISTS QuanLySinhVien CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE QuanLySinhVien;

-- 1. Bảng Tài khoản (Đăng nhập)
CREATE TABLE TaiKhoan (
    TenDangNhap VARCHAR(50) PRIMARY KEY,
    MatKhau VARCHAR(50) NOT NULL,
    HoTen VARCHAR(100)
);

-- 2. Bảng Sinh viên
CREATE TABLE SinhVien (
    MaSV VARCHAR(20) PRIMARY KEY,
    HoTen VARCHAR(100) NOT NULL,
    NgaySinh DATE,
    GioiTinh VARCHAR(10),
    Lop VARCHAR(50),
    DiaChi VARCHAR(200),
    SoDienThoai VARCHAR(15)
);

-- 3. Bảng Môn học
CREATE TABLE MonHoc (
    MaMH VARCHAR(20) PRIMARY KEY,
    TenMH VARCHAR(100) NOT NULL,
    SoTinChi INT NOT NULL
);

-- 4. Bảng Điểm (Liên kết SinhVien và MonHoc)
CREATE TABLE Diem (
    MaSV VARCHAR(20),
    MaMH VARCHAR(20),
    DiemQT FLOAT,
    DiemThi FLOAT,
    PRIMARY KEY (MaSV, MaMH),
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV) ON DELETE CASCADE,
    FOREIGN KEY (MaMH) REFERENCES MonHoc(MaMH) ON DELETE CASCADE
);

-- Thêm dữ liệu mẫu để test
INSERT INTO TaiKhoan VALUES ('admin', '123456', 'Quản trị viên');

INSERT INTO SinhVien VALUES 
('SV01', 'Nguyễn Văn An', '2005-05-12', 'Nam', 'TH30.15', 'Hà Nội', '0912345678'),
('SV02', 'Trần Thị Bình', '2005-08-20', 'Nữ', 'TH30.15', 'Bắc Ninh', '0987654321');

INSERT INTO MonHoc VALUES 
('JAVA01', 'Lập trình Java', 3),
('CSDL01', 'Cơ sở dữ liệu', 3);

INSERT INTO Diem VALUES 
('SV01', 'JAVA01', 8.0, 8.5),
('SV02', 'JAVA01', 7.5, 9.0);
SELECT * FROM SinhVien;
SELECT * FROM Diem;
ALTER TABLE sinhvien ADD COLUMN lopkhoa VARCHAR(50);
ALTER TABLE sinhvien ADD COLUMN tensv VARCHAR(100);
UPDATE sinhvien SET tensv = HoTen, lopkhoa = Lop;