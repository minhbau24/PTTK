package org.example.pttk.Servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.pttk.dao.ReaderCardDAO;
import org.example.pttk.dao.ReaderDAO;
import org.example.pttk.model.Reader;
import org.example.pttk.model.ReaderCard;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;

@WebServlet("/insert-information")
public class insertInformationServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String ten = req.getParameter("inTen");
        String email = req.getParameter("inEmail");
        String diaChi = req.getParameter("inDiaChi");
        String dienThoai = req.getParameter("inDienThoai");
        String ngaySinhStr = req.getParameter("inNgaySinh");

        Date ngaySinh = null;
        try {
            ngaySinh = new SimpleDateFormat("yyyy-MM-dd").parse(ngaySinhStr);
        } catch (Exception e) {
            System.err.println(e.getMessage());
        }

        // Update information reader
        Reader reader = new Reader();
        reader.setTen(ten);
        reader.setEmail(email);
        reader.setDiaChi(diaChi);
        reader.setDienThoai(dienThoai);
        reader.setNgaySinh(ngaySinh);
        reader.setId(1);

        ReaderDAO readerDAO = new ReaderDAO();
        boolean updateSuccess = readerDAO.UpdateReader(reader);

        boolean createCardSuccess = false;
        if (updateSuccess) {
            Date ngayTao = new Date();
            Calendar cal = Calendar.getInstance();
            cal.setTime(ngayTao);
            cal.add(Calendar.MONTH, 3);
            Date ngayHetHan = cal.getTime();

            ReaderCard card = new ReaderCard();
            card.setNgayTao(ngayTao);
            card.setNgayHetHan(ngayHetHan);
            card.setTrangThai();
            card.setReaderId(reader.getId());

            ReaderCardDAO cardDAO = new ReaderCardDAO();
            createCardSuccess = cardDAO.CreateReaderCard(card);
        }

        // --- E. CHUYỂN HƯỚNG (RESPONSE) ---

        if (updateSuccess && createCardSuccess) {
            // 1. Nếu thành công:
            // Gửi thông báo thành công về trang JSP
            req.setAttribute("successMessage", "Tạo thẻ thành công!");

        } else {
            // 2. Nếu thất bại:
            String errorMessage = "Đã xảy ra lỗi!";
            if (!updateSuccess) {
                errorMessage = "Cập nhật thông tin thất bại!";
            } else if (!createCardSuccess) {
                errorMessage = "Cập nhật thông tin thành công, nhưng tạo thẻ thất bại!";
            }
            // Gửi thông báo lỗi về trang JSP
            req.setAttribute("errorMessage", errorMessage);
        }

        req.getRequestDispatcher("insertInformationView.jsp").forward(req, resp);
    }
}
