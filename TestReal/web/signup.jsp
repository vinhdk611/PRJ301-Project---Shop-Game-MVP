<%-- 
    Document   : signup
    Created on : Oct 19, 2025, 10:51:21 PM
    Author     : OS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng ký tài khoản</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body class="bg-login">
    <div class="wrapper">
        <!-- Header -->
        <jsp:include page="header.jsp" />

        <div class="content">
            <div class="login-page">
                <div class="login-box">
                    <h2>Đăng ký tài khoản mới</h2>

                    <!-- Thông báo khi đăng ký thất bại hoặc thành công -->
                    <c:if test="${not empty message}">
                        <div class="login-message">${message}</div>
                    </c:if>

                    <form action="signup" method="post">
                        <input type="text" name="username" placeholder="Tên đăng nhập" required>
                        <input type="password" name="password" placeholder="Mật khẩu" required>
                        <input type="password" name="confirmpassword" placeholder="Nhập lại mật khẩu" required>
                        <input type="text" name="full_name" placeholder="Họ và tên" required>
                        <input type="email" name="email" placeholder="Email" required>

                        <button type="submit">Đăng ký</button>
                    </form>

                    <div class="extra-links">
                        <p>Đã có tài khoản? <a href="login.jsp">Đăng nhập</a></p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <jsp:include page="footer.jsp" />
    </div>
</body>
</html>

