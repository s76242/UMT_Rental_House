/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

public class User {
    private String username;
    private String password;
    private String role;
    private String name;
    private String matricNo;
    private String email;
    private String phone;
    private String rentedHouseAddress; 

    public User() {}
    public User(String username, String password, String role, String name, String matricNo, String email, String phone) {
        this.username = username;
        this.password = password;
        this.role = role;
        this.name = name;
        this.matricNo = matricNo;
        this.email = email;
        this.phone = phone;
    }

    // Getters and Setters
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getMatricNo() { return matricNo; }
    public void setMatricNo(String matricNo) { this.matricNo = matricNo; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getRentedHouseAddress() { return rentedHouseAddress; }
    public void setRentedHouseAddress(String rentedHouseAddress) { this.rentedHouseAddress = rentedHouseAddress; }
}