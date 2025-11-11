package org.example.pttk.Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.pttk.dao.ImportDetailDAO;
import org.example.pttk.dao.LibrarianDAO;
import org.example.pttk.model.ImportDetail;
import org.example.pttk.model.Librarian;
import org.example.pttk.model.User;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "importInvoiceDetailServlet", value = "/import-invoice-detail")
public class ImportInvoiceDetailServlet extends HttpServlet {

    private ImportDetailDAO importDetailDAO;
    private LibrarianDAO librarianDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        importDetailDAO = new ImportDetailDAO();
        librarianDAO = new LibrarianDAO();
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
            System.out.println(vaiTro);
            log(vaiTro);
            request.setAttribute("errorMessage", "Bạn không có quyền truy cập chức năng này! Chỉ Admin mới được phép.");
            request.getRequestDispatcher("/error403.jsp").forward(request, response);
            return;
        }

        String importIdStr = request.getParameter("importId");
        String librarianIdStr = request.getParameter("librarianId");
        String importDate = request.getParameter("importDate");

        try {
            int importId = Integer.parseInt(importIdStr);

            // Lấy chi tiết nhập hàng
            List<ImportDetail> details = importDetailDAO.getByDocumentImportId(importId);

            // Lấy thông tin librarian
            String librarianName = "N/A";
            if (librarianIdStr != null && !librarianIdStr.isEmpty()) {
                try {
                    int librarianId = Integer.parseInt(librarianIdStr);
                    Librarian librarian = librarianDAO.getById(librarianId);
                    if (librarian != null) {
                        librarianName = librarian.getTen();
                    }
                } catch (NumberFormatException e) {
                    librarianName = "N/A";
                }
            }

            // Tính tổng tiền
            double totalValue = 0.0;
            if (details != null && !details.isEmpty()) {
                totalValue = details.stream()
                        .mapToDouble(ImportDetail::getTongTien)
                        .sum();
            } else {
                request.setAttribute("infoMessage", "Không có chi tiết nhập hàng!");
            }

            request.setAttribute("details", details);
            request.setAttribute("librarianName", librarianName);
            request.setAttribute("importDate", importDate != null ? importDate : "");
            request.setAttribute("totalValue", totalValue);
            request.setAttribute("importId", importId);
            request.getRequestDispatcher("/importInvoiceDetailView.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Lỗi khi xử lý dữ liệu: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/statistics");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
