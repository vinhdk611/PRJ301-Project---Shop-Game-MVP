<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Quản lý người dùng</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body class="mn-login">
        <div class="wrapper">
            <jsp:include page="header.jsp" />

            <!-- THÔNG BÁO THÀNH CÔNG -->
            <c:if test="${not empty mess}">
                <div class="message-box message-success">${mess}</div>
            </c:if>

            <!-- NỘI DUNG CHÍNH -->
            <div class="content container">
                <section class="hero hero-small">
                    <h2>Quản lý người dùng</h2>
                </section>

                <table class="account-table modern-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Tên người dùng</th>
                            <th>Email</th>
                            <th>Hồ sơ</th>
                            <th>Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="user" items="${list}">
                            <tr>
                                <td>${user.user_id}</td>
                                <td>${user.full_name}</td>
                                <td>${user.email}</td>
                                <td>
                                    <form action="profile" method="post">
                                        <button name="user_id" value="${user.user_id}" class="btn-view">Chi tiết</button>
                                    </form>
                                </td>
                                <td>
                                    <c:if test="${not user.isAdmin}">
                                        <form action="delete_user" method="post" onsubmit="return confirm('Bạn có chắc muốn xoá người dùng này?')">
                                            <button name="user_id" value="${user.user_id}" class="btn-delete">Xoá</button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <jsp:include page="footer.jsp" />
        </div>
    </body>
</html>
