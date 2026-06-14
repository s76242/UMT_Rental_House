/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.*;
import java.util.ArrayList;

public class ComplaintDAO {

    public boolean insertComplaint(Complaint c) {
        String sql = "INSERT INTO complaints (username, issue_type, description, status) VALUES (?, ?, ?, 'Pending')";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, c.getTenantId());
            ps.setString(2, c.getIssueType());
            ps.setString(3, c.getDescription());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public ArrayList<Complaint> getAllComplaints() {
        ArrayList<Complaint> list = new ArrayList<>();
        String sql = "SELECT * FROM complaints ORDER BY complaint_id DESC";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new Complaint(rs.getInt("complaint_id"), rs.getString("username"), rs.getString("issue_type"), rs.getString("description"), rs.getString("status")));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public ArrayList<Complaint> getComplaintsByUser(String username) {
        ArrayList<Complaint> list = new ArrayList<>();
        String sql = "SELECT * FROM complaints WHERE username = ? ORDER BY complaint_id DESC";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new Complaint(rs.getInt("complaint_id"), rs.getString("username"), rs.getString("issue_type"), rs.getString("description"), rs.getString("status")));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public boolean updateComplaintStatus(int id, String status) {
        String sql = "UPDATE complaints SET status = ? WHERE complaint_id = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }
}