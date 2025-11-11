<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="org.example.pttk.model.DocumentImportStatistics" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Thống kê theo nhà cung cấp - Quản lý thư viện</title>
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
                    <% String supplierName=(String) request.getAttribute("supplierName"); String startDate=(String)
                        request.getAttribute("startDate"); String endDate=(String) request.getAttribute("endDate");
                        Double totalValue=(Double) request.getAttribute("totalValue"); List<DocumentImportStatistics>
                        importList = (List<DocumentImportStatistics>) request.getAttribute("importList");
                            %>

                            <h2 class="page-title">Thống kê theo nhà cung cấp: <%= supplierName %>
                            </h2>

                            <!-- Date Info Card -->
                            <div class="card mb-4">
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <strong>Ngày bắt đầu:</strong>
                                            <%= startDate %>
                                        </div>
                                        <div class="col-md-4">
                                            <strong>Ngày kết thúc:</strong>
                                            <%= endDate %>
                                        </div>
                                        <div class="col-md-4 text-end">
                                            <strong>Tổng tiền:</strong>
                                            <span class="text-primary fw-bold">
                                                <%= String.format("%,d", totalValue.longValue()) %> đ
                                            </span>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Import List Table -->
                            <div class="card">
                                <div class="card-header">
                                    <strong>Danh sách lần nhập</strong>
                                </div>
                                <div class="card-body">
                                    <div class="table-responsive">
                                        <table class="table table-hover table-bordered">
                                            <thead class="table-primary">
                                                <tr>
                                                    <th style="width: 5%;">STT</th>
                                                    <th style="width: 30%;">Ngày nhập</th>
                                                    <th style="width: 25%;" class="text-end">Số lượng nhập</th>
                                                    <th style="width: 25%;" class="text-end">Tổng tiền</th>
                                                    <th style="width: 15%;" class="text-center">Chi tiết</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% if (importList !=null && !importList.isEmpty()) { int stt=1; for
                                                    (DocumentImportStatistics stat : importList) { %>
                                                    <tr>
                                                        <td class="text-center">
                                                            <%= stt++ %>
                                                        </td>
                                                        <td>
                                                            <%= stat.getImportDate() !=null ? stat.getImportDate() : ""
                                                                %>
                                                        </td>
                                                        <td class="text-end">
                                                            <%= stat.getTotalQuantity() %>
                                                        </td>
                                                        <td class="text-end">
                                                            <%= String.format("%,d", (long)stat.getTotalValue()) %> đ
                                                        </td>
                                                        <td class="text-center">
                                                            <a href="import-invoice-detail?importId=<%= stat.getImportId() %>&librarianId=<%= stat.getLibrarianId() %>&importDate=<%= stat.getImportDate() %>"
                                                                class="btn btn-sm btn-outline-primary">Chi tiết</a>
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
                                <a href="supplier-import-statistic?startDate=<%= startDate %>&endDate=<%= endDate %>"
                                    class="btn btn-secondary">← Quay lại</a>
                            </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>