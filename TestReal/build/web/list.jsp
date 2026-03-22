<%-- 
    Document   : list
    Created on : Oct 26, 2025, 11:10:42 AM
    Author     : OS
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Danh sách tài khoản Roblox</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="wrapper">
            <jsp:include page="header.jsp" />

            <section class="category-bar">
                <div class="category-container">
                    <a href="category?category=Grow A Garden" class="category-item">
                        <img src="https://tr.rbxcdn.com/180DAY-281592db9fdcec60e17aed78369ee0fd/420/420/Hat/Webp/noFilter" alt="Grow a Garden">
                        <span>Acc Grow a garden</span>
                    </a>
                    <a href="category?category=Blox fruit" class="category-item">
                        <img src="https://tiermaker.com/images/media/template_images/2024/16591142/blox-fruits-devil-fruits-16591142/images-13.png" alt="Blox fruit">
                        <span>Acc Bloxfruit taq hiếm</span>
                    </a>
                    <a href="category?category=Roblox" class="category-item">
                        <img src="https://devforum-uploads.s3.dualstack.us-east-2.amazonaws.com/uploads/original/4X/0/e/e/0eeeb19633422b1241f4306419a0f15f39d58de9.png" alt="Acc roblox">
                        <span>Acc Roblox</span>
                    </a>
                    <a href="category?category=Free Fire" class="category-item">
                        <img src="https://cdn.aptoide.com/imgs/6/3/1/6318b63b5c79ac8c878b0ae92c302f5e_icon.png" alt="Acc Free Fire">
                        <span>Acc Free Fire</span>
                    </a>
                    <a href="category?category=Liên Quân Mobile" class="category-item">
                        <img src="https://chplay-app.com/wp-content/uploads/2018/02/logo-2.jpg" alt="Acc LQMB">
                        <span>Acc Liên Quân</span>
                    </a>
                    <a href="category?category=Genshin" class="category-item">
                        <img src="https://play-lh.googleusercontent.com/YQqyKaXX-63krqsfIzUEJWUWLINxcb5tbS6QVySdxbS7eZV7YB2dUjUvX27xA0TIGtfxQ5v-tQjwlT5tTB-O" alt="Acc Genshin Impact">
                        <span>Acc Genshin</span>
                    </a>
                    <a href="category?category=all" class="category-item">
                        <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Symbol_Resin_Code_7_OTHER.svg/1698px-Symbol_Resin_Code_7_OTHER.svg.png" alt="All">
                        <span>All</span>
                    </a>
                </div>
            </section>
            <div class="content">
                <section class="products">
                    <c:choose>
                        <c:when test="${not empty query}">
                            <c:choose>
                                <c:when test="${empty list}">
                                    <h2>Không tìm thấy "${query}"</h2>
                                </c:when>
                                <c:otherwise>
                                    <h2>Kết quả tìm kiếm "${query}" :</h2>
                                </c:otherwise>
                            </c:choose>
                        </c:when>

                        <c:when test="${not empty category}">
                            <h2>Danh mục: ${category}</h2>
                        </c:when>

                        <c:otherwise>
                            <h2>Danh sách tất cả acc trong shop</h2>
                        </c:otherwise>
                    </c:choose>


                    <div class="product-list">
                        <c:forEach var="acc" items="${list}">
                            <div class="product-card">
                                <img src="${acc.img_url}" alt="${acc.acc_name}">
                                <h3>${acc.acc_name}</h3>
                                <p>Ấn chi tiết để thanh toán/tìm hiểu thêm</p>
                                <c:choose>
                                    <c:when test="${sessionScope.user.isRecharge and not sessionScope.user.has_used_first_discount}">
                                        <p class="price">
                                            <span class="original-price">${acc.formattedPrice}</span> 
                                            <span class="discounted-price">
                                                ${acc.discountFormattedPrice}
                                            </span>
                                        </p>
                                    </c:when>
                                    <c:otherwise>
                                        <p class="price">${acc.formattedPrice}</p>
                                    </c:otherwise>
                                </c:choose>
                                <form action="list" method="post">
                                    <input type="hidden" name="id" value="${acc.account_id}">
                                    <button type="submit">Chi tiết</button>
                                </form>
                            </div>
                        </c:forEach>
                    </div>
                </section>
            </div>
            <jsp:include page="footer.jsp" />
        </div>
    </body>
</html>


