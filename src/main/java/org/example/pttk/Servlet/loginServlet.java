package org.example.pttk.Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.pttk.dao.UserDAO;
import org.example.pttk.model.User;

import java.io.IOException;

@WebServlet(name = "loginServlet", value = "/login")
public class loginServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Hiển thị trang đăng nhập
        request.getRequestDispatcher("/loginView.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String taiKhoan = request.getParameter("taiKhoan");
        String matKhau = request.getParameter("matKhau");

        // Kiểm tra dữ liệu đầu vào
        if (taiKhoan == null || taiKhoan.trim().isEmpty() ||
                matKhau == null || matKhau.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Vui lòng nhập đầy đủ tài khoản và mật khẩu!");
            request.getRequestDispatcher("/loginView.jsp").forward(request, response);
            return;
        }

        // Thực hiện đăng nhập
        User user = userDAO.login(taiKhoan, matKhau);

        if (user != null) {
            // Đăng nhập thành công
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("taiKhoan", user.getTaiKhoan());
            session.setAttribute("vaiTro", user.getVaiTro());
            session.setAttribute("ten", user.getTen());

            // Chuyển hướng theo vai trò
            String vaiTro = user.getVaiTro();
            if (vaiTro != null) {
                if (vaiTro.equalsIgnoreCase("reader")) {
                    // Reader -> trang đăng ký thẻ
                    response.sendRedirect(request.getContextPath() + "/MainView.jsp");
                } else if (vaiTro.equalsIgnoreCase("manager") || vaiTro.equalsIgnoreCase("admin")) {
                    // Manager/Admin -> trang thống kê
                    response.sendRedirect(request.getContextPath() + "/mainCustomerView.jsp");
                } else {
                    // Các role khác -> trang chủ mặc định
                    response.sendRedirect(request.getContextPath() + "/index.jsp");
                }
            } else {
                // Không có vai trò -> trang chủ mặc định
                response.sendRedirect(request.getContextPath() + "/index.jsp");
            }
        } else {
            // Đăng nhập thất bại
            request.setAttribute("errorMessage", "Tài khoản hoặc mật khẩu không đúng!");
            request.setAttribute("taiKhoan", taiKhoan);
            request.getRequestDispatcher("/loginView.jsp").forward(request, response);
        }
    }
}
