<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="org.example.pttk.model.ImportDetail" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Chi tiết nhập - Quản lý thư viện</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
                <link rel="stylesheet" href="<%= request.getContextPath() %>/css/common.css">
            </head>

            <body>
                <!-- Navbar -->
                <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
                    <div class="container-fluid">
                        <a class="navbar-brand" href="<%= request.getContextPath() %>/statistics">
                            Libman
                        </a>
                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                            data-bs-target="#navbarNav">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                        <div class="collapse navbar-collapse" id="navbarNav">
                            <ul class="navbar-nav ms-auto">
                                <li class="nav-item">
                                    <a class="nav-link" href="<%= request.getContextPath() %>/statistics">Trang chủ</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="<%= request.getContextPath() %>/logout">Đăng xuất</a>
                                </li>
                            </ul>
                        </div>
                    </div>
                </nav>

                <div class="container mt-4">
                    <% String librarianName=(String) request.getAttribute("librarianName"); String importDate=(String)
                        request.getAttribute("importDate"); Double totalValue=(Double)
                        request.getAttribute("totalValue"); List<ImportDetail> details = (List<ImportDetail>)
                            request.getAttribute("details");
                            %>

                            <h2 class="page-title">Chi tiết nhập</h2>

                            <!-- Import Info Card -->
                            <div class="card mb-4">
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <strong>Tên nhân viên:</strong>
                                            <%= librarianName !=null ? librarianName : "N/A" %>
                                        </div>
                                        <div class="col-md-4">
                                            <strong>Ngày nhập:</strong>
                                            <%= importDate !=null ? importDate : "" %>
                                        </div>
                                        <div class="col-md-4 text-end">
                                            <strong>Tổng tiền:</strong>
                                            <span class="text-primary fw-bold">
                                                <%= totalValue !=null ? String.format("%,d", totalValue.longValue())
                                                    : "0" %> đ
                                            </span>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Detail Table -->
                            <div class="card">
                                <div class="card-header">
                                    <strong>Chi tiết tài liệu</strong>
                                </div>
                                <div class="card-body">
                                    <div class="table-responsive">
                                        <table class="table table-hover table-bordered">
                                            <thead class="table-primary">
                                                <tr>
                                                    <th style="width: 10%;">STT</th>
                                                    <th style="width: 40%;">Tài liệu</th>
                                                    <th style="width: 15%;" class="text-end">Số lượng</th>
                                                    <th style="width: 17.5%;" class="text-end">Đơn giá</th>
                                                    <th style="width: 17.5%;" class="text-end">Tổng tiền</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% if (details !=null && !details.isEmpty()) { int stt=1; for
                                                    (ImportDetail detail : details) { %>
                                                    <tr>
                                                        <td class="text-center">
                                                            <%= stt++ %>
                                                        </td>
                                                        <td>
                                                            <%= detail.getDocument() !=null ?
                                                                detail.getDocument().getTen() : "" %>
                                                        </td>
                                                        <td class="text-end">
                                                            <%= detail.getSoLuong() %>
                                                        </td>
                                                        <td class="text-end">
                                                            <%= String.format("%,d", (long)detail.getDonGia()) %> đ
                                                        </td>
                                                        <td class="text-end">
                                                            <%= String.format("%,d", (long)detail.getTongTien()) %> đ
                                                        </td>
                                                    </tr>
                                                    <% } } else { %>
                                                        <tr>
                                                            <td colspan="5" class="text-center text-muted">Không có dữ
                                                                liệu</td>
                                                        </tr>
                                                        <% } %>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>

                            <!-- Back Button -->
                            <div class="mt-3">
                                <button onclick="history.back()" class="btn btn-secondary">← Quay lại</button>
                            </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>