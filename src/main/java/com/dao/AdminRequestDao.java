package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.connection.DBConnection;
import com.model.AdminRequest;

public class AdminRequestDao {
	
	
	public boolean addRequest(int userId) {
        String sql = "INSERT INTO admin_requests (user_id) VALUES (?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<AdminRequest> getAllRequests() {
    	 List<AdminRequest> requests = new ArrayList<>();
    	    String sql = "SELECT ar.id, ar.user_id, ar.request_date, ar.status, u.name, u.email "
    	               + "FROM admin_requests ar "
    	               + "JOIN users u ON ar.user_id = u.id "
    	               + "ORDER BY ar.request_date DESC";

    	    try (Connection conn = DBConnection.getConnection();
    	         PreparedStatement ps = conn.prepareStatement(sql);
    	         ResultSet rs = ps.executeQuery()) {

    	        while (rs.next()) {
    	            AdminRequest req = new AdminRequest();
    	            req.setId(rs.getInt("id"));
    	            req.setUserId(rs.getInt("user_id"));
    	            req.setRequestDate(rs.getTimestamp("request_date"));
    	            req.setStatus(rs.getString("status"));
    	            req.setUserName(rs.getString("name"));    // Add these fields to AdminRequest class
    	            req.setUserEmail(rs.getString("email"));
    	            requests.add(req);
    	        }
    	    } catch (SQLException e) {
    	        e.printStackTrace();
    	    }
    	    return requests;
    }

    public boolean updateRequestStatus(int requestId, String status) {
        String sql = "UPDATE admin_requests SET status=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, requestId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
        
        
    }
    public boolean hasPendingRequest(int userId) {
        String sql = "SELECT COUNT(*) FROM admin_requests WHERE user_id = ? AND status = 'Pending'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

}
