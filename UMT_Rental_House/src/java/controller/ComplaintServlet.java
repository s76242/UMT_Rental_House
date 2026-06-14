/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Complaint;
import model.ComplaintDAO;
import model.User;

@WebServlet("/ComplaintServlet")
public class ComplaintServlet extends HttpServlet {
    private ComplaintDAO complaintDAO = new ComplaintDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = null;
        if (session != null) {
            user = (User) session.getAttribute("currentUser");
        }
      
        if (session != null && user == null) {
            user = (User) session.getAttribute("currentUser");
        }

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("updateStatus".equals(action) && "admin".equals(user.getRole())) {
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isEmpty()) {
                int id = Integer.parseInt(idParam); 
                String status = request.getParameter("status");
                complaintDAO.updateComplaintStatus(id, status);
            }
        }

        // Mengasingkan data aduan mengikut peranan (Role-Based Real-time)
        ArrayList<Complaint> complaintList;
        if ("admin".equals(user.getRole())) {
            complaintList = complaintDAO.getAllComplaints(); // Admin nampak semua aduan
        } else {
            complaintList = complaintDAO.getComplaintsByUser(user.getUsername()); // Pelajar nampak aduan sendiri sahaja
        }

        request.setAttribute("complaintList", complaintList);
        request.getRequestDispatcher("complaint-manage.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("currentUser");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String type = request.getParameter("issueType");
        String desc = request.getParameter("description");

        Complaint newComplaint = new Complaint();
        newComplaint.setComplaintId(0); 
        newComplaint.setTenantId(user.getUsername());
        newComplaint.setIssueType(type);
        newComplaint.setDescription(desc);
        newComplaint.setStatus("Pending");

        complaintDAO.insertComplaint(newComplaint);
        
        // Selepas submit, hantar semula ke doGet untuk paparkan list aduan terbaru
        response.sendRedirect("ComplaintServlet");
    }
}