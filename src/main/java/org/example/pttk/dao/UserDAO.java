package org.example.pttk.dao;

import org.example.pttk.model.User;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO extends DAO {

    public UserDAO() {
        super();
    }

    /**
     * Kiểm tra đăng nhập người dùng
     * 
     * @param taiKhoan Tài khoản người dùng
     * @param matKhau  Mật khẩu người dùng
     * @return User nếu đăng nhập thành công, null nếu thất bại
     */
    public User login(String taiKhoan, String matKhau) {
        String sql = "SELECT * FROM User WHERE taiKhoan = ? AND matKhau = ?";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, taiKhoan);
            ps.setString(2, matKhau);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                User user = new User();
                user.setTaiKhoan(rs.getString("taiKhoan"));
                user.setMatKhau(rs.getString("matKhau"));
                user.setTen(rs.getString("ten"));
                user.setEmail(rs.getString("email"));
                user.setDienThoai(rs.getString("dienThoai"));
                user.setDiaChi(rs.getString("diaChi"));
                user.setNgaySinh(rs.getDate("ngaySinh"));
                user.setVaiTro(rs.getString("vaiTro"));
                return user;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("Lỗi khi đăng nhập: " + e.getMessage());
        }
        return null;
    }

    /**
     * Kiểm tra tài khoản đã tồn tại chưa
     * 
     * @param taiKhoan Tài khoản cần kiểm tra
     * @return true nếu tồn tại, false nếu chưa tồn tại
     */
    public boolean checkAccountExists(String taiKhoan) {
        String sql = "SELECT COUNT(*) FROM User WHERE taiKhoan = ?";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, taiKhoan);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
