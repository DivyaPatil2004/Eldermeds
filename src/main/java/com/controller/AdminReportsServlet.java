package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.DonationDao;
import com.dao.UserDAO; // ensure DAO class is named UserDAO

@WebServlet("/AdminReportsServlet")
public class AdminReportsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DonationDao donationDao = new DonationDao(); 
    private UserDAO userDao = new UserDAO();
    
    public AdminReportsServlet() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Donation trends section
        List<Object[]> donationsByMonth = donationDao.getDonationsByMonth();
        request.setAttribute("donationsByMonth", donationsByMonth);

        // User role statistics section
        List<Object[]> userRoleStats = userDao.getUserRoleStats();
        request.setAttribute("userRoleStats", userRoleStats);
        
        // Donation status distribution 
        List<Object[]> donationStatusStats = donationDao.getDonationStatusStats();
        request.setAttribute("donationStatusStats", donationStatusStats);
        // Forward to JSP
        request.getRequestDispatcher("/admin/reports.jsp").forward(request, response);
    }
}
