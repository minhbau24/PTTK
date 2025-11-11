package org.example.pttk.dao;

import org.example.pttk.model.ReaderCard;

import java.sql.Date;
import java.sql.PreparedStatement;

public class ReaderCardDAO extends DAO {
    public ReaderCardDAO() {
        super();
    }

    public boolean CreateReaderCard(ReaderCard readerCard) {
        String sql = "INSERT INTO ReaderCard (ngayTao, ngayHetHan, trangThai, Readerid) VALUES (?, ?, ?, ?)";

        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setDate(1, new Date(readerCard.getNgayTao().getTime()));
            ps.setDate(2, new Date(readerCard.getNgayHetHan().getTime()));
            ps.setString(3, readerCard.getTrangThai());
            ps.setInt(4, readerCard.getReaderId());

            System.out.println(ps);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            System.err.println(e.getMessage());
            return false;
        }
    }
}
