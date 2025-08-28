package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.UserDAO;
import com.user.User;


@WebServlet("/ManageUsersServlet")
public class ManageUsersServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	 private UserDAO userDao = new UserDAO();   
    
    public ManageUsersServlet() {
        super();
        
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 List<User> users = userDao.getAllUsers();
	     request.setAttribute("users", users);
	     request.getRequestDispatcher("/admin/manageUsers.jsp").forward(request, response);
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int userId = Integer.parseInt(request.getParameter("userId"));
        String action = request.getParameter("action");

        if ("updateRole".equals(action)) {
            String newRole = request.getParameter("role");
            userDao.updateUserRole(userId, newRole);
        } else if ("delete".equals(action)) {
            userDao.deleteUser(userId);
        }

        response.sendRedirect("ManageUsersServlet");
	}

}
