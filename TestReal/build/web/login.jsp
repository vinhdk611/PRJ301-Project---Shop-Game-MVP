<%-- 
    Document   : login
    Created on : Oct 19, 2025, 9:54:38 PM
    Author     : OS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đăng nhập - Shop Acc Roblox</title>
        <link rel="stylesheet" href="styles.css"> 
    </head>
    <body class="bg-login">
        <div class="wrapper">
            <jsp:include page="header.jsp" />

            <div class="content">
                <section class="login-page">
                    <div class="login-box">
                        <h2>Đăng nhập tài khoản</h2>
                        <form action="login" method="post">
                            <input type="text" name="username" placeholder="Tên đăng nhập" required>
                            <input type="password" name="password" placeholder="Mật khẩu" required>

                            <c:if test="${not empty mess}">
                                <div class="login-message">${mess}</div>
                            </c:if>
                            <button type="submit">Đăng nhập</button>
                        </form>
                        <div class="extra-links">
                            <p>Chưa có tài khoản? <a href="signup.jsp">Đăng ký ngay</a></p>
                        </div>
                    </div>
                </section>
            </div>

            <jsp:include page="footer.jsp" />
        </div>
    </body>
</html>

