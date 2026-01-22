<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<style>
	* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: "Segoe UI", Tahoma, sans-serif;
    background: linear-gradient(135deg, #e8fff3, #f1fdf7);
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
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
    border-color: #1cc88a;
    box-shadow: 0 0 0 3px rgba(28, 200, 138, 0.2);
}

button {
    width: 100%;
    padding: 12px;
    margin-top: 15px;
    background: linear-gradient(135deg, #1cc88a, #17a673);
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
}

button:hover {
    transform: translateY(-1px);
    box-shadow: 0 6px 15px rgba(28, 200, 138, 0.4);
}
	        
</style>
</head>
<body>

<form action="employee?action=add" method="post">
    <h3>Add Employee</h3>

    <input type="number" name="empId" placeholder="Employee ID" required />
    <input type="text" name="name" placeholder="Name" required />
    <input type="email" name="email" placeholder="Email" required />
    <input type="text" name="department" placeholder="Department" required />
    <input type="text" name="designation" placeholder="Designation" required />
    <input type="number" step="0.01" name="salary" placeholder="Salary" required />

    <button type="submit">Save</button>
</form>

</body>
</html>