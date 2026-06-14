<%-- 
    Document   : tenant-manage
    Created on : 14 Jun 2026, 2:49:13 pm
    Author     : haniz
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList, model.Tenant" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><title>Manage Tenants</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-gray-100 flex h-screen">
    <div class="w-64 bg-indigo-900 text-white p-6 flex flex-col justify-between">
        <div>
            <h1 class="text-xl font-bold mb-8">UMT Rental House System</h1>
            <nav class="space-y-2">
                <a href="index.jsp" class="flex items-center gap-3 px-4 py-3 hover:bg-indigo-800 rounded-xl text-gray-300"><i class="fa-solid fa-chart-pie"></i> Dashboard</a>
                <a href="HouseServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-indigo-800 rounded-xl text-gray-300"><i class="fa-solid fa-home"></i> Houses Module</a>
                <a href="TenantServlet" class="flex items-center gap-3 px-4 py-3 bg-indigo-800 rounded-xl font-semibold"><i class="fa-solid fa-users"></i> Tenants Module</a>
                <a href="ComplaintServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-indigo-800 rounded-xl text-gray-300"><i class="fa-solid fa-screwdriver-wrench"></i> Complaints Module</a>
            </nav>
        </div>
    </div>

    <div class="flex-1 p-10 overflow-y-auto">
        <h2 class="text-2xl font-bold mb-6">Tenant Management Module (Nurul Aifa)</h2>

        <div class="bg-white p-6 rounded-2xl shadow-sm border mb-8">
            <h3 class="font-bold text-lg mb-4 text-indigo-900">Register New Student Tenant</h3>
            <form action="TenantServlet" method="POST" class="grid grid-cols-1 md:grid-cols-3 gap-4">
                <div>
                    <label class="block text-xs font-bold text-gray-600 uppercase">Tenant Student ID</label>
                    <input name="tenantId" type="text" required class="w-full mt-1 border p-2 rounded-xl text-sm">
                </div>
                <div>
                    <label class="block text-xs font-bold text-gray-600 uppercase">Full Name</label>
                    <input name="name" type="text" required class="w-full mt-1 border p-2 rounded-xl text-sm">
                </div>
                <div>
                    <label class="block text-xs font-bold text-gray-600 uppercase">Phone Number</label>
                    <input name="phone" type="text" required class="w-full mt-1 border p-2 rounded-xl text-sm">
                </div>
                <div class="md:col-span-2">
                    <label class="block text-xs font-bold text-gray-600 uppercase">Email Address</label>
                    <input name="email" type="email" required class="w-full mt-1 border p-2 rounded-xl text-sm">
                </div>
                <div>
                    <label class="block text-xs font-bold text-gray-600 uppercase">Assigned House ID</label>
                    <input name="assignedHouseId" type="text" required class="w-full mt-1 border p-2 rounded-xl text-sm">
                </div>
                <div class="md:col-span-3 flex justify-end">
                    <button type="submit" class="px-5 py-2 bg-indigo-600 text-white font-semibold rounded-xl text-sm">Register Tenant</button>
                </div>
            </form>
        </div>

        <div class="bg-white rounded-2xl shadow-sm border overflow-hidden">
            <table class="w-full text-left">
                <thead class="bg-gray-50 text-gray-500 text-xs font-bold uppercase">
                    <tr>
                        <th class="p-4">Student ID</th><th class="p-4">Name</th><th class="p-4">Phone</th><th class="p-4">Email</th><th class="p-4">Assigned House</th><th class="p-4 text-center">Action</th>
                    </tr>
                </thead>
                <tbody class="text-sm text-gray-600">
                    <% 
                        ArrayList<Tenant> tList = (ArrayList<Tenant>) request.getAttribute("tenantList");
                        if(tList != null) {
                            for(Tenant t : tList) {
                    %>
                    <tr class="border-t border-gray-100 hover:bg-gray-50">
                        <td class="p-4 font-bold text-gray-900"><%= t.getTenantId() %></td>
                        <td class="p-4"><%= t.getName() %></td>
                        <td class="p-4"><%= t.getPhone() %></td>
                        <td class="p-4"><%= t.getEmail() %></td>
                        <td class="p-4 font-bold text-indigo-600"><%= t.getAssignedHouseId() %></td>
                        <td class="p-4 text-center">
                            <a href="TenantServlet?action=delete&id=<%= t.getTenantId() %>" class="text-red-600 hover:underline"><i class="fa-solid fa-user-xmark"></i> Remove</a>
                        </td>
                    </tr>
                    <% } } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>