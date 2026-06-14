/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.*;

public class UserDAO {
    public User loginCheck(String username, String password) {
        String sql = "SELECT u.*, h.address FROM users u LEFT JOIN applications a ON u.username = a.username AND a.status='Approved' LEFT JOIN houses h ON a.house_id = h.house_id WHERE u.username = ? AND u.password = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User user = new User(rs.getString("username"), rs.getString("password"), rs.getString("role"), rs.getString("name"), rs.getString("matric_no"), rs.getString("email"), rs.getString("phone"));
                    user.setRentedHouseAddress(rs.getString("address") != null ? rs.getString("address") : "No House Assigned Yet");
                    return user;
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean registerUser(User user) {
        String sql = "INSERT INTO users VALUES (?, ?, 'user', ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getName());
            ps.setString(4, user.getMatricNo());
            ps.setString(5, user.getEmail());
            ps.setString(6, user.getPhone());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }
}