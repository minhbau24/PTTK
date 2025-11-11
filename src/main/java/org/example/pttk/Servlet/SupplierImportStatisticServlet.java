package org.example.pttk.Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.pttk.dao.SupplierStatisticsDAO;
import org.example.pttk.model.SupplierStatistics;
import org.example.pttk.model.User;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "supplierImportStatisticServlet", value = "/supplier-import-statistic")
public class SupplierImportStatisticServlet extends HttpServlet {

    private SupplierStatisticsDAO supplierStatisticsDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        supplierStatisticsDAO = new SupplierStatisticsDAO();
    }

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
        if (vaiTro == null || !(vaiTro.equalsIgnoreCase("admin") || vaiTro.equalsIgnoreCase("manager"))) {
            request.setAttribute("errorMessage", "Bạn không có quyền truy cập chức năng này! Chỉ Admin mới được phép.");
            request.getRequestDispatcher("/error403.jsp").forward(request, response);
            return;
        }

        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");

        // Nếu chưa có ngày, dùng mặc định từ 01/01/2000 đến hôm nay
        LocalDate startDate;
        LocalDate endDate;

        if (startDateStr == null || startDateStr.isEmpty() || endDateStr == null || endDateStr.isEmpty()) {
            startDate = LocalDate.of(2000, 1, 1);
            endDate = LocalDate.now();
            startDateStr = startDate.toString();
            endDateStr = endDate.toString();
        } else {
            try {
                startDate = LocalDate.parse(startDateStr);
                endDate = LocalDate.parse(endDateStr);

                // Validate ngày
                if (startDate.isAfter(endDate)) {
                    request.setAttribute("errorMessage", "Ngày bắt đầu phải trước ngày kết thúc!");
                    startDate = LocalDate.of(2000, 1, 1);
                    endDate = LocalDate.now();
                    startDateStr = startDate.toString();
                    endDateStr = endDate.toString();
                }
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Định dạng ngày không hợp lệ!");
                startDate = LocalDate.of(2000, 1, 1);
                endDate = LocalDate.now();
                startDateStr = startDate.toString();
                endDateStr = endDate.toString();
            }
        }

        try {
            // Lấy danh sách thống kê
            List<SupplierStatistics> statistics = supplierStatisticsDAO.getByTime(startDate, endDate);

            if (statistics == null || statistics.isEmpty()) {
                request.setAttribute("infoMessage", "Không có dữ liệu trong khoảng thời gian này!");
            }

            request.setAttribute("statistics", statistics);
            request.setAttribute("startDate", startDateStr);
            request.setAttribute("endDate", endDateStr);
            request.getRequestDispatcher("/supplierImportStatisticView.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Lỗi khi xử lý dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/supplierImportStatisticView.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
