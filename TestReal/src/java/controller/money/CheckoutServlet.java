/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller.money;

import dal.CartsDAO;
import dal.GameAccountsDAO;
import dal.OrdersDAO;
import dal.UsersDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;
import model.CartItems;
import model.Carts;
import model.GameAccounts;
import model.Orders;
import model.Users;

/**
 *
 * @author OS
 */
@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet CheckoutServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet CheckoutServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Users user = (Users) session.getAttribute("user");
        Map<CartItems, GameAccounts> cartMap
                = (Map<CartItems, GameAccounts>) session.getAttribute("cartMap");

        if (cartMap == null || cartMap.isEmpty()) {
            request.setAttribute("mess", "Giỏ hàng trống, không thể thanh toán!");
            request.getRequestDispatcher("cart.jsp").forward(request, response);
            return;
        }

        double total = 0;
        for (GameAccounts acc : cartMap.values()) {
            total += acc.getPrice();
        }

        if (user.getBalance() < total) {
            request.setAttribute("mess", "Số dư tài khoản chưa đủ. Vui lòng nạp thêm!!");
            request.getRequestDispatcher("recharge.jsp").forward(request, response);
            return;
        }

        // Bước 1: Trừ tiền ngay lập tức
        UsersDAO udao = new UsersDAO();
        double newBalance = user.getBalance() - total;
        udao.updateUserBalance(user.getUser_id(), newBalance);
        user.setBalance(newBalance);  // cập nhật session ngay
        session.setAttribute("user", user);

        // Bước 2: Tạo đơn hàng và chi tiết đơn
        OrdersDAO odao = new OrdersDAO();
        int order_id = odao.addOrder(user.getUser_id());
        for (GameAccounts acc : cartMap.values()) {
            odao.addOrderDetail(order_id, acc.getAccount_id(), acc.getPrice());
        }
        odao.updateTotal(total, order_id);

        // Bước 3: Cập nhật tiền người bán và đánh dấu sản phẩm đã bán
        GameAccountsDAO gdao = new GameAccountsDAO();
        for (GameAccounts acc : cartMap.values()) {
            int seller_id = acc.getSell_id();
            Users seller = udao.getUserById(seller_id);
            udao.updateUserBalance(seller_id, seller.getBalance() + acc.getPrice());
            gdao.markAsSold(acc.getAccount_id());
        }

        // Bước 4: Xóa sản phẩm khỏi giỏ hàng
        CartsDAO cdao = new CartsDAO();
        Carts userCart = cdao.getCartsByUserId(user.getUser_id());
        for (GameAccounts acc : cartMap.values()) {
            cdao.deleteCartItemByAccountId(userCart.getCart_id(), acc.getAccount_id());
        }

        // Bước 5: Xóa cartMap khỏi session
        session.removeAttribute("cartMap");

        // Bước 6: Hiển thị thông báo thành công
        request.setAttribute("mess", "Thanh toán thành công! Số dư còn lại: " + newBalance + "₫<br> Cảm ơn bạn đã mua hàng tại Shop Acc Roblox.<br> Hãy quay lại <a href='home.jsp'>trang chủ</a> để gửi phản hồi và giúp chúng tôi phục vụ tốt hơn");
        List<Orders> list = odao.getAllOrdersByUserID(user.getUser_id());
        request.setAttribute("orderList", list);
        request.getRequestDispatcher("order.jsp").forward(request, response);
    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("cart.jsp");
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}


