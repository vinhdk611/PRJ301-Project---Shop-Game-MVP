<%-- 
    Document   : header
    Created on : Oct 19, 2025, 4:06:22 PM
    Author     : OS
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<header>
    <div class="container header-flex">
        <h1 class="logo">
            <a href="main_home">
                <img src="img/logo.png" alt="Shoplmht" style="width: 150px; height: auto;"> 
            </a>
        </h1>

        <form action="search" method="get" class="search-bar">
            <input type="text" name="query" placeholder="Tìm acc Roblox..." required>
            <button type="submit"><img src="img/search.png" alt="Tìm Kiếm"></button>
        </form>

        <nav>
            <ul>
                <li><a href="main_home" title="Trang chủ"><img src="img/home.png" alt="Trang chủ"></a></li>
                <li><a href="list" title="Danh sách Acc"><img src="img/acc.png" alt="Danh sách Acc"></a></li>

                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <c:if test="${sessionScope.user.isSeller || sessionScope.user.isAdmin}">
                            <li><a href="a_manager" title="Quản lý tài khoản"><img src="img/acc_manager.png" alt="Quản lý tài khoản"></a></li>
                        </c:if>
                        <c:if test="${sessionScope.user.isAdmin}">
                            <li><a href="u_manager" title="Quản lý user"><img src="img/user_manager.png" alt="Quản lý user"></a></li>
                        </c:if>
                            <c:if test="${not sessionScope.user.isAdmin}">
                                <li><a href="display_cart" title="Giỏ hàng"><img src="img/cart.png" alt="Giỏ hàng"></a></li>
                                <li><a href="recharge.jsp" title="Nạp tiền"><img src="img/money.png" alt="Nạp tiền"></a></li>
                                <li><a href="display_order" title="Lịch sử đơn hàng"><img src="img/order.png" alt="Lịch sử đơn hàng"></a></li>
                            </c:if>
                        
                        <li><a href="profile" title="Tài khoản">
                                <c:if test="${sessionScope.user.isAdmin}">
                                    <img src="img/admin.png" alt="Tài Khoản">
                                </c:if>
                                <c:if test="${not sessionScope.user.isAdmin}">
                                    <img src="img/user.png" alt="Tài Khoản">
                                </c:if>
                            </a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li><a href="login.jsp" title="Đăng nhập">Login</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </nav>
    </div>
</header>
