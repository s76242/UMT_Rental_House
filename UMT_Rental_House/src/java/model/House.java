/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

public class House {
    private String houseId;
    private String address;
    private double price;
    private String facilities;
    private String status;
    private String imageUrl; 

    
    public House() {}

    public House(String houseId, String address, double price, String facilities, String status, String imageUrl) {
        this.houseId = houseId;
        this.address = address;
        this.price = price;
        this.facilities = facilities;
        this.status = status;
        this.imageUrl = imageUrl;
    }

    //  Getter and Setter 
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    public String getHouseId() { return houseId; }
    public void setHouseId(String houseId) { this.houseId = houseId; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    public String getFacilities() { return facilities; }
    public void setFacilities(String facilities) { this.facilities = facilities; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}