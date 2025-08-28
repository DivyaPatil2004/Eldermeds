package com.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.connection.Password;
import com.dao.UserDAO;
import com.user.User;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public LoginServlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = Password.sha256(request.getParameter("password"));  // Hash input

        UserDAO userDAO = new UserDAO();
        User user = userDAO.loginUser(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);        // Store full user object
            session.setAttribute("role", user.getRole()); // Store user role

            // Redirect based on role
            String role = user.getRole().toLowerCase();
            switch (role) {
                case "admin":
                    response.sendRedirect("admin/admin-dashboard.jsp");
                    break;
                case "donor":
                    response.sendRedirect("donor/donor-dashboard.jsp");
                    break;
                case "caretaker":
                    response.sendRedirect("caretaker/caretaker-dashboard.jsp");
                    break;
                default:
                    response.sendRedirect("index.jsp");
                    break;
            }
        } else {
            // Invalid credentials
            response.sendRedirect("login.jsp?msg=Invalid+Email+or+Password");
        }
    }
}
