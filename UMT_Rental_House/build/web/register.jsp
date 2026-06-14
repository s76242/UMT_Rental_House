<%-- 
    Document   : register
    Created on : 14 Jun 2026, 3:08:21 pm
    Author     : haniz
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><title>Student Registration</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-tr from-indigo-900 to-slate-800 flex items-center justify-center h-screen">
    <div class="bg-white p-8 rounded-2xl shadow-xl w-full max-w-md">
        <h2 class="text-xl font-bold text-gray-800 mb-4">Create Student Account</h2>
        <form action="AuthServlet" method="POST" class="space-y-3">
            <input type="hidden" name="action" value="register">
            <div class="grid grid-cols-2 gap-2">
                <div>
                    <label class="text-xs font-bold text-gray-600 uppercase">Username</label>
                    <input type="text" name="username" required class="w-full mt-1 border p-2 rounded-xl text-xs">
                </div>
                <div>
                    <label class="text-xs font-bold text-gray-600 uppercase">Password</label>
                    <input type="password" name="password" required class="w-full mt-1 border p-2 rounded-xl text-xs">
                </div>
            </div>
            <div>
                <label class="text-xs font-bold text-gray-600 uppercase">Full Name</label>
                <input type="text" name="name" required class="w-full mt-1 border p-2 rounded-xl text-xs">
            </div>
            <div>
                <label class="text-xs font-bold text-gray-600 uppercase">Matric Number</label>
                <input type="text" name="matricNo" required class="w-full mt-1 border p-2 rounded-xl text-xs">
            </div>
            <div>
                <label class="text-xs font-bold text-gray-600 uppercase">Email Address</label>
                <input type="email" name="email" required class="w-full mt-1 border p-2 rounded-xl text-xs">
            </div>
            <div>
                <label class="text-xs font-bold text-gray-600 uppercase">Phone Number</label>
                <input type="text" name="phone" required class="w-full mt-1 border p-2 rounded-xl text-xs">
            </div>
            <button type="submit" class="w-full py-2.5 bg-indigo-600 text-white font-bold rounded-xl text-xs shadow mt-2">Submit Register</button>
        </form>
        <p class="text-xs text-center text-gray-500 mt-4"><a href="login.jsp" class="text-indigo-600 hover:underline">Back to Login</a></p>
    </div>
</body>
</html>