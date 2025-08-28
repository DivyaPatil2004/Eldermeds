package com.controller;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.DonationDao;
import com.model.Donation;
import com.user.User;


@WebServlet("/DonateMedicineServlet")
public class DonateMedicineServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private DonationDao donationDao = new DonationDao();
   
    public DonateMedicineServlet() {
        super();
       
    }

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 HttpSession session = request.getSession(false);
	        if (session == null || session.getAttribute("user") == null) {
	            response.sendRedirect("login.jsp");
	            return;
	        }

	        User user = (User) session.getAttribute("user");

	        String name = request.getParameter("name");
	        String type = request.getParameter("type");
	        int quantity = Integer.parseInt(request.getParameter("quantity"));
	        Date expiryDate = Date.valueOf(request.getParameter("expiry_date"));

	        Donation donation = new Donation();
	        donation.setDonorId(user.getId());
	        donation.setName(name);
	        donation.setType(type);
	        donation.setQuantity(quantity);
	        donation.setExpiryDate(expiryDate);
	        donation.setStatus("Pending"); // Default status

	        donationDao.addDonation(donation);

	        response.sendRedirect("MyDonationsServlet"); // Redirect to list after adding
	    
	}

}
