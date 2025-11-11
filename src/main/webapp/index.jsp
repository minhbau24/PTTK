<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Trang chủ - Libman</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>

    <body class="bg-light">

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container-fluid">
                <a class="navbar-brand fw-bold" href="#">
                    Libman
                </a>

                <div class="d-flex align-items-center">
                    <% String ten=(String) session.getAttribute("ten"); %>
                        <% if (ten !=null) { %>
                            <span class="text-white me-3">Xin chào, <strong>
                                    <%= ten %>
                                </strong></span>
                            <a href="<%= request.getContextPath() %>/logout" class="btn btn-outline-light btn-sm">Đăng
                                xuất</a>
                            <% } else { %>
                                <a href="<%= request.getContextPath() %>/login"
                                    class="btn btn-outline-light btn-sm">Đăng nhập</a>
                                <% } %>
                </div>
            </div>
        </nav>

        <!-- Main Content -->
        <div class="container my-5">
            <div class="text-center mb-4">
                <h2 class="fw-bold">Hệ thống Quản lý Thư viện</h2>
                <p class="text-muted">Quản lý bạn đọc và thống kê hoạt động thư viện một cách dễ dàng</p>
            </div>

            <div class="row justify-content-center g-4">
                <!-- Đăng ký thẻ bạn đọc -->
                <div class="col-md-4">
                    <a href="<%= request.getContextPath() %>/insertInformationView.jsp" class="text-decoration-none">
                        <div class="card shadow-sm border-0 text-center p-4 h-100">
                            <h5 class="fw-bold text-primary">Đăng ký thẻ bạn đọc</h5>
                            <p class="text-muted small">Tạo thẻ thư viện mới cho bạn đọc</p>
                        </div>
                    </a>
                </div>

                <!-- Thống kê -->
                <div class="col-md-4">
                    <a href="<%= request.getContextPath() %>/statistics" class="text-decoration-none">
                        <div class="card shadow-sm border-0 text-center p-4 h-100">
                            <h5 class="fw-bold text-primary">Thống kê</h5>
                            <p class="text-muted small">Xem thống kê nhập hàng theo nhà cung cấp</p>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>