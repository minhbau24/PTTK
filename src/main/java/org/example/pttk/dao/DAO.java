package org.example.pttk.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DAO {
    protected Connection con;

    public DAO() {
        String dbUrl = "jdbc:mysql://localhost:3306/pttk";
        String dbUserName = "root";
        String dbPassword = "123456";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(dbUrl, dbUserName, dbPassword);
        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("Lỗi kết nối đến db: " + e.getMessage());
        }
    }
}
