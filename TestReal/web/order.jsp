<%-- 
    Document   : order
    Created on : Oct 27, 2025, 9:52:39 AM
    Author     : OS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Đơn hàng của tôi</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="wrapper">
            <!-- Header -->
            <jsp:include page="header.jsp"/>
            <c:if test="${not empty mess}">
                <div class="message-box message-success">${mess}</div>
            </c:if>
            <!-- Nội dung chính -->
            <div class="content">
                <section class="form-wrapper2">
                    <h2>Danh sách đơn hàng của bạn</h2>
                    <c:choose>
                        <c:when test="${not empty orderList}">
                            <table class="table-custom">
                                <thead>
                                    <tr>
                                        <th>Mã hoá đơn</th>
                                        <th>Ngày đặt</th>
                                        <th>Tổng tiền</th>
                                        <th>Chi tiết</th>
                                        <th>Hoạt động</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="order" items="${orderList}">
                                        <tr>
                                            <td>${order.order_id}</td>
                                            <td>${order.order_date}</td>
                                            <td style="color:#e91e63; font-weight:bold;">
                                                ${order.formattedTotal}
                                            </td>
                                            <td>
                                                <form action="display_orderDetails" method="get" class="inline-form">
                                                    <input type="hidden" name="order_id" value="${order.order_id}">
                                                    <button type="submit" class="btn-primary">Xem</button>
                                                </form>
                                            </td>
                                            <td>
                                                <form action="delete_order" method="post" class="inline-form">
                                                    <input type="hidden" name="order_id" value="${order.order_id}">
                                                    <button type="submit" onclick="return confirm('Bạn có chắc muốn xoá?')" class="btn-delete">Xoá</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:when>

                        <c:otherwise>
                            <h3 class="warning-text">⚠️ Bạn chưa có đơn hàng nào</h3>
                            <div class="message-box message-warning">
                                Hãy ghé <a href="list">danh sách acc</a> để chọn tài khoản Roblox yêu thích nhé 💖
                            </div>
                        </c:otherwise>
                    </c:choose>

                    <div style="margin-top: 30px; text-align:center;">
                        <a href="main_home" class="btn-secondary">⬅️ Quay lại trang chủ</a>
                    </div>
                </section>

            </div>

            <!-- Footer -->
            <jsp:include page="footer.jsp"/>
        </div>
    </body>
</html>
