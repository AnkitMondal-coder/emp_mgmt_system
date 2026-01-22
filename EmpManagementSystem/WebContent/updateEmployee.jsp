<%@ page import="model.Employee" %>
<%
    Employee e = (Employee) request.getAttribute("employee");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Update Employee</title>
<style>
			* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: "Segoe UI", Arial, sans-serif;
    background: linear-gradient(135deg, #fff7e6, #eef2f7);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

form {
    width: 420px;
    background: #ffffff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
}

h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #2d3748;
}

input {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    border-radius: 8px;
    border: 1px solid #d1d5db;
    font-size: 15px;
    transition: border 0.3s, box-shadow 0.3s;
}

input:focus {
    outline: none;
    border-color: #f6c23e;
    box-shadow: 0 0 0 3px rgba(246, 194, 62, 0.25);
}

button {
    width: 100%;
    padding: 12px;
    margin-top: 15px;
    background: linear-gradient(135deg, #f6c23e, #dda20a);
    color: #1f2937;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
}

button:hover {
    transform: translateY(-1px);
    box-shadow: 0 6px 15px rgba(246, 194, 62, 0.45);
}
			
</style>
</head>
<body>

<form action="employee?action=update" method="post">
    <h3>Update Employee</h3>

    <input type="hidden" name="empId" value="<%= e.getEmpId() %>" />
    <input type="text" name="name" value="<%= e.getName() %>" />
    <input type="email" name="email" value="<%= e.getEmail() %>" />
    <input type="text" name="department" value="<%= e.getDepartment() %>" />
    <input type="text" name="designation" value="<%= e.getDesignation() %>" />
    <input type="number" step="0.01" name="salary" value="<%= e.getSalary() %>" />

    <button type="submit">Update</button>
</form>

</body>
</html>