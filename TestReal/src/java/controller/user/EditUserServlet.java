/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller.user;

import dal.UsersDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Users;

/**
 *
 * @author OS
 */
@WebServlet(name = "EditUserServlet", urlPatterns = {"/edit_user"})
public class EditUserServlet extends HttpServlet {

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
            out.println("<title>Servlet EditUserServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet EditUserServlet at " + request.getContextPath() + "</h1>");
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
        Users currentUser = (Users) request.getSession().getAttribute("user");
        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            String username = request.getParameter("username").trim();
            String fullName = request.getParameter("full_name").trim();
            String email = request.getParameter("email").trim();
            String newPassword = request.getParameter("password");
            String newAvt = request.getParameter("avt");
            if (newPassword == null) newPassword = "";
            newPassword = newPassword.trim();
            if(newAvt == null) newAvt = "";
            UsersDAO udao = new UsersDAO();
            
            Users check = udao.getUserByUsername(username);
            if (check != null && check.getUser_id() != currentUser.getUser_id()) {
                request.setAttribute("mess", "Tên đăng nhập đã tồn tại !!");
                request.getRequestDispatcher("edit_user.jsp").forward(request, response);
            } else {
                currentUser.setUsername(username);
                currentUser.setFull_name(fullName +"-abc");
                currentUser.setEmail(email);
                currentUser.setAvt(newAvt);

                if (!newPassword.isEmpty()) {
                    currentUser.setPassword(newPassword);
                }
                if (!newAvt.isEmpty()) {
                    currentUser.setAvt(newAvt);
                }
                

                udao.updateUserInfo(currentUser);
                request.getSession().setAttribute("user", currentUser);
                request.setAttribute("getUser", currentUser);
                request.setAttribute("mess", "Cập nhật thông tin thành công!");
                request.getRequestDispatcher("user_detail.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("mess", "Lỗi khi cập nhật: " + e.getMessage());
            request.getRequestDispatcher("edit_user.jsp").forward(request, response);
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
