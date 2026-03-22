package controller.cart;

import dal.CartsDAO;
import dal.UsersDAO;
import dal.GameAccountsDAO;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.CartItems;
import model.Carts;
import model.GameAccounts;
import model.Users;

@WebServlet(name = "PaymentServlet", urlPatterns = {"/payment"})
public class PaymentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Users user = (Users) session.getAttribute("user");

        if (user == null) {
            request.setAttribute("mess", "Vui lòng đăng nhập trước khi thanh toán!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        int user_id = user.getUser_id();
        CartsDAO cdao = new CartsDAO();
        GameAccountsDAO gdao = new GameAccountsDAO();
        UsersDAO udao = new UsersDAO();

        // Lấy giỏ hàng
        Carts cart = cdao.getCartsByUserId(user_id);
        List<CartItems> items = cdao.getAllCartItemsByCartId(cart.getCart_id());

        double totalPrice = 0;
        for (CartItems item : items) {
            GameAccounts acc = gdao.getGameAccountsById(item.getAccount_id());
            totalPrice += acc.getPrice();
        }

        // Kiểm tra số dư
        if (user.getBalance() < totalPrice) {
            request.setAttribute("mess", "Số dư không đủ để thanh toán!");
            request.getRequestDispatcher("cart.jsp").forward(request, response);
            return;
        }

        // Trừ tiền
        double newBalance = user.getBalance() - totalPrice;
        udao.updateUserBalance(user_id, newBalance);
        user.setBalance(newBalance); // cập nhật lại session
        request.setAttribute("mess", "Thanh toán thành công! Số dư còn lại: " + newBalance + "₫");

        // Chuyển hướng sang trang thông báo
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }
}