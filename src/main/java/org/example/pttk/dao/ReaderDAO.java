package org.example.pttk.dao;

import org.example.pttk.model.Reader;

import java.sql.PreparedStatement;

public class ReaderDAO extends DAO {
    public ReaderDAO() {
        super();
    }

    public boolean UpdateReader(Reader reader) {
        String sql = "UPDATE user SET ten = ?, email = ?, diaChi = ?, ngaySinh = ?, dienThoai = ? WHERE id = ?";

        try {
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, reader.getTen());
            ps.setString(2, reader.getEmail());
            ps.setString(3, reader.getDiaChi());

            if (reader.getNgaySinh() != null) {
                ps.setDate(4, new java.sql.Date(reader.getNgaySinh().getTime()));
            } else {
                ps.setDate(4, null);
            }
            ps.setString(5, reader.getDienThoai());
            ps.setInt(6, reader.getId());

            int rowsAffected = ps.executeUpdate();

            return rowsAffected > 0;
        } catch (Exception e) {
            System.err.println(e.getMessage());
            return false;
        }
    }
}
