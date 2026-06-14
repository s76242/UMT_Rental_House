/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig; 
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part; 
import model.House;
import model.HouseDAO;
import model.User;

@WebServlet("/HouseServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 5, maxRequestSize = 1024 * 1024 * 50)
public class HouseServlet extends HttpServlet {
    
    private HouseDAO houseDAO = new HouseDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;
        
        if (user == null) { 
            response.sendRedirect("login.jsp"); 
            return; 
        }

        String action = request.getParameter("action");

        // FUNGSI ASAL: STUDENT MOHON RUMAH (GET)
        if ("apply".equals(action)) {
            String houseId = request.getParameter("id");
            houseDAO.applyHouse(user.getUsername(), houseId);
            response.sendRedirect("HouseServlet?msg=Application submitted successfully!");
            return;
        }

        // FUNGSI ASAL: ADMIN PADAM REKOD RUMAH (GET)
        if ("delete".equals(action) && "admin".equals(user.getRole())) {
            String id = request.getParameter("id");
            houseDAO.deleteHouse(id);
            response.sendRedirect("HouseServlet");
            return;
        }

        // Ambil data untuk paparan jadual di JSP
        request.setAttribute("houseList", houseDAO.getAllHouses());
        if ("admin".equals(user.getRole())) {
            request.setAttribute("applicationList", houseDAO.getAllApplications());
        }

        request.getRequestDispatcher("house-manage.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Sediakan sokongan tulisan UTF-8
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        // =========================================================================
        // PROSES 1: PROSES APPROVE / REJECT PERMOHONAN (POST AMAN)
        // =========================================================================
        if ("approve".equals(action) || "reject".equals(action)) {
            int appId = Integer.parseInt(request.getParameter("appId"));
            String houseId = request.getParameter("houseId");
            String status = "approve".equals(action) ? "Approved" : "Rejected";
            
            houseDAO.updateApplicationStatus(appId, houseId, status);
            
            response.sendRedirect("HouseServlet?msg=Application status updated to " + status + "!");
            return; // Tamat di sini supaya tidak mengganggu kod daftar rumah di bawah
        }
        
        // =========================================================================
        // PROSES 2: DAFTAR RUMAH BARU (POST ASAL - KEKAL BERFUNGSI)
        // =========================================================================
        String houseId = request.getParameter("houseId");
        String address = request.getParameter("address");
        double price = Double.parseDouble(request.getParameter("price"));
        String facilities = request.getParameter("facilities");
        String status = request.getParameter("status");
        
        String imageUrl = "default-house.jpg"; 
        
        try {
            Part filePart = request.getPart("houseImage"); 
            String fileName = filePart.getSubmittedFileName();
            
            if (fileName != null && !fileName.isEmpty()) {
                String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdir();
                }
                
                imageUrl = fileName;
                String fullPath = uploadPath + File.separator + fileName;
                filePart.write(fullPath); 
            }
        } catch (Exception e) {
            e.printStackTrace(); 
        }

        House newHouse = new House(houseId, address, price, facilities, status, imageUrl);
        houseDAO.insertHouse(newHouse);
        
        response.sendRedirect("HouseServlet");
    }
}