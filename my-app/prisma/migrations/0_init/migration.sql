-- CreateTable
CREATE TABLE `NguoiDung` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `email` VARCHAR(100) NOT NULL,
    `matKhau` VARCHAR(100) NOT NULL,
    `hoTen` VARCHAR(255) NULL,
    `soDienThoai` VARCHAR(15) NULL,
    `trangThai` BOOLEAN NOT NULL DEFAULT true,

    UNIQUE INDEX `NguoiDung_email_key`(`email`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `VaiTro` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenVaiTro` VARCHAR(100) NOT NULL,

    UNIQUE INDEX `VaiTro_tenVaiTro_key`(`tenVaiTro`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `NguoiDung_VaiTro` (
    `idNguoiDung` INTEGER NOT NULL,
    `idVaiTro` INTEGER NOT NULL,

    PRIMARY KEY (`idNguoiDung`, `idVaiTro`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `QuyenHan` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenQuyen` VARCHAR(100) NOT NULL,
    `moTa` VARCHAR(255) NULL,

    UNIQUE INDEX `QuyenHan_tenQuyen_key`(`tenQuyen`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `VaiTro_QuyenHan` (
    `idVaiTro` INTEGER NOT NULL,
    `idQuyenHan` INTEGER NOT NULL,

    PRIMARY KEY (`idQuyenHan`, `idVaiTro`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ThongBao` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tieuDe` VARCHAR(255) NOT NULL,
    `noiDung` TEXT NOT NULL,
    `ngayTao` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `idNguoiDung` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DiaChi` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenNguoiNhan` VARCHAR(255) NOT NULL,
    `soDienThoai` VARCHAR(15) NOT NULL,
    `diaChiChiTiet` VARCHAR(255) NOT NULL,
    `idNguoiDung` INTEGER NOT NULL,
    `phuongXaCode` VARCHAR(20) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `TinhThanh` (
    `code` VARCHAR(20) NOT NULL,
    `tenTinh` VARCHAR(100) NOT NULL,
    `tenDayDu` VARCHAR(200) NOT NULL,

    PRIMARY KEY (`code`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `QuanHuyen` (
    `code` VARCHAR(20) NOT NULL,
    `tenQuan` VARCHAR(100) NOT NULL,
    `tenDayDu` VARCHAR(200) NOT NULL,
    `tinhThanhCode` VARCHAR(20) NOT NULL,

    PRIMARY KEY (`code`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `PhuongXa` (
    `code` VARCHAR(20) NOT NULL,
    `tenPhuong` VARCHAR(100) NOT NULL,
    `tenDayDu` VARCHAR(200) NOT NULL,
    `quanCode` VARCHAR(20) NOT NULL,

    PRIMARY KEY (`code`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Banner` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tieuDe` VARCHAR(255) NOT NULL,
    `hinhAnhUrl` VARCHAR(255) NOT NULL,
    `linkUrl` VARCHAR(255) NULL,
    `viTri` VARCHAR(50) NULL,
    `trangThai` BOOLEAN NOT NULL DEFAULT true,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DanhGia` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `soSao` INTEGER NOT NULL,
    `noiDung` TEXT NULL,
    `ngayTao` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `idNguoiDung` INTEGER NOT NULL,
    `idSanPham` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `NhaCungCap` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenNhaCungCap` VARCHAR(150) NOT NULL,
    `soDienThoai` VARCHAR(15) NULL,
    `email` VARCHAR(100) NULL,
    `diaChi` TEXT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DanhMuc` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenDanhMuc` VARCHAR(100) NOT NULL,
    `moTa` TEXT NULL,
    `danhMucChaId` INTEGER NULL,

    UNIQUE INDEX `DanhMuc_tenDanhMuc_key`(`tenDanhMuc`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ThuongHieu` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenThuongHieu` VARCHAR(100) NOT NULL,
    `logoUrl` VARCHAR(255) NULL,

    UNIQUE INDEX `ThuongHieu_tenThuongHieu_key`(`tenThuongHieu`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `SanPham` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenSanPham` VARCHAR(255) NOT NULL,
    `moTa` TEXT NULL,
    `trangThai` VARCHAR(50) NOT NULL,
    `idDanhMuc` INTEGER NOT NULL,
    `idThuongHieu` INTEGER NOT NULL,
    `idNhaCungCap` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `HinhAnhSanPham` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `url` VARCHAR(255) NOT NULL,
    `idSanPham` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ThuocTinh` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenThuocTinh` VARCHAR(100) NOT NULL,

    UNIQUE INDEX `ThuocTinh_tenThuocTinh_key`(`tenThuocTinh`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `GiaTriThuocTinh` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `giaTri` VARCHAR(255) NOT NULL,
    `idThuocTinh` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `BienTheSanPham` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `maVach` VARCHAR(100) NOT NULL,
    `giaBan` DECIMAL(10, 2) NOT NULL,
    `giaKhuyenMai` DECIMAL(10, 2) NULL,
    `idSanPham` INTEGER NOT NULL,

    UNIQUE INDEX `BienTheSanPham_maVach_key`(`maVach`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `BienThe_ThuocTinh` (
    `idGiaTriThuocTinh` INTEGER NOT NULL,
    `idBienTheSanPham` INTEGER NOT NULL,

    PRIMARY KEY (`idGiaTriThuocTinh`, `idBienTheSanPham`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ChiNhanh` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenChiNhanh` VARCHAR(150) NOT NULL,
    `diaChi` TEXT NULL,
    `soDienThoai` VARCHAR(15) NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Kho` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenKho` VARCHAR(100) NOT NULL,
    `idChiNhanh` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ViTriTrongKho` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenViTri` VARCHAR(100) NOT NULL,
    `moTa` TEXT NULL,
    `idKho` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `TonKho` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `soLuongTonKho` INTEGER NOT NULL,
    `idBienTheSanPham` INTEGER NOT NULL,
    `idViTriTrongKho` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `GioHang` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `idNguoiDung` INTEGER NOT NULL,

    UNIQUE INDEX `GioHang_idNguoiDung_key`(`idNguoiDung`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ChiTietGioHang` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `soLuong` INTEGER NOT NULL,
    `idGioHang` INTEGER NOT NULL,
    `idBienTheSanPham` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DonHang` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenNguoiNhan` VARCHAR(100) NOT NULL,
    `soDienThoaiGiao` VARCHAR(15) NOT NULL,
    `diaChiGiaoHang` TEXT NOT NULL,
    `trangThai` VARCHAR(50) NOT NULL DEFAULT 'CHO_XAC_NHAN',
    `tongTien` DECIMAL(12, 2) NOT NULL,
    `phiShip` DECIMAL(10, 2) NOT NULL DEFAULT 0,
    `ngayDat` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `idNguoiDung` INTEGER NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ChiTietDonHang` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `soLuong` INTEGER NOT NULL,
    `donGia` DECIMAL(12, 2) NOT NULL,
    `idDonHang` INTEGER NOT NULL,
    `idBienTheSanPham` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `LichSuDonHang` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `trangThaiMoi` VARCHAR(50) NOT NULL,
    `ghiChu` TEXT NULL,
    `thoiGian` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `idDonHang` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `PhuongThucThanhToan` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenPhuongThuc` VARCHAR(100) NOT NULL,
    `trangThai` BOOLEAN NOT NULL DEFAULT true,

    UNIQUE INDEX `PhuongThucThanhToan_tenPhuongThuc_key`(`tenPhuongThuc`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `GiaoDich` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `soTien` DECIMAL(12, 2) NOT NULL,
    `trangThai` VARCHAR(50) NOT NULL,
    `maGiaoDich` VARCHAR(100) NULL,
    `ngayGiaoDich` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `idDonHang` INTEGER NOT NULL,
    `idPhuongThucThanhToan` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DonViVanChuyen` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `tenDonVi` VARCHAR(100) NOT NULL,
    `website` VARCHAR(255) NULL,

    UNIQUE INDEX `DonViVanChuyen_tenDonVi_key`(`tenDonVi`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `GiaoHang` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `maGiaoHang` VARCHAR(100) NOT NULL,
    `trangThaiGiaoHang` VARCHAR(50) NOT NULL,
    `idDonHang` INTEGER NOT NULL,
    `idDonViVanChuyen` INTEGER NOT NULL,

    UNIQUE INDEX `GiaoHang_maGiaoHang_key`(`maGiaoHang`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `YeuCauTraHang` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `maYeuCau` VARCHAR(50) NOT NULL,
    `lyDo` TEXT NOT NULL,
    `hinhAnhMinhHoa` TEXT NULL,
    `trangThai` VARCHAR(50) NOT NULL DEFAULT 'CHO_DUYET',
    `huongGiaiQuyet` VARCHAR(50) NOT NULL,
    `ngayTao` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `ngayCapNhat` DATETIME(3) NOT NULL,
    `idDonHang` INTEGER NOT NULL,
    `idNguoiDung` INTEGER NOT NULL,

    UNIQUE INDEX `YeuCauTraHang_maYeuCau_key`(`maYeuCau`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ChiTietTraHang` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `soLuong` INTEGER NOT NULL,
    `idYeuCau` INTEGER NOT NULL,
    `idBienTheSanPham` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `MaGiamGia` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `maCode` VARCHAR(50) NOT NULL,
    `loaiGiam` VARCHAR(20) NOT NULL,
    `giaTri` DECIMAL(10, 2) NOT NULL,
    `ngayBatDau` DATETIME(3) NOT NULL,
    `ngayKetThuc` DATETIME(3) NOT NULL,
    `soLuongToiDa` INTEGER NOT NULL,
    `dieuKienDonToiThieu` DECIMAL(12, 2) NOT NULL DEFAULT 0,
    `trangThai` BOOLEAN NOT NULL DEFAULT true,

    UNIQUE INDEX `MaGiamGia_maCode_key`(`maCode`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `MaGiamGia_DonHang` (
    `idDonHang` INTEGER NOT NULL,
    `idMaGiamGia` INTEGER NOT NULL,

    PRIMARY KEY (`idDonHang`, `idMaGiamGia`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `NguoiDung_VaiTro` ADD CONSTRAINT `NguoiDung_VaiTro_idNguoiDung_fkey` FOREIGN KEY (`idNguoiDung`) REFERENCES `NguoiDung`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `NguoiDung_VaiTro` ADD CONSTRAINT `NguoiDung_VaiTro_idVaiTro_fkey` FOREIGN KEY (`idVaiTro`) REFERENCES `VaiTro`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `VaiTro_QuyenHan` ADD CONSTRAINT `VaiTro_QuyenHan_idVaiTro_fkey` FOREIGN KEY (`idVaiTro`) REFERENCES `VaiTro`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `VaiTro_QuyenHan` ADD CONSTRAINT `VaiTro_QuyenHan_idQuyenHan_fkey` FOREIGN KEY (`idQuyenHan`) REFERENCES `QuyenHan`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ThongBao` ADD CONSTRAINT `ThongBao_idNguoiDung_fkey` FOREIGN KEY (`idNguoiDung`) REFERENCES `NguoiDung`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DiaChi` ADD CONSTRAINT `DiaChi_idNguoiDung_fkey` FOREIGN KEY (`idNguoiDung`) REFERENCES `NguoiDung`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DiaChi` ADD CONSTRAINT `DiaChi_phuongXaCode_fkey` FOREIGN KEY (`phuongXaCode`) REFERENCES `PhuongXa`(`code`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `QuanHuyen` ADD CONSTRAINT `QuanHuyen_tinhThanhCode_fkey` FOREIGN KEY (`tinhThanhCode`) REFERENCES `TinhThanh`(`code`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PhuongXa` ADD CONSTRAINT `PhuongXa_quanCode_fkey` FOREIGN KEY (`quanCode`) REFERENCES `QuanHuyen`(`code`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DanhGia` ADD CONSTRAINT `DanhGia_idNguoiDung_fkey` FOREIGN KEY (`idNguoiDung`) REFERENCES `NguoiDung`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DanhGia` ADD CONSTRAINT `DanhGia_idSanPham_fkey` FOREIGN KEY (`idSanPham`) REFERENCES `SanPham`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DanhMuc` ADD CONSTRAINT `DanhMuc_danhMucChaId_fkey` FOREIGN KEY (`danhMucChaId`) REFERENCES `DanhMuc`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SanPham` ADD CONSTRAINT `SanPham_idDanhMuc_fkey` FOREIGN KEY (`idDanhMuc`) REFERENCES `DanhMuc`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SanPham` ADD CONSTRAINT `SanPham_idThuongHieu_fkey` FOREIGN KEY (`idThuongHieu`) REFERENCES `ThuongHieu`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SanPham` ADD CONSTRAINT `SanPham_idNhaCungCap_fkey` FOREIGN KEY (`idNhaCungCap`) REFERENCES `NhaCungCap`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `HinhAnhSanPham` ADD CONSTRAINT `HinhAnhSanPham_idSanPham_fkey` FOREIGN KEY (`idSanPham`) REFERENCES `SanPham`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `GiaTriThuocTinh` ADD CONSTRAINT `GiaTriThuocTinh_idThuocTinh_fkey` FOREIGN KEY (`idThuocTinh`) REFERENCES `ThuocTinh`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BienTheSanPham` ADD CONSTRAINT `BienTheSanPham_idSanPham_fkey` FOREIGN KEY (`idSanPham`) REFERENCES `SanPham`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BienThe_ThuocTinh` ADD CONSTRAINT `BienThe_ThuocTinh_idGiaTriThuocTinh_fkey` FOREIGN KEY (`idGiaTriThuocTinh`) REFERENCES `GiaTriThuocTinh`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BienThe_ThuocTinh` ADD CONSTRAINT `BienThe_ThuocTinh_idBienTheSanPham_fkey` FOREIGN KEY (`idBienTheSanPham`) REFERENCES `BienTheSanPham`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Kho` ADD CONSTRAINT `Kho_idChiNhanh_fkey` FOREIGN KEY (`idChiNhanh`) REFERENCES `ChiNhanh`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ViTriTrongKho` ADD CONSTRAINT `ViTriTrongKho_idKho_fkey` FOREIGN KEY (`idKho`) REFERENCES `Kho`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `TonKho` ADD CONSTRAINT `TonKho_idBienTheSanPham_fkey` FOREIGN KEY (`idBienTheSanPham`) REFERENCES `BienTheSanPham`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `TonKho` ADD CONSTRAINT `TonKho_idViTriTrongKho_fkey` FOREIGN KEY (`idViTriTrongKho`) REFERENCES `ViTriTrongKho`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `GioHang` ADD CONSTRAINT `GioHang_idNguoiDung_fkey` FOREIGN KEY (`idNguoiDung`) REFERENCES `NguoiDung`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ChiTietGioHang` ADD CONSTRAINT `ChiTietGioHang_idGioHang_fkey` FOREIGN KEY (`idGioHang`) REFERENCES `GioHang`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ChiTietGioHang` ADD CONSTRAINT `ChiTietGioHang_idBienTheSanPham_fkey` FOREIGN KEY (`idBienTheSanPham`) REFERENCES `BienTheSanPham`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DonHang` ADD CONSTRAINT `DonHang_idNguoiDung_fkey` FOREIGN KEY (`idNguoiDung`) REFERENCES `NguoiDung`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ChiTietDonHang` ADD CONSTRAINT `ChiTietDonHang_idDonHang_fkey` FOREIGN KEY (`idDonHang`) REFERENCES `DonHang`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ChiTietDonHang` ADD CONSTRAINT `ChiTietDonHang_idBienTheSanPham_fkey` FOREIGN KEY (`idBienTheSanPham`) REFERENCES `BienTheSanPham`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `LichSuDonHang` ADD CONSTRAINT `LichSuDonHang_idDonHang_fkey` FOREIGN KEY (`idDonHang`) REFERENCES `DonHang`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `GiaoDich` ADD CONSTRAINT `GiaoDich_idDonHang_fkey` FOREIGN KEY (`idDonHang`) REFERENCES `DonHang`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `GiaoDich` ADD CONSTRAINT `GiaoDich_idPhuongThucThanhToan_fkey` FOREIGN KEY (`idPhuongThucThanhToan`) REFERENCES `PhuongThucThanhToan`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `GiaoHang` ADD CONSTRAINT `GiaoHang_idDonHang_fkey` FOREIGN KEY (`idDonHang`) REFERENCES `DonHang`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `GiaoHang` ADD CONSTRAINT `GiaoHang_idDonViVanChuyen_fkey` FOREIGN KEY (`idDonViVanChuyen`) REFERENCES `DonViVanChuyen`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `YeuCauTraHang` ADD CONSTRAINT `YeuCauTraHang_idDonHang_fkey` FOREIGN KEY (`idDonHang`) REFERENCES `DonHang`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `YeuCauTraHang` ADD CONSTRAINT `YeuCauTraHang_idNguoiDung_fkey` FOREIGN KEY (`idNguoiDung`) REFERENCES `NguoiDung`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ChiTietTraHang` ADD CONSTRAINT `ChiTietTraHang_idYeuCau_fkey` FOREIGN KEY (`idYeuCau`) REFERENCES `YeuCauTraHang`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ChiTietTraHang` ADD CONSTRAINT `ChiTietTraHang_idBienTheSanPham_fkey` FOREIGN KEY (`idBienTheSanPham`) REFERENCES `BienTheSanPham`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `MaGiamGia_DonHang` ADD CONSTRAINT `MaGiamGia_DonHang_idDonHang_fkey` FOREIGN KEY (`idDonHang`) REFERENCES `DonHang`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `MaGiamGia_DonHang` ADD CONSTRAINT `MaGiamGia_DonHang_idMaGiamGia_fkey` FOREIGN KEY (`idMaGiamGia`) REFERENCES `MaGiamGia`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

