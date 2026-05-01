SELECT 
    KH.TenKhoaHoc, 
    GV.TenGiangVien
FROM KhoaHoc KH
LEFT JOIN GiangVien GV ON KH.MaGiangVien = GV.MaGiangVien;

SELECT 
    MaSV, 
    HoTen, 
    NgaySinh
FROM SinhVien
WHERE YEAR(NgaySinh) = 2005;

SELECT 
    SV.HoTen, 
    SV.MaSV, 
    KQ.DiemThi
FROM SinhVien SV
JOIN KetQua KQ ON SV.MaSV = KQ.MaSV
JOIN MonHoc MH ON KQ.MaMonHoc = MH.MaMonHoc
WHERE MH.TenMonHoc = N'Lập trình Web'
ORDER BY KQ.DiemThi DESC;

SELECT 
    SV.HoTen, 
    KH.TenKhoaHoc, 
    GV.TenGiangVien
FROM SinhVien SV
JOIN DangKy DK ON SV.MaSV = DK.MaSV
JOIN KhoaHoc KH ON DK.MaKhoaHoc = KH.MaKhoaHoc
LEFT JOIN GiangVien GV ON KH.MaGiangVien = GV.MaGiangVien;