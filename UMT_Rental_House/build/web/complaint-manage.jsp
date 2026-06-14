<%-- 
    Document   : complaint-manage
    Created on : 14 Jun 2026, 2:49:41 pm
    Author     : haniz
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList, model.Complaint, model.User" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if(user == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><title>Maintenance & Complaints</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-gray-100 flex h-screen">
    <div class="w-64 bg-indigo-900 text-white p-6 flex flex-col justify-between">
        <div>
            <h1 class="text-xl font-bold mb-8">UMT Rental House System</h1>
            <nav class="space-y-2">
                <a href="DashboardServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-indigo-800 rounded-xl text-gray-300"><i class="fa-solid fa-chart-pie"></i> Dashboard</a>
                <% if("admin".equals(user.getRole())) { %>
                    <a href="HouseServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-indigo-800 rounded-xl text-gray-300"><i class="fa-solid fa-home"></i> House Module (Admin)</a>
                <% } else { %>
                    <a href="HouseServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-indigo-800 rounded-xl text-gray-300"><i class="fa-solid fa-home"></i> Search House</a>
                <% } %>
                <a href="ComplaintServlet" class="flex items-center gap-3 px-4 py-3 bg-indigo-800 rounded-xl font-semibold"><i class="fa-solid fa-screwdriver-wrench"></i> Maintenance & Complaints</a>
            </nav>
        </div>
    </div>

    <div class="flex-1 p-10 overflow-y-auto">
        <h2 class="text-2xl font-bold mb-6 text-gray-800">Maintenance & Facility Complaints Module</h2>

        <% if(!"admin".equals(user.getRole())) { %>
            <div class="bg-white p-6 rounded-2xl border shadow-sm mb-8">
                <h3 class="font-bold text-sm text-indigo-900 uppercase tracking-wider mb-4"><i class="fa-solid fa-pen-to-square mr-1"></i> Submit New Maintenance Ticket</h3>
                <form action="ComplaintServlet" method="POST" class="space-y-4">
                    <div>
                        <label class="block text-xs font-bold text-gray-600 uppercase">Issue Category</label>
                        <select name="issueType" class="w-full mt-1 border p-2.5 rounded-xl text-sm focus:ring-2 focus:ring-indigo-500">
                            <option value="Plumbing">Plumbing & Toilet Issues</option>
                            <option value="Electrical">Electrical & Lighting Faults</option>
                            <option value="Structure">Structural Damages</option>
                            <option value="Furniture">Furniture & Fixture Breakdown</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-gray-600 uppercase">Issue Description</label>
                        <textarea name="description" rows="3" required placeholder="Describe the maintenance issue and specific location in detail..." class="w-full mt-1 border p-2.5 rounded-xl text-sm focus:ring-2 focus:ring-indigo-500"></textarea>
                    </div>
                    <div class="flex justify-end">
                        <button type="submit" class="px-6 py-2.5 bg-indigo-600 text-white font-bold rounded-xl text-sm hover:bg-indigo-700 transition shadow">
                            Submit Ticket to Admin
                        </button>
                    </div>
                </form>
            </div>
        <% } %>

        <div class="bg-white rounded-2xl border shadow-sm overflow-hidden">
            <div class="bg-gray-50 px-6 py-4 border-b">
                <h3 class="font-bold text-gray-700 text-sm"><i class="fa-solid fa-clock-rotate-left mr-1"></i> Complaint Logs & Progress Tracking</h3>
            </div>
            <table class="w-full text-left text-sm">
                <thead class="bg-gray-100 text-gray-500 font-bold uppercase text-xs">
                    <tr>
                        <th class="p-4">Ticket ID</th>
                        <th class="p-4">Complainant</th>
                        <th class="p-4">Category</th>
                        <th class="p-4">Description</th>
                        <th class="p-4">Current Status</th>
                        <% if("admin".equals(user.getRole())) { %><th class="p-4 text-center">Admin Actions</th><% } %>
                    </tr>
                </thead>
                <tbody class="text-gray-600 divide-y">
                    <% 
                        ArrayList<Complaint> list = (ArrayList<Complaint>) request.getAttribute("complaintList");
                        if(list != null && !list.isEmpty()) {
                            for(Complaint c : list) {
                                String badgeStyle = "bg-amber-100 text-amber-800";
                                if("In Progress".equals(c.getStatus())) badgeStyle = "bg-blue-100 text-blue-800";
                                else if("Resolved".equals(c.getStatus())) badgeStyle = "bg-green-100 text-green-800";
                    %>
                    <tr class="hover:bg-gray-50">
                        <td class="p-4 font-bold text-gray-900">#<%= c.getComplaintId() %></td>
                        <td class="p-4 text-xs"><%= c.getTenantId() %></td>
                        <td class="p-4 font-semibold text-slate-700 text-xs"><%= c.getIssueType() %></td>
                        <td class="p-4 text-xs max-w-xs break-words text-gray-500"><%= c.getDescription() %></td>
                        <td class="p-4">
                            <span class="px-2.5 py-1 rounded-full text-[10px] font-bold uppercase tracking-wider <%= badgeStyle %>">
                                <%= c.getStatus() %>
                            </span>
                        </td>
                        <% if("admin".equals(user.getRole())) { %>
                            <td class="p-4 text-center space-x-1 whitespace-nowrap">
                                <a href="ComplaintServlet?action=updateStatus&status=Pending&id=<%= c.getComplaintId() %>" class="text-[10px] font-bold bg-gray-100 hover:bg-gray-200 px-2 py-1 rounded-lg text-gray-700">Pending</a>
                                <a href="ComplaintServlet?action=updateStatus&status=In Progress&id=<%= c.getComplaintId() %>" class="text-[10px] font-bold bg-blue-50 hover:bg-blue-100 px-2 py-1 rounded-lg text-blue-700">In Progress</a>
                                <a href="ComplaintServlet?action=updateStatus&status=Resolved&id=<%= c.getComplaintId() %>" class="text-[10px] font-bold bg-green-50 hover:bg-green-100 px-2 py-1 rounded-lg text-green-700">Resolved</a>
                            </td>
                        <% } %>
                    </tr>
                    <% } } else { %>
                        <tr><td colspan="6" class="p-4 text-center text-gray-400">No active maintenance tickets recorded.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>