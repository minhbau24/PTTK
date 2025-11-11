package org.example.pttk.dao;

import org.example.pttk.model.Document;
import org.example.pttk.model.ImportDetail;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ImportDetailDAO extends DAO{
    public ImportDetailDAO(){
        super();
    }

    public List<ImportDetail> getByDocumentImportId(Integer documentImportId) {
        String sql = """
                SELECT
                    imd.soLuong,
                    imd.donGia,
                    imd.tongTien,
                    d.id AS documentId,
                    d.ten AS documentName
                FROM ImportDetail imd
                JOIN Document d ON imd.DocumentId = d.id
                WHERE imd.DocumentImportId = ?
                """;
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, documentImportId);
            ResultSet rs = ps.executeQuery();

            List<ImportDetail> list = new ArrayList<ImportDetail>();
            while (rs.next()) {
                ImportDetail d = new ImportDetail();
                d.setSoLuong(rs.getInt("imd.soLuong"));
                d.setDonGia(rs.getFloat("imd.donGia"));
                d.setTongTien(rs.getFloat("imd.tongTien"));

                Document document = new Document();
                document.setId(rs.getInt("documentId"));
                document.setTen(rs.getString("documentName"));
                d.setDocument(document);
                list.add(d);
            }
            return list;
        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
        return null;
    }
}
