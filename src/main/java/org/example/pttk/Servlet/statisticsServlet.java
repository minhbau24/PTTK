package org.example.pttk.Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.pttk.model.User;

import java.io.IOException;

@WebServlet(name = "statisticsServlet", value = "/statistics")
public class statisticsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Kiểm tra đăng nhập
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Kiểm tra quyền admin
        User user = (User) session.getAttribute("user");
        String vaiTro = user.getVaiTro();
        if (vaiTro == null || !(vaiTro.equalsIgnoreCase("admin")|| vaiTro.equalsIgnoreCase("manager"))) {
            request.setAttribute("errorMessage", "Bạn không có quyền truy cập chức năng này! Chỉ Admin mới được phép.");
            request.getRequestDispatcher("/error403.jsp").forward(request, response);
            return;
        }

        // Hiển thị trang chính - Chọn loại thống kê
        request.getRequestDispatcher("/reportView.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
