/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

public class Tenant {
    private String tenantId;
    private String name;
    private String phone;
    private String email;
    private String assignedHouseId;

    public Tenant() {}
    public Tenant(String tenantId, String name, String phone, String email, String assignedHouseId) {
        this.tenantId = tenantId;
        this.name = name;
        this.phone = phone;
        this.email = email;
        this.assignedHouseId = assignedHouseId;
    }

    public String getTenantId() { return tenantId; }
    public void setTenantId(String tenantId) { this.tenantId = tenantId; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getAssignedHouseId() { return assignedHouseId; }
    public void setAssignedHouseId(String assignedHouseId) { this.assignedHouseId = assignedHouseId; }
}