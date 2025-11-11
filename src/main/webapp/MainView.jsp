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
                    Libman - Bạn đọc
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
                <p class="text-muted">Chào mừng bạn đến với hệ thống quản lý thư viện Libman</p>
            </div>

            <div class="row justify-content-center g-4">
                <!-- Đăng ký thẻ bạn đọc -->
                <div class="col-md-4">
                    <a href="<%= request.getContextPath() %>/insertInformationView.jsp" class="text-decoration-none">
                        <div class="card shadow-sm border-0 text-center p-4 h-100 hover-shadow">
                            <div class="mb-3">
                                <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" fill="currentColor"
                                    class="bi bi-person-plus text-primary" viewBox="0 0 16 16">
                                    <path
                                        d="M6 8a3 3 0 1 0 0-6 3 3 0 0 0 0 6zm2-3a2 2 0 1 1-4 0 2 2 0 0 1 4 0zm4 8c0 1-1 1-1 1H1s-1 0-1-1 1-4 6-4 6 3 6 4zm-1-.004c-.001-.246-.154-.986-.832-1.664C9.516 10.68 8.289 10 6 10c-2.29 0-3.516.68-4.168 1.332-.678.678-.83 1.418-.832 1.664h10z" />
                                    <path fill-rule="evenodd"
                                        d="M13.5 5a.5.5 0 0 1 .5.5V7h1.5a.5.5 0 0 1 0 1H14v1.5a.5.5 0 0 1-1 0V8h-1.5a.5.5 0 0 1 0-1H13V5.5a.5.5 0 0 1 .5-.5z" />
                                </svg>
                            </div>
                            <h5 class="fw-bold text-primary">Đăng ký thẻ bạn đọc</h5>
                            <p class="text-muted small">Tạo thẻ thư viện mới cho bạn đọc</p>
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