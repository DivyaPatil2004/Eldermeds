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
	     String password = Password.sha256(request.getParameter("password")); // hash input
         
	     
	     //Create session and store user
         UserDAO userDAO = new UserDAO();
         User user = userDAO.loginUser(email, password);

         if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user); // store user in session

            // redirect based on role
            if ("admin".equals(user.getRole())) {
                response.sendRedirect("admin/admin-dashboard.jsp");
            } else if ("donor".equals(user.getRole())) {
                response.sendRedirect("donor/donor-dashboard.jsp");
            } else if ("caretaker".equals(user.getRole())) {
                response.sendRedirect("caretaker/caretaker-dashboard.jsp");
            } else {
                response.sendRedirect("index.jsp");
            }
          } 
         else {
            response.sendRedirect("login.jsp?msg=Invalid Email or Password");
        }
	}

}
