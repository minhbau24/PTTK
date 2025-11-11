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
                    Libman - Quản lý
                </a>

                <div class="d-flex align-items-center">
                    <% String ten=(String) session.getAttribute("ten"); %>
                        <% if (ten !=null) { %>
                            <span class="text-white me-3">Xin chào, <strong>
                                    <%= ten %>
                                </strong></span>
                            <a href="<%= request.getContextPath() %>/logout" class="btn btn-outline-light btn-sm">Đăng
                                xuất</a>
                            <% } %>
                </div>
            </div>
        </nav>

        <!-- Main Content -->
        <div class="container my-5">
            <div class="text-center mb-4">
                <h2 class="fw-bold">Hệ thống Quản lý Thư viện</h2>
                <p class="text-muted">Quản lý và thống kê hoạt động thư viện một cách dễ dàng</p>
            </div>

            <div class="row justify-content-center g-4">
                <!-- Thống kê -->
                <div class="col-md-4">
                    <a href="<%= request.getContextPath() %>/statistics" class="text-decoration-none">
                        <div class="card shadow-sm border-0 text-center p-4 h-100 hover-shadow">
                            <div class="mb-3">
                                <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" fill="currentColor"
                                    class="bi bi-bar-chart-fill text-primary" viewBox="0 0 16 16">
                                    <path
                                        d="M1 11a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1v3a1 1 0 0 1-1 1H2a1 1 0 0 1-1-1v-3zm5-4a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1v7a1 1 0 0 1-1 1H7a1 1 0 0 1-1-1V7zm5-5a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1v12a1 1 0 0 1-1 1h-2a1 1 0 0 1-1-1V2z" />
                                </svg>
                            </div>
                            <h5 class="fw-bold text-primary">Thống kê</h5>
                            <p class="text-muted small">Xem thống kê nhập hàng theo nhà cung cấp</p>
                        </div>
                    </a>
                </div>
            </div>
        </div>

        <style>
            .hover-shadow:hover {
                transform: translateY(-5px);
                transition: all 0.3s ease;
                box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2) !important;
            }
        </style>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>