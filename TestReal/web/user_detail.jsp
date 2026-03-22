<%-- 
    Document   : user_detail
    Created on : Oct 24, 2025, 10:05:08 PM
    Author     : OS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Thông tin tài khoản</title>
        <link rel="stylesheet" href="styles.css">
    </head>

    <body class="prf">
        <div class="wrapper">
            <!-- Header -->
            <jsp:include page="header.jsp" />
            <c:if test="${not empty mess}">
                <div class="message-box message-success">${mess}</div>
            </c:if>
            <div class="content">
                <div class="profile-container">
                    <img src="${getUser.avt}" alt="Avatar người dùng">


                    <c:choose>
                        <c:when test="${not empty getUser}">
                            <h2>${getUser.full_name}</h2>
                            <p>@${getUser.username}</p>

                            <div class="profile-info">
                                <p><strong>Email:</strong> ${getUser.email}</p>
                                <c:if test="${not sessionScope.user.isAdmin}">
                                    <p><strong>Số dư:</strong> ${getUser.balance} VNĐ</p>
                                </c:if>
                                <p><strong>Ngày tạo:</strong> ${getUser.created_at}</p>
                            </div>

                            <c:if test="${getUser.isAdmin}">
                                <span class="role-badge role-admin">Quản trị viên</span>
                            </c:if>

                            <c:if test="${not getUser.isAdmin and getUser.isSeller}">
                                <span class="role-badge role-seller">Người bán</span>
                            </c:if>

                            <c:if test="${not getUser.isAdmin and not getUser.isSeller}">
                                <span class="role-badge role-buyer">Người mua</span>
                            </c:if>

                            <div class="profile-buttons">
                                <c:if test="${sessionScope.user.user_id == getUser.user_id}">
                                    <a href="edit_user.jsp">
                                        <button class="profile-btn">Chỉnh sửa thông tin</button>
                                    </a>
                                </c:if>

                                <c:if test="${sessionScope.user.user_id == getUser.user_id}">
                                    <a href="logout" title="Đăng xuất" onclick="return confirm('Bạn có chắc muốn đăng xuất?')">
                                        <button type="submit" class="logout-btn">Đăng xuất</button>
                                    </a>
                                </c:if>
                                <c:if test="${sessionScope.user.isAdmin && not getUser.isAdmin}">
                                    <div style="text-align: center; margin-top: 30px;">
                                        <form action="display_order" method="post">
                                            <button name="user_id" value="${getUser.user_id}" type="submit" class="view-order-btn">Xem hoá đơn</button>
                                        </form>
                                    </div>
                                </c:if>
                            </div>
                        </c:when>

                        <c:otherwise>
                            <p>Bạn chưa đăng nhập. <a href="main_home" style="color:#e91e63;">Quay về trang chủ</a></p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- Footer -->
            <jsp:include page="footer.jsp" />
        </div>
    </body>
</html>
