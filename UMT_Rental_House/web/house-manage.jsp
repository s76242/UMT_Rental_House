<%-- 
    Document   : house-manage
    Created on : 14 Jun 2026, 2:48:55 pm
    Author     : haniz
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList, model.House, model.User, model.HouseDAO.HouseApplication" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if(user == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>House Module - UMT Rental</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-gray-100 flex h-screen">

    <div class="w-64 bg-indigo-900 text-white p-6 flex flex-col justify-between">
        <div>
            <h1 class="text-xl font-bold mb-8"><i class="fa-solid fa-house-chimney-user mr-2"></i> UMT Rental House System</h1>
            <nav class="space-y-2">
                <a href="DashboardServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-indigo-800 rounded-xl text-gray-300"><i class="fa-solid fa-chart-pie"></i> Dashboard</a>
                <a href="HouseServlet" class="flex items-center gap-3 px-4 py-3 bg-indigo-800 rounded-xl font-semibold"><i class="fa-solid fa-home"></i> <%= "admin".equals(user.getRole()) ? "House Module (Admin)" : "Search House" %></a>
                <a href="ComplaintServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-indigo-800 rounded-xl text-gray-300"><i class="fa-solid fa-screwdriver-wrench"></i> Maintenance & Complaints</a>
                <a href="AuthServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-red-800 rounded-xl text-red-200 mt-10"><i class="fa-solid fa-sign-out-alt"></i> Logout</a>
            </nav>
        </div>
        <div class="text-xs text-indigo-300 border-t border-indigo-800 pt-4">Logged in as: <%= user.getName() %></div>
    </div>

    <div class="flex-1 p-10 overflow-y-auto">
        <h2 class="text-3xl font-bold mb-6 text-gray-800">
            <%= "admin".equals(user.getRole()) ? "House Management Records (Admin)" : "Available House Rental Catalog" %>
        </h2>

        <% if("admin".equals(user.getRole())) { %>
            <div class="bg-white p-6 rounded-2xl shadow-sm border mb-8">
                <h3 class="font-bold text-sm text-indigo-950 uppercase tracking-wider mb-4"><i class="fa-solid fa-circle-plus mr-1"></i> Register New House & Images</h3>
                
                <form action="HouseServlet" method="POST" enctype="multipart/form-data" class="grid grid-cols-1 md:grid-cols-3 gap-4">
                    <div>
                        <label class="block text-xs font-bold text-gray-600">House ID</label>
                        <input name="houseId" type="text" required class="w-full mt-1 border p-2 rounded-xl text-sm">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-gray-600">Monthly Rental (RM)</label>
                        <input name="price" type="number" step="0.01" required class="w-full mt-1 border p-2 rounded-xl text-sm">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-gray-600">Initial Status</label>
                        <select name="status" class="w-full mt-1 border p-2 rounded-xl text-sm">
                            <option value="Available">Available</option>
                            <option value="Rented">Rented</option>
                        </select>
                    </div>
                    <div class="md:col-span-2">
                        <label class="block text-xs font-bold text-gray-600">Location Address</label>
                        <input name="address" type="text" required class="w-full mt-1 border p-2 rounded-xl text-sm">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-gray-600">House Image (Choose Image File)</label>
                        <input name="houseImage" type="file" accept="image/*" required class="w-full mt-1 border p-1 rounded-xl text-sm bg-gray-50 file:mr-4 file:py-1 file:px-3 file:rounded-xl file:border-0 file:text-xs file:font-semibold file:bg-indigo-50 file:text-indigo-700 hover:file:bg-indigo-100">
                    </div>
                    <div class="md:col-span-3">
                        <label class="block text-xs font-bold text-gray-600">Facilities Summary</label>
                        <input name="facilities" type="text" required class="w-full mt-1 border p-2 rounded-xl text-sm">
                    </div>
                    <div class="md:col-span-3 flex justify-end">
                        <button type="submit" class="px-5 py-2 bg-indigo-600 hover:bg-indigo-700 text-white font-semibold rounded-xl text-sm shadow-sm transition">Save House Records</button>
                    </div>
                </form>
            </div>
        <% } %>

        <div class="bg-white rounded-2xl shadow-sm border overflow-hidden mb-8">
            <div class="bg-gray-50 px-6 py-4 border-b"><h3 class="font-bold text-gray-700 text-xs uppercase tracking-wider">House Asset List</h3></div>
            <table class="w-full text-left text-sm">
                <thead class="bg-gray-50 text-gray-500 font-bold uppercase text-xs border-b">
                    <tr>
                        <th class="p-4">House Preview</th>
                        <th class="p-4">House ID</th>
                        <th class="p-4">Address Location</th>
                        <th class="p-4">Monthly Rate</th>
                        <th class="p-4">Facilities</th>
                        <th class="p-4">Status</th>
                        <th class="p-4 text-center">Action</th>
                    </tr>
                </thead>
                <tbody class="text-gray-600 divide-y">
                    <% 
                        ArrayList<House> houseList = (ArrayList<House>) request.getAttribute("houseList");
                        if(houseList != null && !houseList.isEmpty()) {
                            for(House h : houseList) {
                    %>
                    <tr class="hover:bg-gray-50">
                        <td class="p-4">
                            <img src="images/<%= h.getImageUrl() != null ? h.getImageUrl() : "default-house.jpg" %>" 
                                 alt="House Image" class="w-20 h-14 object-cover rounded-xl border shadow-sm">
                        </td>
                        <td class="p-4 font-bold text-gray-900"><%= h.getHouseId() %></td>
                        <td class="p-4"><%= h.getAddress() %></td>
                        <td class="p-4 font-semibold text-gray-800">RM <%= h.getPrice() %></td>
                        <td class="p-4 text-xs text-gray-500"><%= h.getFacilities() %></td>
                        <td class="p-4">
                            <span class="px-2.5 py-1 rounded-full text-[10px] font-bold <%= "Available".equals(h.getStatus()) ? "bg-green-100 text-green-800" : "bg-red-100 text-red-800" %>">
                                <%= h.getStatus() %>
                            </span>
                        </td>
                        <td class="p-4 text-center">
                            <% if("admin".equals(user.getRole())) { %>
                                <a href="HouseServlet?action=delete&id=<%= h.getHouseId() %>" class="text-red-600 hover:underline font-semibold" onclick="return confirm('Are you sure you want to delete this house record?');"><i class="fa-solid fa-trash-can"></i> Delete</a>
                            <% } else { %>
                                <% if("Available".equals(h.getStatus())) { %>
                                    <a href="HouseServlet?action=apply&id=<%= h.getHouseId() %>" class="px-4 py-2 bg-indigo-600 text-white text-xs font-bold rounded-xl shadow hover:bg-indigo-700 transition">Apply House</a>
                                <% } else { %>
                                    <span class="text-xs text-gray-400 italic font-medium">Occupied</span>
                                <% } %>
                            <% } %>
                        </td>
                    </tr>
                    <% } } else { %>
                        <tr><td colspan="7" class="p-6 text-center text-gray-400 italic">No house rental records found in system.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <% if("admin".equals(user.getRole())) { %>
            <div class="bg-white rounded-2xl border shadow-sm overflow-hidden">
                <div class="bg-gray-50 px-6 py-4 border-b">
                    <h3 class="font-bold text-gray-700 text-xs uppercase tracking-wider"><i class="fa-solid fa-list-check mr-1 text-indigo-600"></i> Student Rental Applications Processing</h3>
                </div>
                <table class="w-full text-left text-sm">
                    <thead class="bg-gray-50 text-gray-500 font-bold uppercase text-xs border-b">
                        <tr>
                            <th class="p-4">Application ID</th>
                            <th class="p-4">Student Username</th>
                            <th class="p-4">Requested House ID</th>
                            <th class="p-4">Current Status</th>
                            <th class="p-4 text-center">Approval Operations</th>
                        </tr>
                    </thead>
                    <tbody class="text-gray-600 divide-y">
                        <% 
                            ArrayList<HouseApplication> appList = (ArrayList<HouseApplication>) request.getAttribute("applicationList");
                            if(appList != null && !appList.isEmpty()) {
                                for(HouseApplication app : appList) {
                                    String statusColor = "bg-amber-100 text-amber-800";
                                    if("Approved".equals(app.getStatus())) statusColor = "bg-green-100 text-green-800";
                                    else if("Rejected".equals(app.getStatus())) statusColor = "bg-red-100 text-red-800";
                        %>
                        <tr class="hover:bg-gray-50">
                            <td class="p-4 font-bold text-indigo-900">#<%= app.getAppId() %></td>
                            <td class="p-4 font-medium text-gray-800"><%= app.getUsername() %></td>
                            <td class="p-4 font-mono text-xs font-bold"><%= app.getHouseId() %></td>
                            <td class="p-4">
                                <span class="px-2.5 py-1 rounded-full text-[10px] font-bold uppercase tracking-wider <%= statusColor %>">
                                    <%= app.getStatus() %>
                                </span>
                            </td>
                            <td class="p-4 text-center space-x-2 whitespace-nowrap">
                                <% if("Pending".equals(app.getStatus())) { %>
                                    <div class="inline-flex space-x-2">
                                        <form action="HouseServlet" method="POST" class="inline">
                                            <input type="hidden" name="action" value="approve">
                                            <input type="hidden" name="appId" value="<%= app.getAppId() %>">
                                            <input type="hidden" name="houseId" value="<%= app.getHouseId() %>">
                                            <button type="submit" class="text-xs bg-green-600 hover:bg-green-700 text-white px-3 py-1.5 font-bold rounded-xl shadow-sm transition">
                                                <i class="fa-solid fa-check mr-1"></i> Approve
                                            </button>
                                        </form>

                                        <form action="HouseServlet" method="POST" class="inline">
                                            <input type="hidden" name="action" value="reject">
                                            <input type="hidden" name="appId" value="<%= app.getAppId() %>">
                                            <input type="hidden" name="houseId" value="<%= app.getHouseId() %>">
                                            <button type="submit" class="text-xs bg-red-100 hover:bg-red-200 text-red-700 px-3 py-1.5 font-bold rounded-xl transition">
                                                <i class="fa-solid fa-xmark mr-1"></i> Reject
                                            </button>
                                        </form>
                                    </div>
                                <% } else { %>
                                    <span class="text-xs text-gray-400 italic">Completed & Processed</span>
                                <% } %>
                            </td>
                        </tr>
                        <% } } else { %>
                            <tr><td colspan="5" class="p-6 text-center text-gray-400 italic">No incoming student rental applications to display.</td></tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
    </div>

    <script>
        window.onload = function() {
            const urlParams = new URLSearchParams(window.location.search);
            if (urlParams.has('msg')) {
                alert(urlParams.get('msg'));
                window.history.replaceState({}, document.title, window.location.pathname);
            }
        }
    </script>
</body>
</html>