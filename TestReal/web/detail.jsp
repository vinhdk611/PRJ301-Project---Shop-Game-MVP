<%-- 
    Document   : detail
    Created on : Oct 17, 2025, 9:37:03 AM
    Author     : OS
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Chi tiết tài khoản Roblox</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="wrapper">
            <!-- === HEADER === -->
            <jsp:include page="header.jsp" />

            <!-- === HERO SECTION === -->


            <section class="hero">
                <h2>Chi tiết tài khoản</h2>
            </section>

            <!-- === PRODUCT DETAIL === -->
            <div class="content">
                <section class="product-detail">
                    <c:if test="${not empty detailAcc}">
                        <div class="detail-container">
                            <!-- === CỘT TRÁI: ẢNH & MUA HÀNG === -->
                            <div class="detail-left">
                                <img src="${detailAcc.img_url}" alt="${detailAcc.acc_name}" class="detail-image">

                                <c:choose>
                                    <c:when test="${sessionScope.user.isRecharge and not sessionScope.user.has_used_first_discount}">
                                        <p class="price">
                                            <span class="original-price">${detailAcc.formattedPrice}</span> 
                                            <span class="discounted-price">
                                                ${detailAcc.discountFormattedPrice}
                                            </span>
                                        </p>
                                    </c:when>
                                    <c:otherwise>
                                        <p class="price">${acc.formattedPrice}</p>
                                    </c:otherwise>
                                </c:choose>

                                <c:if test="${sessionScope.user.user_id != detailAcc.sell_id && not sessionScope.user.isAdmin}">
                                    <div class="button-group">
                                        <c:if test="${not sessionScope.user.isRecharge or sessionScope.user.has_used_first_discount}">
                                            <form action="add_cart" method="post">
                                                <button name="acc_id" value="${detailAcc.account_id}" class="add-cart">🛒 Thêm vào giỏ</button>
                                            </form>
                                        </c:if>
                                        <form action="buy" method="post">
                                            <button name="acc_id" onclick="return confirm('Bạn có chắc muốn mua acc này ?')" value="${detailAcc.getAccount_id()}" class="buy-now">⚡ Mua ngay</button>
                                        </form>  
                                    </div>
                                </c:if>
                            </div>

                            <!-- === CỘT PHẢI: MÔ TẢ & QUAY LẠI === -->
                            <div class="detail-right">
                                <h3>${detailAcc.acc_name}</h3>
                                <p>${detailAcc.description}</p>
                                <a href="list" class="back-btn">⬅️ Quay lại danh sách</a>
                            </div>
                        </div>
                    </c:if>

                    <c:if test="${empty detailAcc}">
                        <p>Không tìm thấy tài khoản.</p>
                    </c:if>
                </section>

            </div>
            <!-- === FOOTER === -->
            <jsp:include page="footer.jsp" />
        </div>
    </body>
</html>


