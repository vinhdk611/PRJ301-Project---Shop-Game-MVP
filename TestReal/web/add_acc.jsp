<%-- 
    Document   : add_acc
    Created on : Oct 26, 2025, 8:12:36 AM
    Author     : OS
--%>

<%-- 
    Document   : add_acc
    Created on : Oct 26, 2025
    Author     : OS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Thêm tài khoản game mới</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="wrapper">
            <!-- Header -->
            <jsp:include page="header.jsp" />

            <!-- Thông báo -->
            <c:if test="${not empty mess}">
                <div class="message-box message-error">
                    <c:out value="${mess}" />
                </div>
            </c:if>

            <!-- Form thêm tài khoản -->
            <div class="content">
                <form action="addAcc" method="post" class="form-wrapper">
                    <h2>➕ Thêm tài khoản game mới</h2>

                    <!-- Truyền ID người bán -->
                    <input type="hidden" name="sell_id" value="${sessionScope.user.user_id}" />
                    
                    <label for="acc_name">Tên hiển thị (Acc name):</label>
                    <input type="text" id="acc_name" name="acc_name" 
                           placeholder="Nhập tên hiển thị cho tài khoản (ví dụ: Acc VIP Liên Minh, Acc Skin hiếm, ...)" 
                           required>
                    
                    <label for="game_name">Tên game:</label>
                    <input type="text" id="game_name" name="game_name" placeholder="Ví dụ: Liên Minh Huyền Thoại" required>

                    <label for="username_in_game">Tên đăng nhập (trong game):</label>
                    <input type="text" id="username_in_game" name="username_in_game" placeholder="Nhập username trong game" required>

                    <label for="password_in_game">Mật khẩu:</label>
                    <input type="text" id="password_in_game" name="password_in_game" placeholder="Nhập password tài khoản" required>

                    <label for="description">Mô tả:</label>
                    <textarea id="description" name="description" rows="3" placeholder="Mô tả thêm về acc (rank, skin, vật phẩm,...)"></textarea>

                    <label for="price">Giá bán (VNĐ):</label>
                    <input type="number" step="0.01" id="price" name="price" placeholder="Nhập giá" required>

                    <label for="img_url">URL ảnh minh họa:</label>
                    <input type="text" id="img_url" name="img_url" placeholder="Dán link hình ảnh (nếu có)">

                    <div class="form-actions">
                        <button type="submit" class="form-btn save">💾 Thêm tài khoản</button>
                        <a href="a_manager"><button type="button" class="form-btn cancel">⬅ Quay lại</button></a>
                    </div>
                </form>
            </div>

            <!-- Footer -->
            <jsp:include page="footer.jsp" />
        </div>
    </body>
</html>

