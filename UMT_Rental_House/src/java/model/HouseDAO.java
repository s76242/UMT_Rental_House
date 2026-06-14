/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

public class HouseDAO {
    public boolean insertHouse(House h) {
        String sql = "INSERT INTO houses (house_id, address, price, facilities, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, h.getHouseId());
            ps.setString(2, h.getAddress());
            ps.setDouble(3, h.getPrice());
            ps.setString(4, h.getFacilities());
            ps.setString(5, h.getStatus());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public ArrayList<House> getAllHouses() {
    ArrayList<House> list = new ArrayList<>();
    String sql = "SELECT * FROM houses";
    try (Connection conn = DBConnection.getConnection(); 
         PreparedStatement ps = conn.prepareStatement(sql); 
         ResultSet rs = ps.executeQuery()) {
        
        while (rs.next()) {
            // Sila pastikan parameter terakhir rs.getString("image_url") dimasukkan
            list.add(new House(
                rs.getString("house_id"),
                rs.getString("address"),
                rs.getDouble("price"),
                rs.getString("facilities"),
                rs.getString("status"),
                rs.getString("image_url") // Tambah parameter ke-6 ini
            ));
        }
    } catch (SQLException e) { 
        e.printStackTrace(); 
    }
    return list;
}
    public boolean deleteHouse(String id) {
        String sql = "DELETE FROM houses WHERE house_id = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean applyHouse(String username, String houseId) {
        String sql = "INSERT INTO applications (username, house_id, status) VALUES (?, ?, 'Pending')";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, houseId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public Map<String, Integer> getAdminDashboardStats(){
        Map<String, Integer> stats = new HashMap<>();
        String sqlTenants = "SELECT COUNT(*) FROM users WHERE role = 'user'";
        String sqlOccupied = "SELECT COUNT(*) FROM houses WHERE status = 'Rented'";
        String sqlUnoccupied = "SELECT COUNT(*) FROM houses WHERE status = 'Available'";
        String sqlComplaints = "SELECT COUNT(*) FROM complaints";

        try (Connection conn = DBConnection.getConnection()) {
            try (Statement s = conn.createStatement(); ResultSet rs = s.executeQuery(sqlTenants)) { if(rs.next()) stats.put("totalTenants", rs.getInt(1)); }
            try (Statement s = conn.createStatement(); ResultSet rs = s.executeQuery(sqlOccupied)) { if(rs.next()) stats.put("occupiedHouses", rs.getInt(1)); }
            try (Statement s = conn.createStatement(); ResultSet rs = s.executeQuery(sqlUnoccupied)) { if(rs.next()) stats.put("unoccupiedHouses", rs.getInt(1)); }
            try (Statement s = conn.createStatement(); ResultSet rs = s.executeQuery(sqlComplaints)) { if(rs.next()) stats.put("totalComplaints", rs.getInt(1)); }
        } catch (SQLException e) { e.printStackTrace(); }
        return stats;
    }

public static class HouseApplication {
    private int appId;
    private String username;
    private String houseId;
    private String status;
    
    public HouseApplication(int appId, String username, String houseId, String status) {
        this.appId = appId; this.username = username; this.houseId = houseId; this.status = status;
    }
    public int getAppId() { return appId; }
    public String getUsername() { return username; }
    public String getHouseId() { return houseId; }
    public String getStatus() { return status; }
}

// 1. Fungsi Mengambil Semua Senarai Permohonan untuk dipapar kepada Admin
public ArrayList<HouseApplication> getAllApplications() {
    ArrayList<HouseApplication> list = new ArrayList<>();
    String sql = "SELECT * FROM applications ORDER BY app_id DESC";
    try (Connection conn = DBConnection.getConnection(); 
         PreparedStatement ps = conn.prepareStatement(sql); 
         ResultSet rs = ps.executeQuery()) {
        while (rs.next()) {
            list.add(new HouseApplication(rs.getInt("app_id"), rs.getString("username"), rs.getString("house_id"), rs.getString("status")));
        }
    } catch (SQLException e) { e.printStackTrace(); }
    return list;
}

// 2. Fungsi Mengemas kini Tindakan Status Permohonan (Approve / Reject) oleh Admin
public boolean updateApplicationStatus(int appId, String houseId, String status) {
    Connection conn = null;
    PreparedStatement psApp = null;
    PreparedStatement psHouse = null;
    PreparedStatement psUser = null;
    
    try {
        conn = DBConnection.getConnection(); // Sila pastikan nama fungsi connection anda betul
        conn.setAutoCommit(false); 

        // 1. Kemaskini jadual permohonan (applications)
        String sqlApp = "UPDATE applications SET status = ? WHERE app_id = ?";
        psApp = conn.prepareStatement(sqlApp);
        psApp.setString(1, status);
        psApp.setInt(2, appId);
        psApp.executeUpdate();

        // 2. Jika diluluskan (Approved), auto-assign rumah tersebut kepada profil pelajar
        if ("Approved".equals(status)) {
            
            // A) Tukar status rumah kepada Rented
            String sqlHouse = "UPDATE houses SET status = 'Rented' WHERE house_id = ?";
            psHouse = conn.prepareStatement(sqlHouse);
            psHouse.setString(1, houseId);
            psHouse.executeUpdate();

            // B) Kemaskini kolum 'current_house' pada profil pelajar
            String sqlUser = "UPDATE users SET current_house = ? WHERE username = (SELECT username FROM applications WHERE app_id = ?)";
            psUser = conn.prepareStatement(sqlUser);
            psUser.setString(1, houseId);
            psUser.setInt(2, appId);
            psUser.executeUpdate();
        }

        conn.commit(); 
        return true;
        
    } catch (Exception e) {
        if (conn != null) {
            try { conn.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
        }
        e.printStackTrace();
        return false;
    } finally {
        try {
            if (psApp != null) psApp.close();
            if (psHouse != null) psHouse.close();
            if (psUser != null) psUser.close();
            if (conn != null) conn.close();
        } catch (Exception e) { e.printStackTrace(); }
    }
}
}