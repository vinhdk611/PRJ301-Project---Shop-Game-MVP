<%-- recharge.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Nạp tiền</title>
    <link rel="stylesheet" href="styles.css"> 
</head>
<body class="rc">
<div class="wrapper">
    <jsp:include page="header.jsp" />

    <div class="container content">
        <div class="recharge-wrapper">
            <!-- === PHẦN 1: NẠP THEO SỐ TIỀN === -->
            <div class="recharge-container manual">
                <h2><i class="fa fa-wallet"></i> Nạp theo số tiền</h2>
                <form action="recharge" method="post" class="manual-form">
                    <label for="amount" class="form-label">Nhập số tiền muốn nạp (VNĐ):</label>
                    <input type="number" id="amount" name="amount" min="10000" step="1000" required>
                    <button type="submit">Nạp tiền</button>
                </form>

                <c:if test="${not empty messageManual}">
                    <p class="message ${messageType == 'success' ? 'success' : 'error'}">
                        ${messageManual}
                    </p>
                </c:if>
            </div>

            <!-- === PHẦN 2: NẠP THEO MỆNH GIÁ THẺ === -->
            <div class="recharge-container card">
                <h2><i class="fa fa-credit-card"></i> Nạp bằng thẻ</h2>
                <form action="recharge" method="post" class="card-form">
                    <div class="card-options">
                        <label class="card-option"><input type="radio" name="amount" value="10000"><span>10.000 VNĐ</span></label>
                        <label class="card-option"><input type="radio" name="amount" value="20000"><span>20.000 VNĐ</span></label>
                        <label class="card-option"><input type="radio" name="amount" value="50000"><span>50.000 VNĐ</span></label>
                        <label class="card-option"><input type="radio" name="amount" value="100000"><span>100.000 VNĐ</span></label>
                        <label class="card-option"><input type="radio" name="amount" value="500000"><span>500.000 VNĐ</span></label>
                        <label class="card-option"><input type="radio" name="amount" value="1000000"><span>1.000.000 VNĐ</span></label>
                    </div>
                    <button type="submit" class="card-submit">Nạp tiền</button>
                </form>

                <c:if test="${not empty messageCard}">
                    <p class="message ${messageType == 'success' ? 'success' : 'error'}">
                        ${messageCard}
                    </p>
                </c:if>
            </div>
        </div>
    </div>

    <jsp:include page="footer.jsp" />
</div>
</body>
</html>
