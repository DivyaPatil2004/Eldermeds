package com.dao;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.connection.DBConnection;
import com.model.Medicine;
public class MedicineDao {
     
	 // Fetch all medicines sorted by name
    public List<Medicine> getAllMedicines() {
        List<Medicine> meds = new ArrayList<>();
        String sql = "SELECT * FROM medicines ORDER BY name";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Medicine med = new Medicine();
                med.setId(rs.getInt("id"));
                med.setName(rs.getString("name"));
                med.setType(rs.getString("type"));
                med.setDescription(rs.getString("description"));
                med.setCreatedAt(rs.getTimestamp("created_at"));
                med.setUpdatedAt(rs.getTimestamp("updated_at"));
                meds.add(med);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return meds;
    }

    // Search medicines by name and/or type (partial case-insensitive search)
    public List<Medicine> searchMedicines(String name, String type) {
        List<Medicine> meds = new ArrayList<>();

        StringBuilder sql = new StringBuilder("SELECT * FROM medicines WHERE 1=1");
        if (name != null && !name.trim().isEmpty()) {
            sql.append(" AND LOWER(name) LIKE LOWER(?)");
        }
        if (type != null && !type.trim().isEmpty()) {
            sql.append(" AND LOWER(type) LIKE LOWER(?)");
        }
        sql.append(" ORDER BY name");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int index = 1;
            if (name != null && !name.trim().isEmpty()) {
                ps.setString(index++, "%" + name.trim() + "%");
            }
            if (type != null && !type.trim().isEmpty()) {
                ps.setString(index++, "%" + type.trim() + "%");
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Medicine med = new Medicine();
                med.setId(rs.getInt("id"));
                med.setName(rs.getString("name"));
                med.setType(rs.getString("type"));
                med.setDescription(rs.getString("description"));
                med.setCreatedAt(rs.getTimestamp("created_at"));
                med.setUpdatedAt(rs.getTimestamp("updated_at"));
                meds.add(med);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return meds;
    }

    // Add new medicine
    public boolean addMedicine(Medicine med) {
        String sql = "INSERT INTO medicines (name, type, description) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, med.getName());
            ps.setString(2, med.getType());
            ps.setString(3, med.getDescription());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Update existing medicine
    public boolean updateMedicine(Medicine med) {
        String sql = "UPDATE medicines SET name=?, type=?, description=?, updated_at=NOW() WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, med.getName());
            ps.setString(2, med.getType());
            ps.setString(3, med.getDescription());
            ps.setInt(4, med.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Delete medicine by id
    public boolean deleteMedicine(int id) {
        String sql = "DELETE FROM medicines WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


}
