<%@ page import="java.util.*, model.Employee" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employees</title>
<style>
		* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: "Segoe UI", Arial, sans-serif;
    background: linear-gradient(135deg, #eef2ff, #f8f9fc);
    padding: 20px;
}

/* Page Title (optional if you have <h2>) */
h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #2d3748;
}

/* Table wrapper for responsiveness */
.table-container {
    max-width: 1100px;
    margin: auto;
    background: #ffffff;
    padding: 20px;
    border-radius: 14px;
    box-shadow: 0 12px 30px rgba(0, 0, 0, 0.08);
    overflow-x: auto;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
    min-width: 700px;
}

/* Header */
th {
    background: linear-gradient(135deg, #4e73df, #224abe);
    color: white;
    padding: 14px;
    font-size: 14px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

/* Cells */
td {
    padding: 12px;
    text-align: center;
    border-bottom: 1px solid #e5e7eb;
    font-size: 14px;
    color: #374151;
    font-weight: bold;
}

/* Zebra rows */
tr:nth-child(even) {
    background: #f9fafb;
}

/* Hover effect */
tr:hover {
    background: #eef2ff;
    transition: background 0.3s;
}

/* Action links */
a {
    text-decoration: none;
    font-weight: 600;
    margin: 0 6px;
}

/* Edit */
a.edit {
    color: #1cc88a;
}

/* Delete */
a.delete {
    color: #e74a3b;
}

/* Mobile responsiveness */
@media (max-width: 768px) {
    table {
        min-width: 100%;
    }

    th, td {
        font-size: 13px;
        padding: 10px;
    }
}
		        
</style>
</head>
<body>

<table>
    <tr>
        <th>ID</th><th>Name</th><th>Email</th>
        <th>Department</th><th>Designation</th>
        <th>Salary</th><th>Action</th>
    </tr>

<%
    List<Employee> list = (List<Employee>) request.getAttribute("empList");
    if (list != null) {
        for (Employee e : list) {
%>
<tr>
    <td><%= e.getEmpId() %></td>
    <td><%= e.getName() %></td>
    <td><%= e.getEmail() %></td>
    <td><%= e.getDepartment() %></td>
    <td><%= e.getDesignation() %></td>
    <td><%= e.getSalary() %></td>
    <td>
        <a href="employee?action=edit&empId=<%= e.getEmpId() %>">Edit</a> |
        <a href="employee?action=delete&empId=<%= e.getEmpId() %>">Delete</a>
    </td>
</tr>
<%
        }
    }
%>

</table>

</body>
</html>