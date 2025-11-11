package org.example.pttk.dao;

import org.example.pttk.model.Librarian;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class LibrarianDAO extends DAO {
    public LibrarianDAO() {
        super();
    }

    public Librarian getById(int id) {
        String sql = """
                SELECT u.id AS userId, u.ten
                FROM Librarian l
                JOIN Staff s ON l.id = s.id
                JOIN User u ON s.userId = u.id
                WHERE l.id = ?
                """;

        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Librarian librarian = new Librarian();
                librarian.setId(id);
                librarian.setTen(rs.getString("ten"));
                return librarian;
            }
        } catch (SQLException e) {
            System.out.println("SQLException: " + e.getMessage());
        }
        return null;
    }
}
