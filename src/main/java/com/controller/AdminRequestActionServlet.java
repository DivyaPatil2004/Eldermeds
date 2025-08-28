package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.AdminRequestDao;
import com.dao.UserDAO;
import com.model.AdminRequest;


@WebServlet("/AdminRequestActionServlet")
public class AdminRequestActionServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private AdminRequestDao requestDao = new AdminRequestDao();
    private UserDAO userDao = new UserDAO();
    
    
    public AdminRequestActionServlet() {
        super();
        
    }

	
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int requestId = Integer.parseInt(request.getParameter("requestId"));
        String action = request.getParameter("action"); // "approve" or "reject"

        if ("approve".equalsIgnoreCase(action)) {
            // Update request status
            requestDao.updateRequestStatus(requestId, "Approved");

            // Get userId for this request
            AdminRequest adminRequest = requestDao.getAllRequests().stream()
                .filter(r -> r.getId() == requestId).findFirst().orElse(null);
            if (adminRequest != null) {
                userDao.updateUserRole(adminRequest.getUserId(), "admin");
            }
        } else if ("reject".equalsIgnoreCase(action)) {
            requestDao.updateRequestStatus(requestId, "Rejected");
        }

        response.sendRedirect("AdminRequestsServlet");
    
	}

}
