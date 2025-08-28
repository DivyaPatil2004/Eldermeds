package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.DonationDao;
import com.model.Donation;


@WebServlet("/AdminDonationsServlet")
public class AdminDonationsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private DonationDao donationDao = new DonationDao();
    
    public AdminDonationsServlet() {
        super();
        
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		List<Donation> donations = donationDao.getAllDonationsWithDonor();
        request.setAttribute("donations", donations);
        request.getRequestDispatcher("/admin/manageDonations.jsp").forward(request, response);
    
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int donationId = Integer.parseInt(request.getParameter("donationId"));
        String status = request.getParameter("status");
        donationDao.updateDonationStatus(donationId, status);
        response.sendRedirect(request.getContextPath() + "/AdminDonationsServlet");
	}

}
