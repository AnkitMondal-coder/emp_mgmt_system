package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Employee;

public class EmployeeDAO {

    // 1️⃣ Add Employee
    public boolean addEmployee(Employee emp) {
        boolean status = false;

        String sql = "INSERT INTO employee "
                   + "(emp_id, name, email, department, designation, salary) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, emp.getEmpId());
            ps.setString(2, emp.getName());
            ps.setString(3, emp.getEmail());
            ps.setString(4, emp.getDepartment());
            ps.setString(5, emp.getDesignation());
            ps.setDouble(6, emp.getSalary());

            int rows = ps.executeUpdate();
            status = rows > 0;

        } catch (SQLException e) {
            // Handles duplicate email / primary key
            e.printStackTrace();
        }

        return status;
    }

    // 2️⃣ Get All Employees
    public List<Employee> getAllEmployees() {
        List<Employee> list = new ArrayList<>();

        String sql = "SELECT * FROM employee ORDER BY created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Employee emp = new Employee();

                emp.setEmpId(rs.getInt("emp_id"));
                emp.setName(rs.getString("name"));
                emp.setEmail(rs.getString("email"));
                emp.setDepartment(rs.getString("department"));
                emp.setDesignation(rs.getString("designation"));
                emp.setSalary(rs.getDouble("salary"));

                list.add(emp);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    // 3️⃣ Get Employee By ID
    public Employee getEmployeeById(int empId) {
        Employee emp = null;

        String sql = "SELECT * FROM employee WHERE emp_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, empId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                emp = new Employee();
                emp.setEmpId(rs.getInt("emp_id"));
                emp.setName(rs.getString("name"));
                emp.setEmail(rs.getString("email"));
                emp.setDepartment(rs.getString("department"));
                emp.setDesignation(rs.getString("designation"));
                emp.setSalary(rs.getDouble("salary"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return emp;
    }

    // 4️⃣ Update Employee
    public boolean updateEmployee(Employee emp) {
        boolean status = false;

        String sql = "UPDATE employee SET "
                   + "name = ?, email = ?, department = ?, "
                   + "designation = ?, salary = ? "
                   + "WHERE emp_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, emp.getName());
            ps.setString(2, emp.getEmail());
            ps.setString(3, emp.getDepartment());
            ps.setString(4, emp.getDesignation());
            ps.setDouble(5, emp.getSalary());
            ps.setInt(6, emp.getEmpId());

            int rows = ps.executeUpdate();
            status = rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return status;
    }

    // 5️⃣ Delete Employee
    public boolean deleteEmployee(int empId) {
        boolean status = false;

        String sql = "DELETE FROM employee WHERE emp_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, empId);
            int rows = ps.executeUpdate();
            status = rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return status;
    }
}