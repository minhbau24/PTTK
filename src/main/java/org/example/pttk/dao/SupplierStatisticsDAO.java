package org.example.pttk.dao;

import org.example.pttk.model.SupplierStatistics;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class SupplierStatisticsDAO extends DAO{
    public SupplierStatisticsDAO() {
        super();
    }

    public List<SupplierStatistics> getByTime(LocalDate start, LocalDate end) {
        String sql = """
                SELECT s.id, s.tenNCC, s.diaChi, s.dienThoai,
                SUM(imd.soLuong) AS soLuongNhap,
                SUM(imd.tongTien) AS tongTien
                FROM Supplier s
                JOIN DocumentImport i on s.id = i.supplierId
                JOIN ImportDetail imd on i.id = imd.DocumentImportId
                WHERE i.ngayNhap BETWEEN ? AND ?
                GROUP BY s.id, s.tenNCC, s.diaChi, s.dienThoai
                """;
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, start.toString());
            ps.setString(2, end.toString());
            ResultSet rs = ps.executeQuery();

            List<SupplierStatistics> list = new ArrayList<>();
            while (rs.next()) {
                SupplierStatistics s = new SupplierStatistics();

                s.setId(rs.getInt("id"));
                s.setTenNCC(rs.getString("tenNCC"));
                s.setDiaChi(rs.getString("diaChi"));
                s.setDienThoai(rs.getString("dienThoai"));
                s.setTongSoLuongNhap(rs.getInt("soLuongNhap"));
                s.setTongTien(rs.getFloat("tongTien"));
                list.add(s);
            }
            return list;
        } catch (SQLException e) {
            System.out.println(e.getMessage());
            e.printStackTrace();
        }
        return null;
    }
}
