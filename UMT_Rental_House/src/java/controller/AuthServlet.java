/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.User;
import model.UserDAO;

@WebServlet("/AuthServlet")
public class AuthServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("login".equals(action)) {
            String user = request.getParameter("username");
            String pass = request.getParameter("password");
            User authenticatedUser = userDAO.loginCheck(user, pass);

            if (authenticatedUser != null) {
                HttpSession session = request.getSession();
                session.setAttribute("currentUser", authenticatedUser);
                response.sendRedirect("DashboardServlet");
            } else {
                response.sendRedirect("login.jsp?error=Invalid Credentials");
            }
        } else if ("register".equals(action)) {
            User newUser = new User(
                request.getParameter("username"),
                request.getParameter("password"),
                "user",
                request.getParameter("name"),
                request.getParameter("matricNo"),
                request.getParameter("email"),
                request.getParameter("phone")
            );
            if (userDAO.registerUser(newUser)) {
                response.sendRedirect("login.jsp?msg=Registration Success. Login Now!");
            } else {
                response.sendRedirect("register.jsp?error=Username already taken");
            }
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect("login.jsp");
    }
}