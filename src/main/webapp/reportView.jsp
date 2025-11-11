<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Trang chủ quản lý - Quản lý thư viện</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>

    <body>
        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container-fluid">
                <a class="navbar-brand fw-bold" href="<%= request.getContextPath() %>/statistics">
                    Libman
                </a>
                <div class="d-flex align-items-center">
                    <% String ten=(String) session.getAttribute("ten"); if (ten !=null) { %>
                        <span class="text-white me-3">Xin chào, <strong>
                                <%= ten %>
                            </strong></span>
                        <a href="<%= request.getContextPath() %>/logout" class="btn btn-outline-light btn-sm">Đăng
                            xuất</a>
                        <% } %>
                </div>
            </div>
        </nav>

        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-8">
                    <div class="card shadow">
                        <div class="card-body text-center p-5">
                            <h2 class="card-title mb-4">Thống kê</h2>

                            <div class="d-grid gap-3">
                                <a href="<%= request.getContextPath() %>/supplier-import-statistic"
                                    class="btn btn-primary btn-lg">
                                    Xem thống kê theo nhà cung cấp
                                </a>
                            </div>

                            <div class="mt-4">
                                <a href="<%= request.getContextPath() %>/mainCustomerView.jsp" class="btn btn-outline-secondary">
                                    ← Về trang chủ
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>