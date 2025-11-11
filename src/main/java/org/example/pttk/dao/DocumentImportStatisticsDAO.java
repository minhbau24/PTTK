package org.example.pttk.dao;

import org.example.pttk.model.DocumentImportStatistics;
import org.example.pttk.model.Librarian;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class DocumentImportStatisticsDAO extends DAO {
    public DocumentImportStatisticsDAO() {
        super();
    }

    public List<DocumentImportStatistics> getBySupplierId(int supplierId, LocalDate start, LocalDate end) {
        String sql = """
                SELECT
                    di.id,
                    di.ngayNhap,
                    di.SupplierId,
                    di.librarianId,
                    SUM(imd.soLuong) AS TongSoLuongNhap,
                    SUM(imd.tongTien) AS TongTienNhap
                FROM DocumentImport di
                JOIN ImportDetail imd ON di.id = imd.DocumentImportId
                WHERE di.SupplierId = ?
                  AND di.ngayNhap BETWEEN ? AND ?
                GROUP BY di.id, di.ngayNhap, di.SupplierId, di.librarianId
                ORDER BY di.ngayNhap DESC;
                """;
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, supplierId);
            ps.setString(2, start.toString());
            ps.setString(3, end.toString());
            ResultSet rs = ps.executeQuery();

            List<DocumentImportStatistics> list = new ArrayList<>();
            while (rs.next()) {
                DocumentImportStatistics d = new DocumentImportStatistics();
                d.setId(rs.getInt("id"));
                d.setNgayNhap(rs.getDate("ngayNhap"));
                d.setTongTien(rs.getFloat("TongTienNhap"));
                d.setTongSoLuongNhap(rs.getInt("TongSoLuongNhap"));

                Librarian librarian = new Librarian();
                librarian.setId(rs.getInt("LibrarianId"));
                d.setLibrarian(librarian);

                list.add(d);
            }
            return list;
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
        return null;
    }
}
