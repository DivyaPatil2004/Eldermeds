package com.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.connection.Password;
import com.dao.UserDAO;
import com.user.User;


@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
    public RegisterServlet() {
        super();
        
    }


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		    String username = request.getParameter("name");
	        String email = request.getParameter("email");
	        String password = Password.sha256(request.getParameter("password")); // hash password
	        String role = request.getParameter("role"); // ADMIN, DONOR, CARETAKER

	        User user = new User(username, email, password, role);
	        UserDAO userDAO = new UserDAO();

	        boolean success = userDAO.registerUser(user);

	        if (success) {
	            response.sendRedirect("login.jsp?msg=Registered Successfully, Please Login");
	        } else {
	            response.sendRedirect("register.jsp?msg=Error! Try Again");
	        }
	}

}
