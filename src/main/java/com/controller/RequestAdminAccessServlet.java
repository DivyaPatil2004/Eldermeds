package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.AdminRequestDao;
import com.user.User;


@WebServlet("/RequestAdminAccessServlet")
public class RequestAdminAccessServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private AdminRequestDao requestDao = new AdminRequestDao();
   
    public RequestAdminAccessServlet() {
        super();
        
    }


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
	    if (session == null) {
	        response.sendRedirect("login.jsp");
	        return;
	    }

	    User user = (User) session.getAttribute("user");
	    if (user == null) {
	        response.sendRedirect("login.jsp");
	        return;
	    }

	    // Add the admin access request
	    requestDao.addRequest(user.getId());
	    
	    // Set a success message in the session
	    session.setAttribute("message", "Admin access request submitted successfully.");

	    // Redirect based on role
	    switch(user.getRole()) {
	        case "donor":
	            response.sendRedirect(request.getContextPath() + "/donor/donor-dashboard.jsp");
	            break;
	        case "caretaker":
	            response.sendRedirect(request.getContextPath() + "/caretaker/caretaker-dashboard.jsp");
	            break;
	        default:
	            // For safety, fallback (you can customize)
	            response.sendRedirect(request.getContextPath() + "/login.jsp");
	            break;
	    }
	
	
     }	    

}
