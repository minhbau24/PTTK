<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <title>LibMan - Tạo thẻ bạn đọc</title>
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

        <div class="container mt-4">
            <div class="card shadow-sm mx-auto" style="max-width: 500px;">
                <div class="card-body">
                    <h3 class="card-title text-center text-primary mb-3">Tạo thẻ bạn đọc</h3>

                    <%-- Hiển thị thông báo --%>
                        <% String error=(String) request.getAttribute("errorMessage"); String success=(String)
                            request.getAttribute("successMessage"); if (error !=null) { %>
                            <div class="alert alert-danger text-center">
                                <%= error %>
                            </div>
                            <% } else if (success !=null) { %>
                                <div class="alert alert-success text-center">
                                    <%= success %>
                                </div>
                                <% } %>

                                    <form action="insert-information" method="post">
                                        <div class="mb-3">
                                            <label for="ten" class="form-label">Họ và tên</label>
                                            <input type="text" id="ten" name="inTen" class="form-control" required>
                                        </div>

                                        <div class="mb-3">
                                            <label for="email" class="form-label">Email</label>
                                            <input type="email" id="email" name="inEmail" class="form-control" required>
                                        </div>

                                        <div class="mb-3">
                                            <label for="diachi" class="form-label">Địa chỉ</label>
                                            <input type="text" id="diachi" name="inDiaChi" class="form-control">
                                        </div>

                                        <div class="mb-3">
                                            <label for="dienthoai" class="form-label">Điện thoại</label>
                                            <input type="text" id="dienthoai" name="inDienThoai" class="form-control">
                                        </div>

                                        <div class="mb-4">
                                            <label for="ngaysinh" class="form-label">Ngày sinh</label>
                                            <input type="date" id="ngaysinh" name="inNgaySinh" class="form-control">
                                        </div>

                                        <div class="d-flex justify-content-between">
                                            <a href="javascript:history.back()" class="btn btn-secondary">← Quay lại</a>
                                            <button type="submit" class="btn btn-primary">Tạo thẻ</button>
                                        </div>
                                    </form>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>