<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Dashboard</title>

    <style>
    body {
        margin: 0;
        padding: 0;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #e8fff3, #f0fdf4);
    }

    .container {
        width: 50%;
        max-width: 600px;
        margin: 80px auto;
        background: #ffffff;
        padding: 40px;
        border-radius: 14px;
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.08);
        text-align: center;
    }

    h2 {
        margin-bottom: 35px;
        color: #1f2937;
        font-size: 28px;
        font-weight: 600;
    }

    a {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;

        padding: 18px;
        margin: 18px 0;

        background: #4f6ef7;
        color: #ffffff;
        text-decoration: none;
        font-size: 18px;
        font-weight: 500;

        border-radius: 12px;
        transition: all 0.3s ease;
    }

    a:hover {
        background: #3b5bdb;
        transform: translateY(-3px);
        box-shadow: 0 10px 20px rgba(79, 110, 247, 0.35);
    }
</style>
    
</head>

<body>

<div class="container">
    <h2>Employee Management Dashboard</h2>
    <a href="addEmployee.jsp">➕ Add Employee</a>
    <a href="employee?action=list">📋 View Employees</a>
    <a href="logout" style="background:#ef4444;">🚪 Logout</a>
</div>

</body>
</html>
