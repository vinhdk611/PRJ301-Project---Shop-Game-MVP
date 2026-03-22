<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<footer class="site-footer">
    <div class="footer-container">
        
        <!-- Cột trái -->
        <div class="footer-section footer-links">
            <h3>Liên kết nhanh</h3>
            <ul>
                <li><a href="main_home">Trang chủ</a></li>
                <li><a href="list">Shop Acc</a></li>
                <c:if test="${not empty sessionScope.user && not sessionScope.user.isAdmin}">
                <li><a href="recharge.jsp">Nạp tiền</a></li>
                </c:if>
                <li><a href="chinh-sach.jsp">Chính sách & Bảo hành</a></li>
            </ul>
        </div>

        <!-- Cột giữa (logo + mô tả) -->
        <div class="footer-section footer-logo">
            <div class="footer-logo-inner">
                <img src="img/logo.png" alt="Shop Logo" class="footer-logo-img">
                <h2>Shop MVP</h2>
                <p>Uy tín – Nhanh chóng – An toàn.</p>
                <p>Nơi mua bán acc Roblox hàng đầu Việt Nam.</p>
            </div>
        </div>

        <!-- Cột phải -->
        <div class="footer-section footer-contact">
            <h3>Liên hệ</h3>
            <p>Email: <a href="mailto:shoplmht@gmail.com">shoplmht@gmail.com</a></p>
            <p>Zalo: <a href="https://zalo.me/0123456789" target="_blank">0123456789</a></p>
            <p>Facebook: <a href="https://facebook.com/shoproblox" target="_blank">fb.com/shoproblox</a></p>
            <p>Địa chỉ: Đại Học FPT, Hòa Lạc</p>
        </div>
    </div>

    <div class="footer-bottom">
        <p>&copy; 2025 Shop MVP. All rights reserved.</p>
    </div>
</footer>

<style>
/* ==== Tổng thể ==== */
.site-footer {
    background: #0f172a;
    color: #e5e7eb;
    font-family: "Segoe UI", Tahoma, sans-serif;
    padding: 50px 0 25px;
    border-top: 3px solid #2563eb;
}

/* ==== 3 cột cân đều ==== */
.footer-container {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    align-items: center;              /* căn giữa theo chiều dọc */
    text-align: center;
    max-width: 1200px;
    margin: 0 auto;
    gap: 40px;
}

/* ==== Logo giữa ==== */
.footer-logo {
    display: flex;
    justify-content: center;
    align-items: center;
    flex-direction: column;
}

.footer-logo-inner {
    text-align: center;
}

.footer-logo-img {
    width: 120px;
    height: 120px;
    object-fit: contain;
    margin: 0 auto 10px;
    border: none;
    box-shadow: none;
}

.footer-logo-inner h2 {
    color: #60a5fa;
    font-size: 22px;
    margin-bottom: 5px;
}

.footer-logo-inner p {
    color: #d1d5db;
    font-size: 14px;
    margin: 3px 0;
}

/* ==== Liên kết & liên hệ ==== */
.footer-section h3 {
    color: #60a5fa;
    margin-bottom: 12px;
    font-size: 16px;
}

.footer-links ul {
    list-style: none;
    padding: 0;
    margin: 0;
}

.footer-links li {
    margin-bottom: 8px;
}

.footer-links a,
.footer-contact a {
    color: #9ca3af;
    text-decoration: none;
    transition: color 0.3s;
}

.footer-links a:hover,
.footer-contact a:hover {
    color: #60a5fa;
}

.footer-contact p {
    margin: 6px 0;
    font-size: 14px;
}

/* ==== Bản quyền ==== */
.footer-bottom {
    text-align: center;
    margin-top: 40px;
    font-size: 14px;
    color: #9ca3af;
    border-top: 1px solid #1e293b;
    padding-top: 15px;
}

/* ==== Responsive ==== */
@media (max-width: 768px) {
    .footer-container {
        grid-template-columns: 1fr;
        text-align: center;
    }

    .footer-section {
        margin-bottom: 25px;
    }
}
</style>
