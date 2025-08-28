package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.MedicineDao;
import com.model.Medicine;


@WebServlet("/AdminMedicinesServlet")
public class AdminMedicinesServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private MedicineDao medicineDao = new MedicineDao();
    
    public AdminMedicinesServlet() {
        super();
       
    }
    
    // Handles displaying list and search
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// Optionally implement search/filtering
        String searchName = request.getParameter("searchName");
        String searchType = request.getParameter("searchType");
        List<Medicine> medicines;

        if ((searchName != null && !searchName.trim().isEmpty()) || (searchType != null && !searchType.trim().isEmpty())) {
            // Add search Medicines method in DAO accordingly
            medicines = medicineDao.searchMedicines(searchName, searchType);
        } else {
            medicines = medicineDao.getAllMedicines();
        }

        request.setAttribute("medicines", medicines);
        request.getRequestDispatcher("/admin/manageMedicines.jsp").forward(request, response);
    
	}


    // Handles Add, Edit, Delete
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String action = request.getParameter("action");

        if ("add".equalsIgnoreCase(action)) {
            Medicine med = new Medicine();
            med.setName(request.getParameter("name"));
            med.setType(request.getParameter("type"));
            med.setDescription(request.getParameter("description"));
            medicineDao.addMedicine(med);

        } else if ("edit".equalsIgnoreCase(action)) {
            Medicine med = new Medicine();
            med.setId(Integer.parseInt(request.getParameter("id")));
            med.setName(request.getParameter("name"));
            med.setType(request.getParameter("type"));
            med.setDescription(request.getParameter("description"));
            medicineDao.updateMedicine(med);

        } else if ("delete".equalsIgnoreCase(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            medicineDao.deleteMedicine(id);
        }

        response.sendRedirect(request.getContextPath() + "/AdminMedicinesServlet");
	}

}
