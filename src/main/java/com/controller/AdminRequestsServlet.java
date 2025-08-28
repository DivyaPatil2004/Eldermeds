package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.AdminRequestDao;
import com.model.AdminRequest;


@WebServlet("/AdminRequestsServlet")
public class AdminRequestsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private AdminRequestDao requestDao = new AdminRequestDao();
    
    public AdminRequestsServlet() {
        super();
        
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		List<AdminRequest> requests = requestDao.getAllRequests();
        request.setAttribute("requests", requests);
        request.getRequestDispatcher("/admin/adminRequests.jsp").forward(request, response);
    
	}

	
	
}
