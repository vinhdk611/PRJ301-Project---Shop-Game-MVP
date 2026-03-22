<%-- 
    Document   : cart
    Created on : Oct 26, 2025, 6:54:19 PM
    Author     : OS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Giỏ hàng của bạn</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="wrapper">
            <!-- Header -->
            <jsp:include page="header.jsp" />

            <!-- CART CONTENT -->
            <div class="content">
                <section class="cart-container">
                    <h2>🛒 Giỏ hàng của bạn</h2>
                    <c:if test="${not empty mess}">
                        <div class="message-box message-error">${mess}</div>
                    </c:if>
                    <c:choose>
                        <c:when test="${empty sessionScope.cartMap}">
                            <div class="empty-cart">
                                <img src="https://cdn-icons-png.flaticon.com/512/2038/2038854.png" alt="Empty Cart">
                                <p>Giỏ hàng của bạn đang trống. 
                                    <a href="list" class="link-accent">Mua ngay!</a>
                                </p>
                            </div>
                        </c:when>

                        <c:otherwise>
                            <table class="cart-table">
                                <thead>
                                    <tr>
                                        <th>Ảnh</th>
                                        <th>Tên tài khoản</th>
                                        <th>Giá</th>
                                        <th>Ngày thêm</th>
                                        <th>Hành động</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="entry" items="${sessionScope.cartMap}">
                                        <tr>
                                            <!-- entry.key là CartItems, entry.value là GameAccounts -->
                                            <td><img src="${entry.value.img_url}" alt="Account"></td>
                                            <td>${entry.value.username_in_game}</td>
                                            <td><span class="price">${entry.value.formattedPrice}</span></td>
                                            <td>${entry.key.added_at}</td>
                                            <td>
                                                <form action="delete_cart" method="post">
                                                    <button name="cart_item_id" value="${entry.key.cart_item_id}" type="submit" onclick="return confirm('Bạn có chắc muốn xoá đơn hàng này ?')" class="btn-secondary">Xóa</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>

                            <div class="cart-actions">
                                <div class="cart-summary">
                                    Tổng cộng: <span class="price"><c:out value="${totalPrice}" />₫</span>
                                </div>
                                <form action="checkout" method="post">
                                    <button type="submit" onclick="return confirm('Bạn có chắc muốn thanh toán ?')" class="btn-primary">Thanh toán</button>
                                </form>
                            </div>
                        </c:otherwise>

                    </c:choose>
                </section>
            </div>

            <!-- Footer -->
            <jsp:include page="footer.jsp" />
        </div>
    </body>
</html>

