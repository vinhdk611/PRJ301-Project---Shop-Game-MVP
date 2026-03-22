<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Xác nhận thanh toán</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #001f3f, #000814);
            color: #fff;
            text-align: center;
            padding: 60px 20px;
        }
        .payment-box {
            background: rgba(255,255,255,0.1);
            padding: 40px;
            border-radius: 12px;
            display: inline-block;
            min-width: 400px;
            box-shadow: 0 0 15px rgba(0, 238, 255, 0.2);
        }
        button {
            background: linear-gradient(45deg, #00eaff, #007bff);
            color: #000;
            border: none;
            border-radius: 8px;
            padding: 12px 24px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 20px;
            transition: 0.3s ease;
        }
        button:hover {
            background: #00ffff;
            box-shadow: 0 0 12px #00eaff;
        }
        a {
            color: #00eaff;
            display: block;
            margin-top: 20px;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="payment-box">
        <h2>Xác nhận thanh toán</h2>
        <p>Tổng tiền cần thanh toán: 
            <strong><c:out value="${param.totalPrice}" />₫</strong>
        </p>

        <!-- Gửi đến PaymentServlet -->
        <form action="payment" method="post">
            <button type="submit" onclick="return confirm('Xác nhận thanh toán ?')">
                Xác nhận thanh toán
            </button>
        </form>

        <a href="cart.jsp">← Quay lại giỏ hàng</a>
    </div>
</body>
</html>
