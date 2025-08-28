package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/dashboard")
public class dashboard extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
    public dashboard() {
        super();
       
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("role") == null) {
            // User not logged in, redirect to login
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String role = ((String) session.getAttribute("role")).toLowerCase();

        switch (role) {
            case "admin":
                response.sendRedirect(request.getContextPath() + "/admin/admin-dashboard.jsp");
                break;
            case "donor":
                response.sendRedirect(request.getContextPath() + "/donor/donor-dashboard.jsp");
                break;
            case "caretaker":
                response.sendRedirect(request.getContextPath() + "/caretaker/caretaker-dashboard.jsp");
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/index.jsp");
                break;
        }
	}

	

}
