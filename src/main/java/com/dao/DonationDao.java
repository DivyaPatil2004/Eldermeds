package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.connection.DBConnection;
import com.model.Donation;
public class DonationDao {
	public List<Donation> getDonationsByUserId(int userId) {
        List<Donation> donations = new ArrayList<>();
        String sql = "SELECT id, donor_id, name, type, quantity, expiry_date, status, created_at FROM donations WHERE donor_id = ? ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
             
            stmt.setInt(1, userId);
            
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Donation donation = new Donation();
                donation.setId(rs.getInt("id"));
                donation.setDonorId(rs.getInt("donor_id"));
                donation.setName(rs.getString("name"));
                donation.setType(rs.getString("type"));
                donation.setQuantity(rs.getInt("quantity"));
                donation.setExpiryDate(rs.getDate("expiry_date"));
                donation.setStatus(rs.getString("status"));
                donation.setCreatedAt(rs.getDate("created_at"));
                donations.add(donation);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return donations;
    }

    public void addDonation(Donation donation) {
        String sql = "INSERT INTO donations (donor_id, name, type, quantity, expiry_date, status, created_at) VALUES (?, ?, ?, ?, ?, ?, NOW())";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
             
            ps.setInt(1, donation.getDonorId());
            ps.setString(2, donation.getName());
            ps.setString(3, donation.getType());
            ps.setInt(4, donation.getQuantity());
            ps.setDate(5, donation.getExpiryDate());
            ps.setString(6, donation.getStatus());
            
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    public List<Donation> getAllDonationsWithDonor() {
        List<Donation> donations = new ArrayList<>();
        String sql = "SELECT d.*, u.name AS donor_name FROM donations d JOIN users u ON d.donor_id = u.id ORDER BY d.created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Donation donation = new Donation();
                donation.setId(rs.getInt("id"));
                donation.setDonorId(rs.getInt("donor_id"));
                donation.setDonorName(rs.getString("donor_name")); // Add donorName field in Donation model
                donation.setName(rs.getString("name"));
                donation.setType(rs.getString("type"));
                donation.setQuantity(rs.getInt("quantity"));
                donation.setExpiryDate(rs.getDate("expiry_date"));
                donation.setStatus(rs.getString("status"));
                donation.setCreatedAt(rs.getDate("created_at"));
                donations.add(donation);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return donations;
    }
    
    public boolean updateDonationStatus(int donationId, String status) {
        String sql = "UPDATE donations SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, donationId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    
 // Returns a list of Object arrays with [month, total]
    public List<Object[]> getDonationsByMonth() {
        List<Object[]> stats = new ArrayList<>();
        String sql = "SELECT DATE_FORMAT(created_at, '%Y-%m') AS month, COUNT(*) AS total " +
                     "FROM donations GROUP BY month ORDER BY month";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                stats.add(new Object[] { rs.getString("month"), rs.getInt("total") });
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return stats;
    }

    
    public List<Object[]> getDonationStatusStats() {
        List<Object[]> stats = new ArrayList<>();
        String sql = "SELECT status, COUNT(*) AS total FROM donations GROUP BY status";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                stats.add(new Object[] { rs.getString("status"), rs.getInt("total") });
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return stats;
    }


}
