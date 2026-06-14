<%-- 
    Document   : dashboard
    Created on : 14 Jun 2026, 3:08:47 pm
    Author     : haniz
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, java.util.Map" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if(user == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard - UMT Rental</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-gray-100 flex h-screen">
    <div class="w-64 bg-indigo-900 text-white p-6 flex flex-col justify-between">
        <div>
            <h1 class="text-xl font-bold mb-8"><i class="fa-solid fa-house-chimney-user mr-2"></i> UMT Rental House System</h1>
            <nav class="space-y-2">
                <a href="DashboardServlet" class="flex items-center gap-3 px-4 py-3 bg-indigo-800 rounded-xl font-semibold"><i class="fa-solid fa-chart-pie"></i> Dashboard</a>
                <% if("admin".equals(user.getRole())) { %>
                    <a href="HouseServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-indigo-800 rounded-xl text-gray-300"><i class="fa-solid fa-home"></i> House Module (Admin)</a>
                <% } else { %>
                    <a href="HouseServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-indigo-800 rounded-xl text-gray-300"><i class="fa-solid fa-home"></i> Search House</a>
                <% } %>
                <a href="ComplaintServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-indigo-800 rounded-xl text-gray-300"><i class="fa-solid fa-screwdriver-wrench"></i> Maintenance & Complaints</a>
                <a href="AuthServlet" class="flex items-center gap-3 px-4 py-3 hover:bg-red-800 rounded-xl text-red-200 mt-10"><i class="fa-solid fa-sign-out-alt"></i> Logout</a>
            </nav>
        </div>
        <div class="text-xs text-indigo-300 border-t border-indigo-800 pt-4">Logged in as: <%= user.getName() %></div>
    </div>

    <div class="flex-1 p-10 overflow-y-auto flex flex-col items-center">
        <div class="w-full max-w-4xl">
            <h2 class="text-3xl font-bold mb-6 text-gray-800">System Dashboard</h2>

            <% if("admin".equals(user.getRole())) { 
                Map<String, Integer> stats = (Map<String, Integer>) request.getAttribute("stats");
            %>
                <div class="grid grid-cols-1 md:grid-cols-4 gap-6">
                    <div class="bg-white p-6 rounded-2xl border shadow-sm flex items-center justify-between">
                        <div><p class="text-xs text-gray-400 font-bold uppercase">Total Tenants</p><h3 class="text-2xl font-extrabold mt-1"><%= stats != null ? stats.get("totalTenants") : 0 %></h3></div>
                        <div class="h-10 w-10 bg-blue-50 text-blue-600 rounded-xl flex items-center justify-center"><i class="fa-solid fa-users"></i></div>
                    </div>
                    <div class="bg-white p-6 rounded-2xl border shadow-sm flex items-center justify-between">
                        <div><p class="text-xs text-gray-400 font-bold uppercase">Occupied Houses</p><h3 class="text-2xl font-extrabold mt-1"><%= stats != null ? stats.get("occupiedHouses") : 0 %></h3></div>
                        <div class="h-10 w-10 bg-green-50 text-green-600 rounded-xl flex items-center justify-center"><i class="fa-solid fa-home"></i></div>
                    </div>
                    <div class="bg-white p-6 rounded-2xl border shadow-sm flex items-center justify-between">
                        <div><p class="text-xs text-gray-400 font-bold uppercase">Available Houses</p><h3 class="text-2xl font-extrabold mt-1"><%= stats != null ? stats.get("unoccupiedHouses") : 0 %></h3></div>
                        <div class="h-10 w-10 bg-amber-50 text-amber-600 rounded-xl flex items-center justify-center"><i class="fa-solid fa-house-circle-check"></i></div>
                    </div>
                    <div class="bg-white p-6 rounded-2xl border shadow-sm flex items-center justify-between">
                        <div><p class="text-xs text-gray-400 font-bold uppercase">Total Complaints</p><h3 class="text-2xl font-extrabold mt-1"><%= stats != null ? stats.get("totalComplaints") : 0 %></h3></div>
                        <div class="h-10 w-10 bg-red-50 text-red-600 rounded-xl flex items-center justify-center"><i class="fa-solid fa-circle-exclamation"></i></div>
                    </div>
                </div>

                <div class="bg-white p-8 rounded-3xl border shadow-md w-full mx-auto mt-8">
                    <div class="flex items-center space-x-4 border-b pb-4 mb-6">
                        <div class="h-12 w-12 bg-indigo-100 text-indigo-600 rounded-xl flex items-center justify-center text-xl"><i class="fa-solid fa-user-shield"></i></div>
                        <div>
                            <h3 class="text-xl font-bold text-gray-800">Administrator Profile</h3>
                            <p class="text-xs text-gray-400">System operator credential management</p>
                        </div>
                    </div>
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 text-sm text-gray-700">
                        <div class="bg-gray-50 p-4 rounded-xl border"><strong>Username ID:</strong> <p class="text-gray-600 mt-1"><%= user.getUsername() %></p></div>
                        <div class="bg-gray-50 p-4 rounded-xl border"><strong>Official Email:</strong> <p class="text-gray-600 mt-1"><%= user.getEmail() %></p></div>
                        <div class="bg-gray-50 p-4 rounded-xl border"><strong>Contact Number:</strong> <p class="text-gray-600 mt-1"><%= user.getPhone() %></p></div>
                    </div>
                </div>

            <% } else { %>
                <div class="bg-white p-8 rounded-3xl border shadow-md w-full mx-auto mt-6 text-center md:text-left">
                    <div class="flex flex-col md:flex-row items-center space-y-4 md:space-y-0 md:space-x-6 border-b pb-6 mb-6">
                        <div class="relative group">
                            <img src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=150&q=80" alt="Profile" class="h-24 w-24 rounded-2xl object-cover border-4 border-indigo-100 shadow-md">
                            <label class="absolute inset-0 bg-black/50 text-white rounded-2xl flex items-center justify-center text-xs opacity-0 group-hover:opacity-100 cursor-pointer transition">
                                <i class="fa-solid fa-camera mr-1"></i> Change
                                <input type="file" class="hidden" accept="image/*">
                            </label>
                        </div>
                        <div>
                            <h3 class="text-2xl font-bold text-gray-800">Student Personal Profile</h3>
                            <p class="text-sm text-gray-400">Identification and leasing overview of the active tenant</p>
                        </div>
                    </div>
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 text-sm text-gray-700">
                        <div class="bg-gray-50 p-4 rounded-xl border"><strong>Full Name:</strong> <p class="text-gray-600 mt-1"><%= user.getName() %></p></div>
                        <div class="bg-gray-50 p-4 rounded-xl border"><strong>Matric Number:</strong> <p class="text-gray-600 mt-1"><%= user.getMatricNo() %></p></div>
                        <div class="bg-gray-50 p-4 rounded-xl border"><strong>Email Address:</strong> <p class="text-gray-600 mt-1"><%= user.getEmail() %></p></div>
                        <div class="bg-gray-50 p-4 rounded-xl border"><strong>Phone Number:</strong> <p class="text-gray-600 mt-1"><%= user.getPhone() %></p></div>
                        <div class="bg-indigo-50 p-4 rounded-xl border border-indigo-100 md:col-span-2">
                            <strong>Current Rented House:</strong> 
                            <p class="text-indigo-700 font-bold mt-1 text-base"><i class="fa-solid fa-location-dot mr-1"></i> <%= user.getRentedHouseAddress() != null ? user.getRentedHouseAddress() : "No active rental house found" %></p>
                        </div>
                    </div>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>