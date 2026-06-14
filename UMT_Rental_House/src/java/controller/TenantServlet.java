/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Tenant;
import model.TenantDAO;

@WebServlet("/TenantServlet")
public class TenantServlet extends HttpServlet {
    private TenantDAO tenantDAO = new TenantDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        if (action.equals("delete")) {
            String id = request.getParameter("id");
            tenantDAO.deleteTenant(id);
        }
        request.setAttribute("tenantList", tenantDAO.getAllTenants());
        request.getRequestDispatcher("tenant-manage.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("tenantId");
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String houseId = request.getParameter("assignedHouseId");

        Tenant t = new Tenant(id, name, phone, email, houseId);
        tenantDAO.insertTenant(t);
        response.sendRedirect("TenantServlet?action=list");
    }
}