package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.DonationDao;
import com.model.Donation;
import com.user.User;


@WebServlet("/MyDonationsServlet")
public class MyDonationsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private DonationDao donationDao = new DonationDao();
    public MyDonationsServlet() {
        super();
        
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        List<Donation> donationsList = donationDao.getDonationsByUserId(user.getId());

        request.setAttribute("myDonations", donationsList);
        request.getRequestDispatcher("donor/myDonations.jsp").forward(request, response);
    
	}

	
	

}
