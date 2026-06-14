<%-- 
    Document   : login
    Created on : 14 Jun 2026, 3:08:01 pm
    Author     : haniz
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><title>Login - UMT Rental</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-tr from-indigo-900 to-slate-800 flex items-center justify-center h-screen">
    <div class="bg-white p-8 rounded-2xl shadow-xl w-96">
        <h2 class="text-2xl font-bold text-center text-gray-800 mb-2">UMT Student Rental House System</h2>
        <p class="text-xs text-center text-gray-400 mb-6">Portal Authentication</p>
        <% if(request.getParameter("error") != null) { %>
            <div class="bg-red-100 text-red-700 text-xs p-3 rounded-xl mb-4 font-semibold"><%= request.getParameter("error") %></div>
        <% } %>
        <form action="AuthServlet" method="POST" class="space-y-4">
            <input type="hidden" name="action" value="login">
            <div>
                <label class="text-xs font-bold text-gray-600 block uppercase">Username</label>
                <input type="text" name="username" required class="w-full mt-1 border p-2.5 rounded-xl text-sm">
            </div>
            <div>
                <label class="text-xs font-bold text-gray-600 block uppercase">Password</label>
                <input type="password" name="password" required class="w-full mt-1 border p-2.5 rounded-xl text-sm">
            </div>
            <button type="submit" class="w-full py-2.5 bg-indigo-600 text-white font-bold rounded-xl text-sm shadow mt-2">Log In</button>
        </form>
        <p class="text-xs text-center text-gray-500 mt-4">New student? <a href="register.jsp" class="text-indigo-600 hover:underline font-bold">Register Here</a></p>
    </div>
</body>
</html>