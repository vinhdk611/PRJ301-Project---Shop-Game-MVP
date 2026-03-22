<%-- 
    Document   : edit_acc
    Created on : Oct 25, 2025, 4:41:07 PM
    Author     : OS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Chỉnh sửa tài khoản</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body class="prf">
        <div class="wrapper">
            <jsp:include page="header.jsp" />
            <c:if test="${not empty mess}">
                <div class="message-box message-error">${mess}</div>
            </c:if>

            <div class="content">
                <div class="profile-container">

                    <form action="editAcc" method="post" class="form-wrapper">
                        <h2>Chỉnh sửa tài khoản: <c:out value="${account.username_in_game}" /></h2>
                        
                        <label for="acc_name">Tên hiển thị (Acc name):</label>
                        
                        <input type="text" id="acc_name" name="acc_name" value="<c:out value='${account.acc_name}' />" required>

                        <label for="game_name">Tên game:</label>
                        <input type="text" id="game_name" name="game_name" value="<c:out value='${account.game_name}' />" required>

                        <label for="username_in_game">Username:</label>
                        <input type="text" id="username_in_game" name="username_in_game" value="<c:out value='${account.username_in_game}' />" required>

                        <label for="password_in_game">Password:</label>
                        <input type="text" id="password_in_game" name="password_in_game" value="<c:out value='${account.password_in_game}' />" required>

                        <label for="description">Mô tả:</label>
                        <textarea id="description" name="description" rows="3"><c:out value="${account.description}" /></textarea>

                        <label for="price">Giá:</label>
                        <input type="number" step="0.01" id="price" name="price" value="<c:out value='${account.price}' />" required>

                        <label for="img_url">URL ảnh:</label>
                        <input type="text" id="img_url" name="img_url" value="<c:out value='${account.img_url}' />"/>

                        <div class="form-actions">
                            <button name="acc_id" value="${account.account_id}" type="submit" onclick="return confirm('Bạn có chắc muốn cập nhật acc này ?')" class="form-btn save">Cập nhật</button>
                            <a href="acc_manager.jsp"><button type="button" class="form-btn cancel">Hủy</button></a>
                        </div>
                    </form>

                </div>
            </div>

            <jsp:include page="footer.jsp" />
        </div>
    </body>
</html>

