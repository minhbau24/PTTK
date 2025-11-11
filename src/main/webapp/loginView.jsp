<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đăng nhập - Quản lý thư viện</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>

    <body class="bg-primary bg-gradient">
        <div class="container min-vh-100 d-flex align-items-center justify-content-center">
            <div class="row w-100 justify-content-center">
                <div class="col-md-5">
                    <div class="card shadow-lg">
                        <div class="card-body p-5">
                            <div class="text-center mb-4">
                                <h1 class="display-6 fw-bold text-primary">Libman</h1>
                                <p class="text-muted">Hệ thống quản lý thư viện</p>
                            </div>

                            <% String errorMessage=(String) request.getAttribute("errorMessage"); if (errorMessage
                                !=null) { %>
                                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                    <%= errorMessage %>
                                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                                <% } %>

                                    <form method="post" action="<%= request.getContextPath() %>/login">
                                        <div class="mb-3">
                                            <label for="taiKhoan" class="form-label">Tên đăng nhập:</label>
                                            <input type="text" class="form-control" id="taiKhoan" name="taiKhoan"
                                                value="<%= request.getAttribute(" taiKhoan") !=null ?
                                                request.getAttribute("taiKhoan") : "" %>"
                                            placeholder="Nhập tên đăng nhập" required autofocus>
                                        </div>

                                        <div class="mb-4">
                                            <label for="matKhau" class="form-label">Mật khẩu:</label>
                                            <input type="password" class="form-control" id="matKhau" name="matKhau"
                                                placeholder="Nhập mật khẩu" required>
                                        </div>

                                        <div class="d-grid">
                                            <button type="submit" class="btn btn-primary btn-lg">Đăng nhập</button>
                                        </div>
                                    </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>