<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Chi tiết đơn hàng</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="wrapper">
            <jsp:include page="header.jsp"/>

            <div class="content">
                <section class="form-wrapper2">
                    <h2>Chi tiết đơn hàng</h2>

                    <c:choose>
                        <c:when test="${not empty orderDetailMap}">
                            <table class="table-custom">
                                <thead>
                                    <tr>
                                        <th>Tên game</th>
                                        <th>Giá</th>
                                        <th>Ảnh</th>
                                        <th>Username</th>
                                        <th>Password</th>
                                        <th>Hoạt động</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="entry" items="${orderDetailMap}">
                                        <tr>
                                            <td>${entry.value.game_name}</td>
                                            <td>${entry.value.formattedPrice}</td>
                                            <td>
                                                <img src="${entry.value.img_url}" alt="${entry.value.game_name}" class="order-game-img">
                                            </td>
                                            <td>${entry.value.username_in_game}</td>
                                            <td>${entry.value.password_in_game}</td>
                                            <td>
                                                <form action="delete_order" method="get" class="inline-form">
                                                    <input type="hidden" name="order_detail_id" value="${entry.key}"/>
                                                    <button type="submit" class="btn-delete" onclick="return confirm('Bạn có chắc muốn xoá?');">Xoá</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>

                            <div style="margin-top: 30px; text-align:center;">
                                <c:if test="${user_id == sessionScope.user_id}">
                                    <form action="display_order" method="get" class="inline-form">
                                        <button type="submit" class="btn-secondary">⬅️ Quay lại danh sách đơn hàng</button>
                                    </form>
                                    <a href="display_order" class="btn-secondary">⬅️ Quay lại danh sách đơn hàng</a>
                                </c:if>
                                <c:if test="${user_id != sessionScope.user_id}">
                                    <form action="display_order" method="post" class="inline-form">
                                        <input type="hidden" name="user_id" value="${user_id}">
                                        <button type="submit" class="btn-secondary">⬅️ Quay lại danh sách đơn hàng</button>
                                    </form>
                                </c:if>
                            </div>
                        </c:when>

                        <c:otherwise>
                            <h3 class="warning-text">⚠️ Không tìm thấy chi tiết đơn hàng</h3>
                            <div class="message-box message-warning">
                                Hãy quay lại
                                <form action="display_order" class="inline-form">
                                    <button class="btn-primary" type="submit" name="user_id" value="${user_id}">danh sách đơn hàng</button>
                                </form> 
                                để xem các đơn hàng khác.
                            </div>
                        </c:otherwise>
                    </c:choose>
                </section>
            </div>

            <jsp:include page="footer.jsp"/>
        </div>
    </body>
</html>
