/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package controller.cart;

import dal.CartsDAO;
import dal.GameAccountsDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import model.CartItems;
import model.Carts;
import model.GameAccounts;
import model.Users;

/**
 *
 * @author OS
 */
@WebServlet(name="DeleteCartItemsServlet", urlPatterns={"/delete_cart"})
public class DeleteCartItemsServlet extends HttpServlet {
   
    /** 
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code> methods.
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
            out.println("<title>Servlet DeleteCartItemsServlet</title>");  
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet DeleteCartItemsServlet at " + request.getContextPath () + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    } 

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /** 
     * Handles the HTTP <code>GET</code> method.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("user") != null) {
            Users user = (Users) session.getAttribute("user");
            int user_id = user.getUser_id();

            CartsDAO cdao = new CartsDAO();
            Carts userCart = cdao.getCartsByUserId(user_id);
            int cart_id = userCart.getCart_id();

            List<CartItems> items = cdao.getAllCartItemsByCartId(cart_id);
            Map<CartItems, GameAccounts> cartMap = new LinkedHashMap<>();
            GameAccountsDAO gdao = new GameAccountsDAO();
            double total = 0;

            for (CartItems item : items) {
                GameAccounts account = gdao.getGameAccountsById(item.getAccount_id());
                total += account.getPrice();
                cartMap.put(item, account);
            }

            request.setAttribute("cartMap", cartMap);
            request.setAttribute("totalPrice", total);
            request.getRequestDispatcher("cart.jsp").forward(request, response);
        } else {
            request.setAttribute("mess", "Vui lòng đăng nhập để thực hiện các tính năng!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
        //processRequest(request, response);
    } 

    /** 
     * Handles the HTTP <code>POST</code> method.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        int cart_item_id = Integer.parseInt(request.getParameter("cart_item_id"));
        CartsDAO cdao = new CartsDAO();
        cdao.deleteCartItems(cart_item_id);
        response.sendRedirect("display_cart");
        //processRequest(request, response);
    }

    /** 
     * Returns a short description of the servlet.
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
