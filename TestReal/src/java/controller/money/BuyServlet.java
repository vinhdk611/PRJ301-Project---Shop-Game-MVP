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
import model.Carts;
import model.GameAccounts;
import model.Orders;
import model.Users;

/**
 *
 * @author OS
 */
@WebServlet(name = "BuyServlet", urlPatterns = {"/buy"})
public class BuyServlet extends HttpServlet {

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
            out.println("<title>Servlet BuyServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet BuyServlet at " + request.getContextPath() + "</h1>");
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
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int account_id = Integer.parseInt(request.getParameter("acc_id"));
        HttpSession session = request.getSession();

        if (session.getAttribute("user") == null) {
            request.setAttribute("mess", "Vui lòng đăng nhập để thực hiện các tính năng!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        Users user = (Users) session.getAttribute("user");
        int user_id = user.getUser_id();

        GameAccountsDAO gdao = new GameAccountsDAO();
        UsersDAO udao = new UsersDAO();
        OrdersDAO odao = new OrdersDAO();
        CartsDAO cdao = new CartsDAO();

        GameAccounts gameAccount = gdao.getGameAccountsById(account_id);

        if (gameAccount == null || gameAccount.isIsSell()) {
            request.setAttribute("mess", "Tài khoản này đã được bán hoặc không tồn tại!");
            request.getRequestDispatcher("home.jsp").forward(request, response);
            return;
        }

        double price = gameAccount.getPrice();
        
        if (!user.isHas_used_first_discount()) {
            price = price * 0.5;
            user.setHas_used_first_discount(true);
            udao.markUsedFirstDiscount(user.getUser_id());
            gdao.updatePrice(account_id, price);
        }
        
        double balance = user.getBalance();
        if (balance < price) {
            request.setAttribute("mess", "Số dư tài khoản chưa đủ. Vui lòng nạp thêm!!");
            request.getRequestDispatcher("recharge.jsp").forward(request, response);
            return;
        }

        int order_id = odao.addOrder(user_id);
        Orders order = odao.getAddOrderById(order_id);

        odao.addOrderDetail(order.getOrder_id(), account_id, price);
        odao.updateTotal(price, order.getOrder_id());

        Users seller = udao.getUserById(gameAccount.getSell_id());
        udao.updateUserBalance(user_id, balance - price);
        udao.updateUserBalance(seller.getUser_id(), seller.getBalance() + price);

        user.setBalance(balance - price);
        session.setAttribute("user", user);

        gdao.markAsSold(account_id);

        Carts userCart = cdao.getCartsByUserId(user_id);
        if (userCart != null) {
            cdao.deleteCartItemByAccountId(userCart.getCart_id(), account_id);
        }

        request.setAttribute("mess", "Thanh toán thành công! Cảm ơn bạn đã mua hàng tại Shop Acc Roblox.<br> Hãy quay lại <a href='home.jsp'>trang chủ</a> để gửi phản hồi và giúp chúng tôi phục vụ tốt hơn ");
        List<Orders> list = odao.getAllOrdersByUserID(user_id);
        request.setAttribute("orderList", list);
        request.getRequestDispatcher("order.jsp").forward(request, response);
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
