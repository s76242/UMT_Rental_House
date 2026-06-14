/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

public class Complaint {
    private int complaintId; // Ditukar kepada int
    private String tenantId;
    private String issueType;
    private String description;
    private String status;

    public Complaint() {}
    public Complaint(int complaintId, String tenantId, String issueType, String description, String status) {
        this.complaintId = complaintId;
        this.tenantId = tenantId;
        this.issueType = issueType;
        this.description = description;
        this.status = status;
    }

    // Getters and Setters
    public int getComplaintId() { return complaintId; }
    public void setComplaintId(int complaintId) { this.complaintId = complaintId; }
    public String getTenantId() { return tenantId; }
    public void setTenantId(String tenantId) { this.tenantId = tenantId; }
    public String getIssueType() { return issueType; }
    public void setIssueType(String issueType) { this.issueType = issueType; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}