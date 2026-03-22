/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller.product;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.GameAccounts;
import dal.GameAccountsDAO;
import java.util.List;

/**
 *
 * @author OS
 */
@WebServlet(name = "EditAccServlet", urlPatterns = {"/editAcc"})
public class EditAccServlet extends HttpServlet {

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
            out.println("<title>Servlet EditAccServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet EditAccServlet at " + request.getContextPath() + "</h1>");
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
        int acc_id = Integer.parseInt(request.getParameter("acc_id"));
        GameAccountsDAO gdao = new GameAccountsDAO();
        GameAccounts acc = gdao.getGameAccountsById(acc_id);
        request.setAttribute("account", acc);
        request.getRequestDispatcher("edit_acc.jsp").forward(request, response);
        //processRequest(request, response);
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
        String message = "";
        int acc_id = Integer.parseInt(request.getParameter("acc_id"));
        String acc_name = request.getParameter("acc_name");
        String game_name = request.getParameter("game_name");
        String username = request.getParameter("username_in_game");
        String password = request.getParameter("password_in_game");
        String description = request.getParameter("description");
        String img_url = request.getParameter("img_url");
        try {
            double price = Double.parseDouble(request.getParameter("price"));
            GameAccountsDAO gdao = new GameAccountsDAO();
            GameAccounts check = gdao.getGameAccountsByUserName(username);
            if (check == null || check.getAccount_id() == acc_id) {
                message = "Đã cập nhật thành công!!";
                gdao.editAccount(acc_id, acc_name, game_name, username,
            password, description, price, img_url);
                List<GameAccounts> list = gdao.getAllGameAccounts();
                request.setAttribute("list", list);
                request.setAttribute("mess", message);
                request.getRequestDispatcher("acc_manager.jsp").forward(request, response);
            } else {
                message = "Username đã tồn tại !!";
                request.setAttribute("mess", message);
                request.getRequestDispatcher("edit_acc.jsp").forward(request, response);
            }
        } catch (Exception e) {
            message = "Giá acc không hợp lệ !!";
            request.setAttribute("mess", message);
            request.getRequestDispatcher("edit_acc.jsp").forward(request, response);
        }

        //processRequest(request, response);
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
