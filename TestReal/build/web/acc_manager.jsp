<%-- 
    Document   : acc_manager
    Created on : Oct 17, 2025
    Author     : OS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý tài khoản Acc</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body class="mn-login">
        <div class="wrapper">
            <!-- Header -->
            <jsp:include page="header.jsp" />
            <c:if test="${not empty mess}">
                <div class="message-box message-success">${mess}</div>
            </c:if>
            <div class="content container">
                <section class="hero hero-small">
                    <h2>Quản lý tài khoản acc</h2>
                </section>
                <c:if test="${sessionScope.user.isSeller}">
                    <div class="btn-add-wrapper">
                        <a href="add_acc.jsp" class="btn-add">+ Thêm tài khoản mới</a>
                    </div>
                </c:if>

                <table class="account-table modern-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Hình ảnh</th>
                            <th>Tên acc</th>
                            <th>Tên Game</th>
                            <th>Giá bán</th>
                            <th>Giá gốc</th>
                            <th>Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="acc" items="${list}">
                            <tr>
                                <td>${acc.account_id}</td>
                                <td>
                                    <img src="${acc.img_url}" alt="acc">
                                </td>
                                <td>${acc.acc_name}</td>
                                <td>${acc.game_name}</td>
                                <td><strong>${acc.formattedPrice}</strong></td>
                                <td><strong>${acc.formattedOriginalPrice}</strong></td>
                                <td>
                                    <c:if test="${sessionScope.user.isSeller}">
                                        <form action="editAcc">
                                            <button name="acc_id" value="${acc.account_id}" class="btn-view">Sửa</button>
                                        </form>
                                    </c:if>
                                    <form action="delete_acc" onclick="return confirm('Bạn có chắc muốn xoá tài khoản này?')">
                                        <button type="submit" name="acc_id" value="${acc.account_id}" class="btn-delete">Xoá</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <!-- Footer -->
            <jsp:include page="footer.jsp" />
        </div>
    </body>
</html>
