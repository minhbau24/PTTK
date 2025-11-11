<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="org.example.pttk.model.SupplierStatistics" %>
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
                    <h2 class="page-title">Thống kê theo nhà cung cấp</h2>

                    <!-- Search Form -->
                    <div class="card mb-4">
                        <div class="card-body">
                            <form method="get" action="supplier-import-statistic" class="row g-3">
                                <div class="col-md-4">
                                    <label for="startDate" class="form-label">Ngày bắt đầu:</label>
                                    <input type="date" class="form-control" id="startDate" name="startDate"
                                        value="<%= request.getAttribute(" startDate") %>" required>
                                </div>
                                <div class="col-md-4">
                                    <label for="endDate" class="form-label">Ngày kết thúc:</label>
                                    <input type="date" class="form-control" id="endDate" name="endDate"
                                        value="<%= request.getAttribute(" endDate") %>" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">&nbsp;</label>
                                    <button type="submit" class="btn btn-primary w-100">
                                        <i class="bi bi-search"></i> Tìm kiếm
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>

                    <!-- Error/Info Messages -->
                    <% String errorMessage=(String) request.getAttribute("errorMessage"); if (errorMessage !=null) { %>
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <%= errorMessage %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                        <% } %>

                            <% String infoMessage=(String) request.getAttribute("infoMessage"); if (infoMessage !=null)
                                { %>
                                <div class="alert alert-info alert-dismissible fade show" role="alert">
                                    <%= infoMessage %>
                                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                                <% } %>

                                    <!-- Statistics Table -->
                                    <div class="card">
                                        <div class="card-header">
                                            <strong>Kết quả từ:</strong>
                                            <%= request.getAttribute("startDate") %>
                                                <strong class="ms-3">đến:</strong>
                                                <%= request.getAttribute("endDate") %>
                                        </div>
                                        <div class="card-body">
                                            <div class="table-responsive">
                                                <table class="table table-hover table-bordered">
                                                    <thead class="table-primary">
                                                        <tr>
                                                            <th style="width: 5%;">STT</th>
                                                            <th style="width: 25%;">Tên nhà cung cấp</th>
                                                            <th style="width: 20%;">Địa chỉ</th>
                                                            <th style="width: 15%;">Điện thoại</th>
                                                            <th style="width: 15%;" class="text-end">Số lượng nhập</th>
                                                            <th style="width: 15%;" class="text-end">Tổng tiền</th>
                                                            <th style="width: 5%;" class="text-center">Chi tiết</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% @SuppressWarnings("unchecked") List<SupplierStatistics>
                                                            statistics = (List<SupplierStatistics>)
                                                                request.getAttribute("statistics");
                                                                if (statistics != null && !statistics.isEmpty()) {
                                                                int totalQuantity = 0;
                                                                float totalAmount = 0;

                                                                for (int i = 0; i < statistics.size(); i++) {
                                                                    SupplierStatistics stat=statistics.get(i);
                                                                    totalQuantity +=stat.getTongSoLuongNhap();
                                                                    totalAmount +=stat.getTongTien(); %>
                                                                    <tr>
                                                                        <td>
                                                                            <%= (i + 1) %>
                                                                        </td>
                                                                        <td>
                                                                            <%= stat.getTenNCC() %>
                                                                        </td>
                                                                        <td>
                                                                            <%= stat.getDiaChi() %>
                                                                        </td>
                                                                        <td>
                                                                            <%= stat.getDienThoai() %>
                                                                        </td>
                                                                        <td class="text-end">
                                                                            <%= stat.getTongSoLuongNhap() %>
                                                                        </td>
                                                                        <td class="text-end">
                                                                            <%= String.format("%,d",
                                                                                (long)stat.getTongTien()) %> đ
                                                                        </td>
                                                                        <td class="text-center">
                                                                            <a href="supplier-import?supplierId=<%= stat.getId() %>&supplierName=<%= java.net.URLEncoder.encode(stat.getTenNCC(), "UTF-8") %>&startDate=<%=
                                                                                    request.getAttribute("startDate") %>
                                                                                    &endDate=<%=
                                                                                        request.getAttribute("endDate")
                                                                                        %>"
                                                                                        class="btn btn-sm
                                                                                        btn-outline-primary">Xem</a>
                                                                        </td>
                                                                    </tr>
                                                                    <% } %>
                                                                        <tr class="table-secondary fw-bold">
                                                                            <td colspan="4" class="text-end">TỔNG CỘNG:
                                                                            </td>
                                                                            <td class="text-end">
                                                                                <%= totalQuantity %>
                                                                            </td>
                                                                            <td class="text-end">
                                                                                <%= String.format("%,d",
                                                                                    (long)totalAmount) %> đ
                                                                            </td>
                                                                            <td></td>
                                                                        </tr>
                                                                        <% } else { %>
                                                                            <tr>
                                                                                <td colspan="7"
                                                                                    class="text-center text-muted">Không
                                                                                    có dữ liệu</td>
                                                                            </tr>
                                                                            <% } %>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>