<%-- 
    Document   : edit_user
    Created on : Oct 25, 2025, 11:25:44 PM
    Author     : OS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Chỉnh sửa thông tin cá nhân</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="wrapper">
            <!-- Header -->
            <jsp:include page="header.jsp" />

            <div class="content">
                <section class="profile-container">

                    <!-- Thông báo -->
                    <c:if test="${not empty mess}">
                        <div class="message-box message-error">${mess}</div>
                    </c:if>

                    <form action="edit_user" method="post" class="form-wrapper">
                        <h2>Chỉnh sửa thông tin cá nhân</h2>
                        <input type="hidden" name="user_id" value="${sessionScope.user.user_id}">

                        <label for="username">Tên đăng nhập:</label>
                        <input type="text" id="username" name="username" 
                               value="${sessionScope.user.username}" required>

                        <label for="full_name">Họ và tên:</label>
                        <input type="text" id="full_name" name="full_name" 
                               value="${sessionScope.user.full_name}" required>

                        <label for="email">Email:</label>
                        <input type="email" id="email" name="email" 
                               value="${sessionScope.user.email}" required>

                        <label for="password">Mật khẩu mới (nếu muốn đổi):</label>
                        <input type="password" id="password" name="password" placeholder="Để trống nếu không đổi">

                        <!-- Avatar hiện tại -->
                        <p><strong>Ảnh đại diện hiện tại:</strong></p>
                        <img src="${sessionScope.user.avt}" alt="Avatar" width="120" height="120" style="border-radius: 10px; border: 1px solid #ccc;">

                        <!-- URL ảnh đại diện mới -->
                        <label for="avt">URL hình ảnh mới (nếu muốn đổi):</label>
                        <input type="url" id="avt" name="avt" placeholder="https://...">

                        <p><strong>Số dư:</strong> ${sessionScope.user.balance} VNĐ</p>
                        <p><strong>Ngày tạo:</strong> ${sessionScope.user.created_at}</p>
                        <p>
                            <strong>Quyền:</strong>
                            <c:choose>
                                <c:when test="${sessionScope.user.isIsAdmin()}">
                                    <span class="role-badge role-admin">Admin</span>
                                </c:when>
                                <c:when test="${sessionScope.user.isIsSeller()}">
                                    <span class="role-badge role-seller">Người bán</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="role-badge role-buyer">Người mua</span>
                                </c:otherwise>
                            </c:choose>
                        </p>

                        <div class="form-actions">
                            <button type="submit" onclick="return confirm('Bạn có chắc muốn lưu thay đổi ?')" class="form-btn save">Lưu thay đổi</button>
                        </div>
                    </form>

                    <form action="profile" method="post">
                        <button type="submit" name="user_id" value="${sessionScope.user.user_id}" class="form-btn cancel">⬅ Quay lại</button>
                    </form>

                </section>
            </div>

            <!-- Footer -->
            <jsp:include page="footer.jsp" />
        </div>
    </body>
</html>
