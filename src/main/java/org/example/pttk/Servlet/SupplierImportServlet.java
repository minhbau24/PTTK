package org.example.pttk.Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.pttk.dao.DocumentImportStatisticsDAO;
import org.example.pttk.model.DocumentImportStatistics;
import org.example.pttk.model.User;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "supplierImportServlet", value = "/supplier-import")
public class SupplierImportServlet extends HttpServlet {

    private DocumentImportStatisticsDAO documentImportStatisticsDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        documentImportStatisticsDAO = new DocumentImportStatisticsDAO();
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

        String supplierIdStr = request.getParameter("supplierId");
        String supplierName = request.getParameter("supplierName");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");

        try {
            int supplierId = Integer.parseInt(supplierIdStr);
            // Trim để loại bỏ khoảng trắng thừa
            LocalDate startDate = LocalDate.parse(startDateStr.trim());
            LocalDate endDate = LocalDate.parse(endDateStr.trim());

            // Lấy danh sách thống kê nhập hàng (sẽ đổi tên method và logic)
            List<DocumentImportStatistics> importList = documentImportStatisticsDAO.getBySupplierId(supplierId,
                    startDate, endDate);

            // Tính tổng tiền
            double totalValue = 0.0;

            if (importList != null && !importList.isEmpty()) {
                totalValue = importList.stream()
                        .mapToDouble(DocumentImportStatistics::getTongTien)
                        .sum();
            } else {
                request.setAttribute("infoMessage", "Không có dữ liệu nhập hàng trong khoảng thời gian này!");
            }

            // Sử dụng supplierName từ tham số, nếu null thì dùng "N/A"
            if (supplierName == null || supplierName.isEmpty()) {
                supplierName = "N/A";
            }

            request.setAttribute("importList", importList);
            request.setAttribute("supplierName", supplierName);
            request.setAttribute("totalValue", totalValue);
            request.setAttribute("supplierId", supplierId);
            request.setAttribute("startDate", startDateStr);
            request.setAttribute("endDate", endDateStr);
            request.getRequestDispatcher("/supplierImportView.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Lỗi khi xử lý dữ liệu: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/supplier-import-statistic");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
